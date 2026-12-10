import SwiftUI

struct MiseRecipeLibrary: View {
    @EnvironmentObject private var store: EmberStore
    @Binding var protein: EmberProtein?
    let cook: (EmberRecipe) -> Void
    @State private var savedOnly = false
    @State private var query = ""
    @State private var opened: EmberRecipe?
    @State private var nextCook: EmberRecipe?
    @FocusState private var searching: Bool

    private var menu: [EmberRecipe] {
        let term = query.trimmingCharacters(in: .whitespacesAndNewlines)
        return store.recipes.filter { recipe in
            (protein == nil || protein == recipe.protein) && (!savedOnly || store.isFavorite(recipe)) &&
            (term.isEmpty || [recipe.name, recipe.protein.rawValue, recipe.method.rawValue, recipe.marinade, recipe.spice].contains { $0.localizedCaseInsensitiveContains(term) })
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .center) {
                Text("Recipe book").font(MiseType.display(43))
                Spacer()
                Button {
                    savedOnly.toggle()
                    MiseFeedback.tap()
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: savedOnly ? "bookmark.fill" : "bookmark")
                        Text("Saved").font(MiseType.strong(14))
                    }.font(.system(size: 13)).foregroundStyle(savedOnly ? MiseInk.canvas : MiseInk.blue)
                        .padding(.horizontal, 12).frame(height: 34)
                        .background(savedOnly ? MiseInk.blue : MiseInk.panel, in: Capsule())
                        .overlay(Capsule().strokeBorder(MiseInk.edge))
                }.buttonStyle(.plain).accessibilityAddTraits(savedOnly ? [.isSelected] : [])
            }.padding(.horizontal, 19).padding(.top, 9)
            HStack(spacing: 9) {
                Image(systemName: "magnifyingglass").font(.system(size: 15))
                TextField("Search recipes or seasonings", text: $query).font(MiseType.body(16))
                    .textInputAutocapitalization(.never).autocorrectionDisabled().focused($searching).submitLabel(.search)
                if !query.isEmpty {
                    Button { query = "" } label: { Image(systemName: "xmark.circle.fill").padding(4) }
                        .buttonStyle(.plain).accessibilityLabel("Clear search")
                }
            }.foregroundStyle(MiseInk.muted).padding(.horizontal, 13).frame(height: 43).misePanel(12)
                .padding(.horizontal, 19).padding(.top, 14)
            ScrollView(.horizontal) {
                HStack(spacing: 7) {
                    MiseFilterChip(title: "All", active: protein == nil) { protein = nil }
                    ForEach(EmberProtein.allCases) { option in
                        MiseFilterChip(title: option.rawValue, active: protein == option) { protein = option }
                    }
                }.padding(.horizontal, 19)
            }.scrollIndicators(.hidden).padding(.vertical, 13)
            let entries = menu
            HStack {
                MiseTag(title: savedOnly ? "Saved recipes" : "Recipe index", color: MiseInk.muted)
                Spacer()
                Text(entries.count == 1 ? "1 recipe" : "\(entries.count) recipes").font(MiseType.mono(10)).foregroundStyle(MiseInk.muted)
            }.padding(.horizontal, 20).padding(.bottom, 8)
            ScrollView {
                if entries.isEmpty {
                    MiseEmptyPanel(symbol: savedOnly ? "bookmark" : "magnifyingglass", title: savedOnly ? "Your saved recipes" : "No matching recipes", detail: savedOnly ? "Bookmark a dish to keep it here. Your search and protein filters apply to this list." : "Try another cut, seasoning or cooking method.")
                        .padding(19)
                } else {
                    LazyVStack(spacing: 8) {
                        ForEach(entries) { recipe in
                            Button { searching = false; opened = recipe } label: {
                                MiseRecipeRow(recipe: recipe, saved: store.isFavorite(recipe))
                            }.buttonStyle(.plain)
                        }
                    }.padding(.horizontal, 19).padding(.bottom, 18)
                }
            }.scrollDismissesKeyboard(.interactively)
        }
        .sheet(item: $opened, onDismiss: {
            if let queued = nextCook { nextCook = nil; cook(queued) }
        }) { recipe in
            MiseRecipeDetail(recipe: recipe) { nextCook = recipe; opened = nil }
        }
    }
}

struct MiseFilterChip: View {
    let title: String
    let active: Bool
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Text(title).font(MiseType.strong(14))
                .foregroundStyle(active ? MiseInk.canvas : MiseInk.muted)
                .padding(.horizontal, 13).frame(minHeight: 33)
                .background(active ? MiseInk.blue : MiseInk.panel, in: Capsule())
                .overlay(Capsule().strokeBorder(MiseInk.edge))
        }.buttonStyle(.plain).accessibilityAddTraits(active ? [.isSelected] : [])
    }
}

