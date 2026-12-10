import Foundation

enum MiseServicePhase: String {
    case preparation, fire, rest, receipt

    var title: String {
        switch self {
        case .preparation: "Preparation"
        case .fire: "On the heat"
        case .rest: "Resting board"
        case .receipt: "Service receipt"
        }
    }

    var step: Int {
        switch self {
        case .preparation: 1
        case .fire: 2
        case .rest: 3
        case .receipt: 4
        }
    }
}

struct MiseThermalRun {
    let target: Double
    let method: EmberMethod
    let pace: Double
    let restTarget: Double
    private(set) var core = 20.0
    private(set) var sideA = 0.0
    private(set) var sideB = 0.0
    private(set) var isFirstSide = true
    private(set) var elapsed = 0.0
    private(set) var restTime = 0.0
    private(set) var turns = 0
    private(set) var liquidFinish = false
    private var gentleSeconds = 0.0
    var heat: Double

    init(target: Int, stationSeconds: Int, method: EmberMethod) {
        self.method = method
        heat = method.stationHeat
        self.target = Double(target)
        pace = Double(max(14, min(48, stationSeconds)))
        restTarget = 3.5 + Double(stationSeconds) / 18
    }

    var pullTemperature: Double { target - 2 }
    var exposedSurface: Double { isFirstSide ? sideA : sideB }
    var hasRested: Bool { restTime >= restTarget }
    var currentTemperature: Double { core + min(2, restTime / restTarget * 2) }
    var searScore: Double {
        let surface = (surfaceScore(sideA) + surfaceScore(sideB)) / 2
        guard method.liquidAction != nil else { return surface }
        let technique = min(1, gentleSeconds / max(1, pace * 0.33))
        return surface * (0.76 + 0.24 * technique)
    }
    var restScore: Double {
        if restTime <= restTarget { return min(1, restTime / restTarget) }
        return max(0.35, 1 - max(0, restTime - restTarget - 2) * 0.08)
    }
    var restFraction: Double { min(1, restTime / (restTarget * 1.65)) }
    var idealRestFraction: Double { 1 / 1.65 }

    mutating func heatFor(_ seconds: Double) {
        let step = max(0, min(seconds, 0.5))
        elapsed += step
        if liquidFinish {
            if (0.24...0.52).contains(heat) { gentleSeconds += step }
            let rate = (pullTemperature - 20) / pace * (0.56 + heat * 1.22)
            core = min(115, core + rate * step)
            return
        }
        let ratio = max(0, min(1, heat)) / method.stationHeat
        let coreRate = (pullTemperature - 20) / pace * (0.18 + ratio * 0.82)
        core = min(115, core + coreRate * step)
        let browning = max(0, ratio - 0.2) / 0.8 * 2 / pace * (method.liquidAction == nil ? 1 : 2.45)
        let active = browning * (1 - method.indirectShare) * step
        let passive = browning * method.indirectShare * step
        sideA += isFirstSide ? active : passive
        sideB += isFirstSide ? passive : active
    }

    mutating func startLiquidFinish() {
        guard method.liquidAction != nil, !liquidFinish else { return }
        liquidFinish = true
    }

    mutating func turn() {
        isFirstSide.toggle()
        turns += 1
    }

    mutating func restFor(_ seconds: Double) {
        restTime += max(0, min(seconds, 0.5))
    }

    func surfaceScore(_ exposure: Double) -> Double {
        let excess = max(0, exposure - 1.14) * 0.95
        return max(0, min(1, exposure / 0.90) - excess)
    }

    func browningLabel(_ exposure: Double) -> String {
        switch exposure {
        case ..<0.24: "Pale"
        case ..<0.66: "Coloring"
        case ..<0.90: "Browning"
        case ..<1.16: "Golden"
        case ..<1.42: "Dark"
        default: "Charred"
        }
    }

    func fireHint() -> String {
        if core >= pullTemperature - 0.65 { return "Pull the cut now. The center will keep warming as it rests." }
        if liquidFinish {
            if heat > 0.52 { return "The liquid is running hot. Bring heat down to 24–52% for a gentle finish." }
            if heat < 0.24 { return "Raise heat to 24–52% to hold a gentle finish." }
            return "Steady heat is warming the center. Pull the cut when the probe reaches its mark."
        }
        if let action = method.liquidAction, min(sideA, sideB) >= 0.87 {
            return "Both sides have color. Select “\(action)” and lower heat to 24–52%."
        }
        if exposedSurface >= 0.90 { return "This side has color. Turn the cut to develop the other side." }
        if heat < 0.35 { return "Low heat slows the cook and gives the surface less color." }
        if heat > 0.83 { return "High heat colors the surface quickly. Watch both sides." }
        return "Turn when the first side is golden. Watch the probe as the center warms."
    }

    func restHint() -> String {
        if restTime < restTarget { return "Let the juices settle. Plate when the timer reaches the highlighted window." }
        if restTime <= restTarget + 2 { return "The juices have settled. This is the best moment to plate." }
        return "The ideal window has passed. Plate now to finish the service."
    }
}


extension EmberMethod {
    var stationHeat: Double {
        switch self {
        case .pan: 0.62
        case .grill: 0.72
        case .roast: 0.51
        case .braise: 0.66
        case .smoke: 0.43
        case .broil: 0.79
        case .poach: 0.58
        case .griddle: 0.68
        }
    }

    var indirectShare: Double {
        switch self {
        case .roast: 0.31
        case .smoke: 0.41
        case .grill: 0.08
        case .broil: 0.04
        case .pan, .griddle, .braise, .poach: 0
        }
    }

    var liquidAction: String? {
        switch self {
        case .braise: "Add braising stock"
        case .poach: "Transfer to poaching bath"
        default: nil
        }
    }

    var heatControlName: String {
        switch self {
        case .smoke: "Smoker heat"
        case .roast: "Oven heat"
        case .grill: "Charcoal heat"
        case .broil: "Broiler heat"
        case .griddle: "Griddle heat"
        case .braise, .poach, .pan: "Heat control"
        }
    }

    var turnAction: String {
        switch self {
        case .smoke: "Turn on the rack"
        case .roast: "Turn the roast"
        case .grill: "Turn on the grill"
        default: "Turn the cut"
        }
    }
}
