import Foundation
import Combine

@MainActor
final class EmberStore: ObservableObject {
    @Published private var ledger: EmberKitchenLedger
    private let defaults: UserDefaults
    private let saveKey = "mise.kitchen.ledger.v1"

    let recipes: [EmberRecipe]
    let competitions: [EmberCompetition]
    let equipment: [EmberEquipment]
    let pantry: [EmberIngredient]
    private let recipeIndex: [String: EmberRecipe]
    private let pantryIndex: [String: EmberIngredient]
    private let spiceNames: [String]
    private let marinadeNames: [String]

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        recipes = EmberMenuIndex.recipes()
        competitions = EmberTrialIndex.competitions()
        equipment = EmberToolIndex.equipment()
        pantry = EmberPantryIndex.ingredients()
        recipeIndex = Dictionary(uniqueKeysWithValues: recipes.map { ($0.id, $0) })
        pantryIndex = Dictionary(uniqueKeysWithValues: pantry.map { ($0.id, $0) })
        spiceNames = Array(Set(recipes.map(\.spice))).sorted()
        marinadeNames = Array(Set(recipes.map(\.marinade))).sorted()
        if let data = defaults.data(forKey: saveKey),
           let saved = try? JSONDecoder().decode(EmberKitchenLedger.self, from: data) {
            ledger = saved
        } else {
            ledger = EmberKitchenLedger()
        }
    }

    var xp: Int { ledger.xp }
    var credits: Int { ledger.credits }
    var history: [EmberCookResult] { ledger.history }
    var level: Int { Int(sqrt(Double(ledger.xp) / 160.0)) + 1 }
    var levelTitle: String {
        switch level {
        case 1: "Apprentice"
        case 2...3: "Line Cook"
        case 4...6: "Station Chef"
        case 7...9: "Sous Chef"
        case 10...14: "Chef de Cuisine"
        default: "Grill Master"
        }
    }
    var levelProgress: Double {
        let start = xpFloor(for: level)
        let end = xpFloor(for: level + 1)
        return Double(xp - start) / Double(end - start)
    }
    var xpForNextLevel: Int { xpFloor(for: level + 1) }
    var xpIntoLevel: Int { xp - xpFloor(for: level) }
    var xpInLevel: Int { xpForNextLevel - xpFloor(for: level) }

    func recipe(withID id: String) -> EmberRecipe? {
        recipeIndex[id]
    }

    func isFavorite(_ recipe: EmberRecipe) -> Bool {
        ledger.favorites.contains(recipe.id)
    }

    func toggleFavorite(_ recipe: EmberRecipe) {
        if isFavorite(recipe) {
            ledger.favorites.remove(recipe.id)
        } else {
            ledger.favorites.insert(recipe.id)
        }
        persist()
    }

    func equipmentLevel(_ item: EmberEquipment) -> Int {
        ledger.toolLevels[item.id] ?? 0
    }

    func upgradeCost(_ item: EmberEquipment) -> Int {
        item.baseCost * (1 + equipmentLevel(item))
    }

    @discardableResult
    func upgrade(_ item: EmberEquipment) -> Bool {
        let cost = upgradeCost(item)
        guard equipmentLevel(item) < item.maxLevel, credits >= cost, equipment.contains(item) else { return false }
        ledger.credits -= cost
        ledger.toolLevels[item.id, default: 0] += 1
        persist()
        return true
    }

    func ownsIngredient(_ item: EmberIngredient) -> Bool {
        ledger.pantryIDs.contains(item.id)
    }

    @discardableResult
    func purchase(_ item: EmberIngredient) -> Bool {
        guard !ownsIngredient(item), credits >= item.price, pantryIndex[item.id] == item else { return false }
        ledger.credits -= item.price
        ledger.pantryIDs.insert(item.id)
        persist()
        return true
    }

    func hasWon(_ competition: EmberCompetition) -> Bool {
        ledger.medals.contains(competition.id)
    }

    func bestScore(for recipe: EmberRecipe) -> Int {
        ledger.history.lazy.filter { $0.recipeID == recipe.id }.map(\.score).max() ?? 0
    }

    func gearBonus(for recipe: EmberRecipe) -> Int {
        equipment.filter { $0.method == recipe.method }.map(equipmentLevel).reduce(0, +)
    }

    func pantryBonus(for recipe: EmberRecipe) -> Int {
        unlockedIngredient(for: recipe) == nil ? 0 : 2
    }

    func marinades(for recipe: EmberRecipe) -> [String] {
        options(correct: recipe.marinade, alternatives: marinadeNames, rare: rareName(.marinade, for: recipe), seed: recipe.id)
    }

    func spices(for recipe: EmberRecipe) -> [String] {
        options(correct: recipe.spice, alternatives: spiceNames, rare: rareName(.spice, for: recipe), seed: recipe.id)
    }

    func agingOptions(for recipe: EmberRecipe) -> [String] {
        let pool: [String] = switch recipe.protein {
        case .beef: ["Fresh cut", "Overnight salt", "Wet-aged", "Dry-aged"]
        case .lamb: ["Fresh cut", "Short salt rest", "Overnight salt", "Wet-aged"]
        case .pork, .poultry: ["Fresh cut", "Short salt rest", "Overnight brine", "Overnight salt"]
        }
        return options(correct: recipe.aging, alternatives: pool, rare: nil, seed: recipe.id)
    }

    func isMarinadeMatch(_ choice: String, for recipe: EmberRecipe) -> Bool {
        choice == recipe.marinade || choice == rareName(.marinade, for: recipe)
    }

    func isSpiceMatch(_ choice: String, for recipe: EmberRecipe) -> Bool {
        choice == recipe.spice || choice == rareName(.spice, for: recipe)
    }

    @discardableResult
    func finish(recipe: EmberRecipe, marinade: String, spice: String, aging: String, temperature: Double,
                sear: Double, rest: Double, competition: EmberCompetition?, runID: UUID) -> EmberCookResult {
        if let recorded = ledger.history.first(where: { $0.id == runID }) { return recorded }
        let event = competition.flatMap { entry in
            competitions.first { $0 == entry && $0.recipeID == recipe.id }
        }
        let gear = gearBonus(for: recipe)
        let pantry = pantryBonus(for: recipe)
        let searSkill = unit(sear)
        let restSkill = unit(rest)
        let temperatureScore = temperatureAccuracy(temperature, target: recipe.targetTemperature, gear: gear)
        let seasoningMatches = isSpiceMatch(spice, for: recipe)
        let marinadeMatches = isMarinadeMatch(marinade, for: recipe)
        let crust = grade(14 + searSkill * 64 + (seasoningMatches ? 22 : 0) + Double(gear + pantry))
        let juiciness = grade(14 + restSkill * 44 + (marinadeMatches ? 18 : 0) + (aging == recipe.aging ? 12 : 0)
                              + temperatureScore * 0.12 + Double(gear + pantry))
        let doneness = grade(temperatureScore)
        let score = grade(Double(crust) * 0.34 + Double(juiciness) * 0.31 + Double(doneness) * 0.35)
        let wonCompetition = event.map { score >= $0.targetScore } ?? false
        let firstWin = wonCompetition && event.map { !hasWon($0) } == true
        let prize = firstWin ? event?.prize ?? 0 : 0
        let result = EmberCookResult(id: runID, recipeID: recipe.id, recipeName: recipe.name, date: Date(), score: score,
                                     crust: crust, juiciness: juiciness, doneness: doneness,
                                     xp: 8 + score * recipe.difficulty / 4 + (firstWin ? 30 : 0),
                                     credits: 3 + score / 8 + recipe.difficulty * 2 + prize,
                                     competitionID: event?.id, wonCompetition: wonCompetition)
        if wonCompetition, let event { ledger.medals.insert(event.id) }
        ledger.history.insert(result, at: 0)
        ledger.xp += result.xp
        ledger.credits += result.credits
        persist()
        return result
    }

    private func persist() {
        guard let data = try? JSONEncoder().encode(ledger) else { return }
        defaults.set(data, forKey: saveKey)
    }

    private func xpFloor(for level: Int) -> Int {
        160 * (level - 1) * (level - 1)
    }

    private func unlockedIngredient(for recipe: EmberRecipe) -> EmberIngredient? {
        guard let item = pantryIndex[recipe.ingredientID], ownsIngredient(item) else { return nil }
        return item
    }

    private func rareName(_ use: EmberIngredientUse, for recipe: EmberRecipe) -> String? {
        guard let item = unlockedIngredient(for: recipe), item.use == use else { return nil }
        return item.name
    }

    private func stableOffset(_ seed: String, count: Int) -> Int {
        seed.utf8.reduce(0) { ($0 * 31 + Int($1)) % max(count, 1) }
    }

    private func options(correct: String, alternatives: [String], rare: String?, seed: String) -> [String] {
        let available = alternatives.filter { $0 != correct && $0 != rare }
        let offset = stableOffset(seed + correct, count: available.count)
        var choices = [correct]
        for index in 0..<min(2, available.count) {
            choices.append(available[(offset + index) % available.count])
        }
        if let rare { choices.append(rare) }
        let pivot = stableOffset(seed + correct, count: choices.count)
        return Array(choices[pivot...] + choices[..<pivot])
    }

    private func unit(_ value: Double) -> Double {
        value.isFinite ? min(1, max(value, 0)) : 0
    }

    private func grade(_ value: Double) -> Int {
        Int(min(100, max(0, value.rounded())))
    }

    private func temperatureAccuracy(_ temperature: Double, target: Int, gear: Int) -> Double {
        guard temperature.isFinite else { return 0 }
        let distance = abs(temperature - Double(target))
        return max(0, 100 - max(0, distance - Double(gear) * 0.12) * 5)
    }
}