struct MiseRecipeRow: View {
    let recipe: EmberRecipe
    let saved: Bool
    var body: some View {
        HStack(spacing: 12) {
            MiseRecipePhoto(recipe: recipe).frame(width: 65, height: 66).clipShape(RoundedRectangle(cornerRadius: 9))
            VStack(alignment: .leading, spacing: 3) {
                MiseTag(title: recipe.protein.rawValue)
                Text(recipe.name).font(MiseType.bold(17)).foregroundStyle(MiseInk.text)
                    .multilineTextAlignment(.leading)
                Text(recipe.method.rawValue + "  ·  " + recipe.targetLabel)
                    .font(MiseType.body(13)).foregroundStyle(MiseInk.muted).multilineTextAlignment(.leading)
            }
            Spacer(minLength: 0)
            Image(systemName: saved ? "bookmark.fill" : "chevron.right")
                .font(.system(size: 11, weight: .semibold)).foregroundStyle(saved ? MiseInk.blue : MiseInk.muted)
        }.padding(9).padding(.trailing, 4).misePanel(13)
    }
}

struct MiseRecipeDetail: View {
    @EnvironmentObject var store: EmberStore
    @Environment(\.dismiss) private var dismiss
    @AppStorage("mise.fahrenheit") private var fahrenheit = false
    let recipe: EmberRecipe
    let start: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ZStack(alignment: .bottomLeading) {
                    MiseRecipePhoto(recipe: recipe)
                    LinearGradient(colors: [.clear, .black.opacity(0.82)], startPoint: .center, endPoint: .bottom)
                    VStack(alignment: .leading, spacing: 4) {
                        MiseTag(title: recipe.protein.rawValue + " / " + recipe.method.rawValue)
                        Text(recipe.name).font(MiseType.display(40)).foregroundStyle(.white)
                    }.padding(17)
                }.frame(height: 237).clipShape(RoundedRectangle(cornerRadius: 16))
                    .overlay(alignment: .topTrailing) {
                        MiseCircleButton(symbol: "xmark", label: "Close recipe") { dismiss() }.padding(10)
                    }
                Text(recipe.subtitle).font(MiseType.body(18)).foregroundStyle(MiseInk.text)
                HStack(spacing: 8) {
                    MiseSmallStat(title: "Target core", value: MiseUnits.temperature(recipe.targetTemperature, fahrenheit: fahrenheit))
                    MiseSmallStat(title: "Difficulty", value: ["Easy", "Skilled", "Expert"][max(0, min(2, recipe.difficulty-1))])
                    MiseSmallStat(title: "Best score", value: store.bestScore(for: recipe) == 0 ? "—" : "\(store.bestScore(for: recipe))")
                }
                VStack(alignment: .leading, spacing: 12) {
                    Text("Chef’s notes").font(MiseType.display(26))
                    MiseFactLine(name: "Marinade", value: recipe.marinade)
                    MiseFactLine(name: "Seasoning", value: recipe.spice)
                    MiseFactLine(name: "Conditioning", value: recipe.aging)
                    Divider().overlay(MiseInk.edge)
                    Text(recipe.tip).font(MiseType.body(15)).foregroundStyle(MiseInk.muted)
                }.padding(16).misePanel()
                Button {
                    store.toggleFavorite(recipe); MiseFeedback.tap()
                } label: {
                    Label(store.isFavorite(recipe) ? "Remove from saved" : "Save recipe", systemImage: store.isFavorite(recipe) ? "bookmark.fill" : "bookmark")
                        .font(MiseType.strong(15)).foregroundStyle(MiseInk.blue).frame(maxWidth: .infinity, minHeight: 40)
                }.buttonStyle(.plain)
                MiseSolidButton(title: "Start cooking", action: start)
            }.padding(18)
        }.background(MiseInk.canvas.ignoresSafeArea()).foregroundStyle(MiseInk.text)
    }
}

struct MiseFactLine: View {
    let name: String
    let value: String
    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Text(name).font(MiseType.body(15)).foregroundStyle(MiseInk.muted)
            Spacer()
            Text(value).font(MiseType.strong(15)).multilineTextAlignment(.trailing)
        }
    }
}

struct MiseSmallStat: View {
    let title: String
    let value: String
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title.uppercased()).font(MiseType.mono(9)).foregroundStyle(MiseInk.muted).lineLimit(1).minimumScaleFactor(0.75)
            Text(value).font(MiseType.display(25)).foregroundStyle(MiseInk.text)
        }.padding(11).frame(maxWidth: .infinity, alignment: .leading).misePanel(12)
    }
}

struct MiseEmptyPanel: View {
    let symbol: String
    let title: String
    let detail: String
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: symbol).font(.system(size: 25)).foregroundStyle(MiseInk.blue)
            Text(title).font(MiseType.display(26))
            Text(detail).font(MiseType.body(15)).foregroundStyle(MiseInk.muted).multilineTextAlignment(.center).fixedSize(horizontal: false, vertical: true)
        }.padding(24).frame(maxWidth: .infinity).misePanel()
    }
}
