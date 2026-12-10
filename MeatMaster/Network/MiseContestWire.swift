import Foundation
import Combine

struct MiseContestRank: Identifiable, Codable, Hashable {
    let id: String
    let chef: String
    let score: Int
    let isYours: Bool
}

private struct MiseScoreEnvelope: Codable {
    let entryID: UUID
    let competitionID: String
    let score: Int
}

private struct MiseContestResponse: Decodable {
    let type: String
    let version: Int?
    let competitionID: String?
    let rows: [MiseContestRank]?
    let entryID: UUID?
}

@MainActor
final class MiseContestWire: ObservableObject {
    @Published private(set) var isLive = false
    @Published private(set) var statusLabel = "Offline"
    @Published private var boards: [String: [MiseContestRank]]

    private let endpoint: URL
    private let defaults: UserDefaults
    private let session: URLSession
    private let archiveKey = "mise.wire.boards.v1"
    private let queueKey = "mise.wire.queue.v1"
    private let identityKey = "mise.wire.identity.v1"
    private let identity: String
    private var pending: [String: MiseScoreEnvelope]
    private var watching: String?
    private var submitting: UUID?
    private var foreground = true
    private var viewing = false
    private var retryCount = 0
    private var socket: URLSessionWebSocketTask?
    private var incoming: Task<Void, Never>?
    private var reconnect: Task<Void, Never>?
    private var watchdog: Task<Void, Never>?
    private var heartbeat: Task<Void, Never>?
    private var confirmation: Task<Void, Never>?

    init(endpoint: URL? = nil, defaults: UserDefaults = .standard) {
        self.defaults = defaults
        self.endpoint = endpoint ?? Self.serviceURL()
        let config = URLSessionConfiguration.ephemeral
        config.timeoutIntervalForRequest = 12
        config.waitsForConnectivity = false
        self.session = URLSession(configuration: config)
        self.identity = defaults.string(forKey: identityKey) ?? UUID().uuidString
        self.pending = defaults.data(forKey: queueKey).flatMap {
            try? JSONDecoder().decode([String: MiseScoreEnvelope].self, from: $0)
        } ?? [:]
        self.boards = defaults.data(forKey: archiveKey).flatMap {
            try? JSONDecoder().decode([String: [MiseContestRank]].self, from: $0)
        } ?? [:]
        defaults.set(identity, forKey: identityKey)
        if !pending.isEmpty {
            Task { [weak self] in self?.ensureConnection() }
        }
    }

    private static func serviceURL() -> URL {
        #if DEBUG && targetEnvironment(simulator)
        if let value = ProcessInfo.processInfo.environment["MISE_LOCAL_CONTEST_PORT"],
           let port = UInt16(value), port > 0 {
            return URL(string: "ws://127.0.0.1:\(port)/api/contest")!
        }
        #endif
        return URL(string: "wss://mise-contest-74c3a9.netlify.app/api/contest")!
    }

    func open() {
        viewing = true
        ensureConnection()
    }

    func close() {
        viewing = false
        if pending.isEmpty { disconnect() }
    }

    func watch(competitionID: String) {
        if watching != competitionID {
            watching = competitionID
            if isLive { send(["type": "watch", "competitionID": competitionID]) }
        }
        open()
    }

    func standings(for competitionID: String) -> [MiseContestRank] {
        boards[competitionID] ?? []
    }

    func setForeground(_ active: Bool) {
        foreground = active
        if active {
            ensureConnection()
        } else {
            disconnect()
        }
    }

    func submit(score: Int, competitionID: String, entryID: UUID) {
        guard (0...100).contains(score) else { return }
        guard pending[competitionID].map({ $0.score >= score }) != true else { return }
        pending[competitionID] = MiseScoreEnvelope(entryID: entryID, competitionID: competitionID, score: score)
        persistQueue()
        ensureConnection()
        flush()
    }

    private func persistQueue() {
        if let encoded = try? JSONEncoder().encode(pending) {
            defaults.set(encoded, forKey: queueKey)
        }
    }

    private var wantsConnection: Bool {
        foreground && (viewing || !pending.isEmpty)
    }

    private func ensureConnection() {
        guard wantsConnection, socket == nil, reconnect == nil else { return }
        statusLabel = "Connecting"
        let task = session.webSocketTask(with: endpoint)
        task.maximumMessageSize = 32_768
        socket = task
        task.resume()
        armWatchdog(task, seconds: 12)
        send(["type": "hello", "version": 1, "token": identity])
        incoming = Task { [weak self, weak task] in
            guard let task else { return }
            while !Task.isCancelled {
                do {
                    let message = try await task.receive()
                    guard let self, self.socket === task else { return }
                    switch message {
                    case .string(let value):
                        try self.process(Data(value.utf8), from: task)
                    case .data(let data):
                        try self.process(data, from: task)
                    @unknown default:
                        self.connectionLost(task)
                        return
                    }
                } catch {
                    self?.connectionLost(task)
                    return
                }
            }
        }
    }

