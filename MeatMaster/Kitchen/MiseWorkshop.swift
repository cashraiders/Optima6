import SwiftUI

private enum MiseSupplySelection: Identifiable {
    case tool(EmberEquipment)
    case ingredient(EmberIngredient)
    var id: String {
        switch self {
        case .tool(let item): "tool-" + item.id
        case .ingredient(let item): "pantry-" + item.id
        }
    }
}

struct MiseWorkshop: View {
    @EnvironmentObject private var store: EmberStore
    @State private var pantry = false
    @State private var selected: MiseSupplySelection?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    Text("Gear room").font(MiseType.display(43))
                    Spacer()
                    MiseBalancePill(credits: store.credits)
                }.padding(.top, 9)
                ZStack(alignment: .bottomLeading) {
                    MisePhoto(asset: "StationHero")
                    LinearGradient(colors: [.clear, .black.opacity(0.82)], startPoint: .center, endPoint: .bottom)
                    VStack(alignment: .leading, spacing: 4) {
                        MiseTag(title: "Your station")
                        Text("Tools of the trade").font(MiseType.display(31)).foregroundStyle(.white)
                    }.padding(15)
                }.frame(height: 154).clipShape(RoundedRectangle(cornerRadius: 16)).padding(.top, 14)
                HStack(spacing: 8) {
                    MiseFilterChip(title: "Equipment", active: !pantry) { pantry = false }
                    MiseFilterChip(title: "Rare pantry", active: pantry) { pantry = true }
                }.padding(.vertical, 16)
                LazyVStack(spacing: 9) {
                    if pantry {
                        ForEach(store.pantry) { item in
                            let owned = store.ownsIngredient(item)
                            MiseSupplyRow(symbol: item.symbol, name: item.name, detail: item.subtitle, price: owned ? "Stocked" : "\(item.price) cr", badge: item.use.rawValue.uppercased()) { selected = .ingredient(item) }
                        }
                    } else {
                        ForEach(store.equipment) { tool in
                            let level = store.equipmentLevel(tool)
                            MiseSupplyRow(symbol: tool.symbol, name: tool.name, detail: tool.subtitle,
                                          price: level == tool.maxLevel ? "Max" : "\(store.upgradeCost(tool)) cr", badge: "TIER \(level)/\(tool.maxLevel)") { selected = .tool(tool) }
                        }
                    }
                }
            }.padding(.horizontal, 19).padding(.bottom, 20)
        }.sheet(item: $selected) { supply in MiseSupplyDetail(supply: supply) }
    }
}

struct MiseBalancePill: View {
    let credits: Int
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "circle.hexagongrid.fill").font(.system(size: 12))
            Text("\(credits) cr").font(MiseType.mono(11))
        }.foregroundStyle(MiseInk.gold).padding(.horizontal, 12).frame(height: 32)
            .background(MiseInk.gold.opacity(0.09), in: Capsule())
            .overlay(Capsule().strokeBorder(MiseInk.gold.opacity(0.23))).accessibilityLabel("\(credits) kitchen credits")
    }
}

private struct MiseSupplyRow: View {
    let symbol: String
    let name: String
    let detail: String
    let price: String
    let badge: String
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            HStack(alignment: .center, spacing: 12) {
                Image(systemName: symbol).font(.system(size: 22)).foregroundStyle(MiseInk.blue)
                    .frame(width: 43, height: 48).background(MiseInk.blue.opacity(0.08), in: RoundedRectangle(cornerRadius: 11))
                VStack(alignment: .leading, spacing: 3) {
                    MiseTag(title: badge)
                    Text(name).font(MiseType.bold(17))
                    Text(detail).font(MiseType.body(13)).foregroundStyle(MiseInk.muted).lineLimit(2)
                }.frame(maxWidth: .infinity, alignment: .leading)
                Text(price).font(MiseType.mono(11)).foregroundStyle(MiseInk.gold)
            }.padding(12).misePanel(14).multilineTextAlignment(.leading)
        }.buttonStyle(.plain)
    }
}

private struct MiseSupplyDetail: View {
    @EnvironmentObject private var store: EmberStore
    @Environment(\.dismiss) private var dismiss
    let supply: MiseSupplySelection

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 17) {
                MiseSheetHeader(title: "Station supplies")
                switch supply {
                case .tool(let tool):
                    let level = store.equipmentLevel(tool)
                    detailHeader(icon: tool.symbol, category: tool.method.rawValue, name: tool.name, note: tool.subtitle)
                    MiseFactLine(name: "Current tier", value: "\(level) of \(tool.maxLevel)")
                    Text("Each upgrade improves your score for crust and juiciness and gives the probe a little more tolerance on \(tool.method.rawValue.lowercased()) recipes.")
                        .font(MiseType.body(16)).foregroundStyle(MiseInk.muted)
                    purchaseArea(price: store.upgradeCost(tool), complete: level >= tool.maxLevel, completeText: "All tiers installed", button: "Upgrade to tier \(level + 1)") {
                        if store.upgrade(tool) { MiseFeedback.tap() }
                    }
                case .ingredient(let item):
                    detailHeader(icon: item.symbol, category: "Rare " + item.use.rawValue, name: item.name, note: item.subtitle)
                    let matches = store.recipes.filter { $0.ingredientID == item.id }
                    if !matches.isEmpty {
                        Text("Pairs with").font(MiseType.display(23))
                        Text(matches.prefix(4).map(\.name).joined(separator: "  ·  ")).font(MiseType.body(15)).foregroundStyle(MiseInk.muted)
                    }
                    Text("Stock it once to unlock a permanent seasoning option on matching recipes.").font(MiseType.body(16))
                    purchaseArea(price: item.price, complete: store.ownsIngredient(item), completeText: "Stocked in your pantry", button: "Stock ingredient") {
                        if store.purchase(item) { MiseFeedback.tap() }
                    }
                }
            }.padding(20)
        }.background(MiseInk.canvas.ignoresSafeArea()).foregroundStyle(MiseInk.text)
            .presentationDetents([.medium, .large]).presentationDragIndicator(.visible)
    }

    private func detailHeader(icon: String, category: String, name: String, note: String) -> some View {
        HStack(alignment: .center, spacing: 15) {
            Image(systemName: icon).foregroundStyle(MiseInk.blue).font(.system(size: 26))
                .frame(width: 56, height: 56).background(MiseInk.blue.opacity(0.10), in: RoundedRectangle(cornerRadius: 14))
            VStack(alignment: .leading, spacing: 3) {
                MiseTag(title: category)
                Text(name).font(MiseType.display(27))
                Text(note).font(MiseType.body(15)).foregroundStyle(MiseInk.muted)
            }
        }
    }

    @ViewBuilder private func purchaseArea(price: Int, complete: Bool, completeText: String, button: String, buy: @escaping () -> Void) -> some View {
        Divider().overlay(MiseInk.edge)
        if complete {
            Label(completeText, systemImage: "checkmark.circle.fill").font(MiseType.strong(16)).foregroundStyle(MiseInk.blue)
        } else {
            MiseFactLine(name: "Your balance", value: "\(store.credits) cr")
            if price > store.credits {
                Text("Earn \(price - store.credits) more credits by finishing cooks.").font(MiseType.strong(16)).foregroundStyle(MiseInk.gold)
            } else {
                MiseSolidButton(title: button + "  ·  \(price) cr", symbol: "plus", action: buy)
            }
        }
    }
}
