import Foundation

enum EmberProtein: String, CaseIterable, Identifiable, Codable {
    case beef = "Beef"
    case pork = "Pork"
    case lamb = "Lamb"
    case poultry = "Poultry"

    var id: String { rawValue }
}

enum EmberMethod: String, CaseIterable, Codable {
    case pan = "Pan sear"
    case grill = "Charcoal grill"
    case roast = "Oven roast"
    case braise = "Slow braise"
    case smoke = "Hot smoke"
    case broil = "Broil"
    case poach = "Gentle poach"
    case griddle = "Griddle"

    var note: String {
        switch self {
        case .pan: "Give the first side time to form a crust before turning the heat down."
        case .grill: "Use the hot side to mark the cut, then settle it over gentler heat."
        case .roast: "Build color early and keep an eye on the probe as the center catches up."
        case .braise: "A brief sear builds color. Ease the heat as the liquid starts to simmer."
        case .smoke: "Keep the heat steady so the surface darkens while the center warms slowly."
        case .broil: "Strong top heat colors the surface quickly. Turn the cut before its edges catch."
        case .poach: "A quick first sear brings color. Lower the heat for a gentle poaching finish."
        case .griddle: "Let the hot plate brown one face cleanly before you turn the cut."
        }
    }

    var baselineSeconds: Int {
        switch self {
        case .pan: 20
        case .grill: 23
        case .roast: 26
        case .braise: 34
        case .smoke: 36
        case .broil: 20
        case .poach: 26
        case .griddle: 18
        }
    }
}

enum EmberIngredientUse: String, Codable {
    case marinade
    case spice
}

struct EmberIngredient: Identifiable, Hashable {
    let id: String
    let name: String
    let subtitle: String
    let symbol: String
    let price: Int
    let use: EmberIngredientUse
}

struct EmberFlavor: Hashable {
    let name: String
    let note: String
}

struct EmberRecipe: Identifiable, Hashable {
    let id: String
    let name: String
    var serviceNote: String? = nil
    let protein: EmberProtein
    let method: EmberMethod
    let targetTemperature: Int
    let difficulty: Int
    let marinadeProfile: EmberFlavor
    let spiceProfile: EmberFlavor
    let ingredientID: String
    let aging: String

    var subtitle: String {
        if let serviceNote { return serviceNote }
        switch protein {
        case .beef, .lamb: return marinadeProfile.note + " Finish with " + spice.lowercased() + "."
        case .pork, .poultry: return spiceProfile.note + " Pair with " + marinade.lowercased() + "."
        }
    }

    var marinade: String { marinadeProfile.name }
    var spice: String { spiceProfile.name }
    var stationSeconds: Int { method.baselineSeconds + (difficulty - 1) * 3 }
    var tip: String { method.note }

    var targetLabel: String {
        if method == .braise || targetTemperature >= 89 { return "Fork-tender" }
        if protein == .poultry { return targetTemperature >= 78 ? "Deep golden" : "Cooked through" }
        if protein == .pork && targetTemperature >= 63 && targetTemperature <= 67 { return "Blush center" }
        switch targetTemperature {
        case ..<53: return "Rare"
        case 53...57: return "Medium rare"
        case 58...63: return "Medium"
        case 64...68: return "Medium well"
        default: return "Well done"
        }
    }
}

struct EmberCompetition: Identifiable, Hashable {
    let id: String
    let name: String
    let subtitle: String
    let recipeID: String
    let targetScore: Int
    let prize: Int
}

struct EmberEquipment: Identifiable, Hashable {
    let id: String
    let name: String
    let subtitle: String
    let symbol: String
    let method: EmberMethod
    let baseCost: Int
    let maxLevel: Int = 3
}

struct EmberCookResult: Codable, Identifiable, Hashable {
    let id: UUID
    let recipeID: String
    let recipeName: String
    let date: Date
    let score: Int
    let crust: Int
    let juiciness: Int
    let doneness: Int
    let xp: Int
    let credits: Int
    let competitionID: String?
    let wonCompetition: Bool
}

struct EmberKitchenLedger: Codable {
    var xp: Int = 0
    var credits: Int = 80
    var history: [EmberCookResult] = []
    var favorites: Set<String> = []
    var toolLevels: [String: Int] = [:]
    var pantryIDs: Set<String> = []
    var medals: Set<String> = []
}