    private func process(_ data: Data, from task: URLSessionWebSocketTask) throws {
        let reply = try JSONDecoder().decode(MiseContestResponse.self, from: data)
        switch reply.type {
        case "ready" where reply.version == 1 && !isLive:
            retryCount = 0
            isLive = true
            statusLabel = "Live"
            watchdog?.cancel()
            startHeartbeat(task)
            if let watching { send(["type": "watch", "competitionID": watching]) }
            flush()
        case "board" where isLive:
            guard let trial = reply.competitionID, trial == watching,
                  let rows = reply.rows, rows.count <= 25,
                  Set(rows.map(\.id)).count == rows.count,
                  rows.allSatisfy({ (0...100).contains($0.score) && $0.chef.count <= 48 }) else { return }
            boards[trial] = rows
            if let encoded = try? JSONEncoder().encode(boards) {
                defaults.set(encoded, forKey: archiveKey)
            }
        case "accepted" where isLive:
            guard let id = reply.entryID, submitting == id else { return }
            pending = pending.filter { $0.value.entryID != id }
            persistQueue()
            confirmation?.cancel()
            submitting = nil
            if wantsConnection {
                flush()
            } else {
                disconnect()
            }
        default:
            connectionLost(task)
        }
    }

    private func flush() {
        guard isLive, submitting == nil, let task = socket,
              let entry = pending.min(by: { $0.key < $1.key })?.value else { return }
        submitting = entry.entryID
        send([
            "type": "submit", "entryID": entry.entryID.uuidString,
            "score": entry.score, "competitionID": entry.competitionID
        ])
        confirmation?.cancel()
        confirmation = Task { [weak self, weak task] in
            try? await Task.sleep(for: .seconds(15))
            guard !Task.isCancelled, let task else { return }
            self?.connectionLost(task)
        }
    }

    private func send(_ payload: [String: Any]) {
        guard let task = socket,
              let data = try? JSONSerialization.data(withJSONObject: payload),
              let message = String(data: data, encoding: .utf8) else { return }
        task.send(.string(message)) { [weak self, weak task] error in
            guard error != nil, let owner = self, let failed = task else { return }
            Task { @MainActor in owner.connectionLost(failed) }
        }
    }

    private func startHeartbeat(_ task: URLSessionWebSocketTask) {
        heartbeat?.cancel()
        heartbeat = Task { [weak self, weak task] in
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(22))
                guard !Task.isCancelled, let self, let task, self.socket === task else { return }
                self.armWatchdog(task, seconds: 10)
                task.sendPing { [weak self, weak task] error in
                    guard let owner = self, let current = task else { return }
                    Task { @MainActor in
                        guard owner.socket === current else { return }
                        if error == nil { owner.watchdog?.cancel() } else { owner.connectionLost(current) }
                    }
                }
            }
        }
    }

    private func armWatchdog(_ task: URLSessionWebSocketTask, seconds: Int) {
        watchdog?.cancel()
        watchdog = Task { [weak self, weak task] in
            try? await Task.sleep(for: .seconds(seconds))
            guard !Task.isCancelled, let task else { return }
            self?.connectionLost(task)
        }
    }

    private func connectionLost(_ failed: URLSessionWebSocketTask) {
        guard socket === failed else { return }
        disconnect()
        guard wantsConnection else { return }
        retryCount = min(retryCount + 1, 6)
        let delay = (1 << retryCount) + Int.random(in: 0...2)
        reconnect = Task { [weak self] in
            try? await Task.sleep(for: .seconds(delay))
            guard !Task.isCancelled, let self else { return }
            self.reconnect = nil
            self.ensureConnection()
        }
    }

    private func disconnect() {
        incoming?.cancel()
        incoming = nil
        reconnect?.cancel()
        reconnect = nil
        heartbeat?.cancel()
        heartbeat = nil
        watchdog?.cancel()
        watchdog = nil
        confirmation?.cancel()
        confirmation = nil
        let oldSocket = socket
        socket = nil
        oldSocket?.cancel(with: .goingAway, reason: nil)
        isLive = false
        submitting = nil
        statusLabel = "Offline"
    }
}
