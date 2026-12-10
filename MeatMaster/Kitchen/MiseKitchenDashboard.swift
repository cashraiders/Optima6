import SwiftUI

struct MiseKitchenDashboard: View {
    @EnvironmentObject private var store: EmberStore
    let showRecipes: (EmberProtein?) -> Void
    let showCircuit: () -> Void
    let showSettings: () -> Void
    let showProfile: () -> Void
    let cook: (EmberRecipe) -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 10) {
                    MiseBrand(size: 35)
                    Spacer()
                    Button(action: showProfile) {
                        HStack(spacing: 6) {
                            Image(systemName: "laurel.leading").font(.system(size: 14, weight: .semibold))
                            Text(String(format: "LVL %02d", store.level)).font(MiseType.mono(10))
                            Image(systemName: "laurel.trailing").font(.system(size: 14, weight: .semibold))
                        }.foregroundStyle(MiseInk.blue).padding(.horizontal, 12).frame(height: 32)
                            .background(MiseInk.blue.opacity(0.09), in: Capsule())
                            .overlay(Capsule().strokeBorder(MiseInk.blue.opacity(0.22)))
                    }.buttonStyle(.plain).accessibilityLabel("Chef record, level \(store.level)")
                    MiseCircleButton(symbol: "gearshape", label: "Settings", action: showSettings)
                }.padding(.top, 5)
                HStack(alignment: .lastTextBaseline) {
                    Text("Kitchen station").font(MiseType.display(43)).tracking(-0.65)
                    Spacer()
                    Text(Date.now.formatted(.dateTime.locale(Locale(identifier: "en_US")).month(.abbreviated).day()).uppercased())
                        .font(MiseType.mono(11)).tracking(1).foregroundStyle(MiseInk.muted)
                }.padding(.top, 19).padding(.bottom, 14)
                if let featured = store.recipes.first {
                    MiseFeatureDish(recipe: featured, start: { cook(featured) })
                }
                MiseSectionTitle(title: "Protein library", actionTitle: "All recipes", action: { showRecipes(nil) })
                    .padding(.top, 21).padding(.bottom, 10)
                HStack(alignment: .top, spacing: 8) {
                    ForEach(EmberProtein.allCases) { family in
                        Button { showRecipes(family) } label: {
                            VStack(alignment: .leading, spacing: 0) {
                                MisePhoto(asset: family.miseAsset + "Photo")
                                    .aspectRatio(1.13, contentMode: .fit)
                                    .clipShape(RoundedRectangle(cornerRadius: 9))
                                Text(family.rawValue).font(MiseType.bold(15)).foregroundStyle(MiseInk.text)
                                    .lineLimit(1).minimumScaleFactor(0.80).padding(.top, 6).padding(.leading, 2)
                            }
                            .padding(5).padding(.bottom, 2)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .misePanel(13)
                        }.buttonStyle(.plain).accessibilityLabel("Browse \(family.rawValue) recipes")
                    }
                }
                MiseSectionTitle(title: "Chef’s circuit").padding(.top, 20).padding(.bottom, 10)
                Button(action: showCircuit) {
                    HStack(spacing: 13) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 13).fill(MiseInk.blue.opacity(0.11))
                            Image(systemName: "trophy").font(.system(size: 23, weight: .medium)).foregroundStyle(MiseInk.blue)
                        }.frame(width: 46, height: 46)
                        VStack(alignment: .leading, spacing: 3) {
                            Text("Competition board").font(MiseType.bold(17))
                            Text("\(store.competitions.count) chef challenges").font(MiseType.body(14)).foregroundStyle(MiseInk.muted)
                        }
                        Spacer()
                        Image(systemName: "arrow.up.right").font(.system(size: 14, weight: .semibold)).foregroundStyle(MiseInk.blue)
                    }
                    .padding(13).misePanel()
                }.buttonStyle(.plain)
                MiseSectionTitle(title: "Chef record", actionTitle: "Open", action: showProfile)
                    .padding(.top, 20).padding(.bottom, 10)
                MiseRankPanel()
            }.padding(.horizontal, 19).padding(.bottom, 22)
        }.scrollIndicators(.hidden)
    }
}

