import Combine
import Dispatch
import Foundation
import Network

@MainActor
final class MiseLaunchRouter: ObservableObject {
    @Published private(set) var phase: MiseLaunchPhase = .loading

    private struct ConfigLink: Decodable {
        let url: URL
    }

    private let configuration: MiseLaunchConfiguration
    private let http = MiseHTTPClient()
    private let pathMonitor = NWPathMonitor()
    private let pathQueue = DispatchQueue(label: "MeatMaster.LaunchNetworkPath")
    private var isOffline = false

    init(configuration: MiseLaunchConfiguration) {
        self.configuration = configuration
        pathMonitor.pathUpdateHandler = { [weak self] path in
            let isOffline = path.status == .unsatisfied
            Task { @MainActor [weak self] in
                self?.updateNetworkAvailability(isOffline: isOffline)
            }
        }
        pathMonitor.start(queue: pathQueue)
    }

    deinit {
        pathMonitor.cancel()
    }

    func resolve() async {
        guard phase == .loading else { return }
        async let destination = fetchDestination()
        do {
            try await Task.sleep(for: .seconds(1.15))
        } catch {
            return
        }

        let url = await destination
        guard !Task.isCancelled, phase == .loading else { return }
        if let url, !isOffline {
            phase = .web(url)
        } else {
            openKitchen()
        }
    }

    func openKitchen() {
        phase = .kitchen
    }

    private func fetchDestination() async -> URL? {
        let deadline = DispatchTime.now() + .seconds(12)
        let decoder = JSONDecoder()
        do {
            let envelope = try await http.get(configuration.endpoint, deadline: deadline)
            let configURL = try decoder.decode(ConfigLink.self, from: envelope).url
            let config = try await http.get(configURL, deadline: deadline)
            let destination = try decoder.decode(ConfigLink.self, from: config).url
            let response = try await http.getResponse(destination, deadline: deadline)
            return response.url == configuration.privacyPolicyURL ? nil : response.url
        } catch {
            return nil
        }
    }

    private func updateNetworkAvailability(isOffline: Bool) {
        self.isOffline = isOffline
        if isOffline, case .web = phase {
            openKitchen()
        }
    }
}