struct MiseFeatureDish: View {
    @EnvironmentObject private var store: EmberStore
    let recipe: EmberRecipe
    let start: () -> Void

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            MisePhoto(asset: "RibeyeHero")
            LinearGradient(stops: [
                .init(color: .black.opacity(0.03), location: 0),
                .init(color: .black.opacity(0.02), location: 0.30),
                .init(color: .black.opacity(0.44), location: 0.62),
                .init(color: .black.opacity(0.86), location: 1)
            ], startPoint: .top, endPoint: .bottom)
            VStack(alignment: .leading, spacing: 6) {
                Text(recipe.name).font(MiseType.display(42)).tracking(-0.45).lineLimit(2)
                HStack(spacing: 7) {
                    Image(systemName: "flame").font(.system(size: 12, weight: .medium))
                    Text(recipe.method.rawValue)
                    Circle().fill(.white.opacity(0.6)).frame(width: 3, height: 3)
                    Text(recipe.targetLabel)
                }.font(MiseType.strong(13)).foregroundStyle(.white.opacity(0.83))
                Button(action: start) {
                    HStack(spacing: 15) {
                        Text("Start cooking").font(MiseType.bold(15))
                        Image(systemName: "arrow.up.right").font(.system(size: 13, weight: .bold))
                    }.foregroundStyle(MiseInk.canvas).padding(.horizontal, 15).frame(minHeight: 40)
                        .background(MiseInk.blue, in: RoundedRectangle(cornerRadius: 11))
                }.buttonStyle(.plain).padding(.top, 6)
            }.foregroundStyle(.white).padding(18)
        }
        .frame(height: 260)
        .overlay(alignment: .topLeading) {
            HStack(spacing: 6) {
                Circle().fill(MiseInk.blue).frame(width: 6, height: 6)
                Text("CHEF’S PICK").font(MiseType.mono(10)).tracking(0.9)
            }.foregroundStyle(.white).padding(.horizontal, 10).frame(height: 25)
                .background(.black.opacity(0.65), in: Capsule())
                .overlay(Capsule().strokeBorder(.white.opacity(0.18))).padding(14)
        }
        .overlay(alignment: .topTrailing) {
            Button {
                MiseFeedback.tap()
                store.toggleFavorite(recipe)
            } label: {
                Image(systemName: store.isFavorite(recipe) ? "bookmark.fill" : "bookmark")
                    .font(.system(size: 15, weight: .medium)).foregroundStyle(.white)
                    .frame(width: 35, height: 35).background(.black.opacity(0.54), in: Circle())
                    .overlay(Circle().strokeBorder(.white.opacity(0.23)))
            }.padding(12).buttonStyle(.plain)
                .accessibilityLabel(store.isFavorite(recipe) ? "Remove saved recipe" : "Save featured recipe")
        }
        .clipShape(RoundedRectangle(cornerRadius: 19))
        .overlay(RoundedRectangle(cornerRadius: 19).strokeBorder(MiseInk.edge))
    }
}

struct MiseRankPanel: View {
    @EnvironmentObject private var store: EmberStore
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 3) {
                    MiseTag(title: String(format: "Level %02d", store.level))
                    Text(store.levelTitle).font(MiseType.display(25))
                }
                Spacer()
                Text("\(store.xpIntoLevel) / \(store.xpInLevel) XP").font(MiseType.mono(11)).foregroundStyle(MiseInk.muted)
            }
            GeometryReader { geo in
                Capsule().fill(MiseInk.raised)
                Capsule().fill(MiseInk.blue).frame(width: geo.size.width * store.levelProgress)
            }.frame(height: 5)
        }.padding(16).misePanel()
    }
}
