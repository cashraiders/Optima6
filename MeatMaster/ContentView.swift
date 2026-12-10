import SwiftUI

struct MiseLaunchRoot: View {
    @AppStorage("mise.introduced") private var introduced = false
    @State private var entered = false

    var body: some View {
        ZStack {
            MiseInk.canvas.ignoresSafeArea()
            if entered {
                if introduced {
                    MiseStudioShell()
                } else {
                    MiseWelcomeTour { withAnimation(.easeOut(duration: 0.3)) { introduced = true } }
                }
            } else {
                MiseWarmupView()
            }
        }
        .task {
            do {
                try await Task.sleep(for: .seconds(1.15))
                withAnimation(.easeOut(duration: 0.26)) { entered = true }
            } catch {}
        }
    }
}

struct MiseWarmupView: View {
    @State private var loaded = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        VStack(spacing: 17) {
            MiseBrand(size: 66)
            GeometryReader { geo in
                Capsule().fill(MiseInk.raised)
                Capsule().fill(MiseInk.blue)
                    .frame(width: geo.size.width * (loaded ? 1 : 0.04))
            }.frame(width: 94, height: 3)
        }.onAppear {
            withAnimation(reduceMotion ? nil : .easeInOut(duration: 1.08)) { loaded = true }
        }
        .accessibilityLabel("Mise is warming up")
    }
}

private struct MiseWelcomeStep {
    let image: String
    let chapter: String
    let first: String
    let second: String
    let detail: String
    static let tour = [
        Self(image: "RibeyeHero", chapter: "THE KITCHEN", first: "Master the", second: "perfect sear.", detail: "Pick your cut, build a marinade and take control of the heat. Every decision shapes the plate."),
        Self(image: "StationHero", chapter: "YOUR STATION", first: "Build your", second: "own station.", detail: "Earn kitchen credits with every service. Upgrade your tools and stock the pantry with rare ingredients."),
        Self(image: "LambPlate", chapter: "CHEF CIRCUIT", first: "Cook for", second: "the judges.", detail: "Take on chef challenges. Balance crust, juiciness and doneness to claim the prize.")
    ]
}

struct MiseWelcomeTour: View {
    var finish: () -> Void
    @State private var page = 0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    private var step: MiseWelcomeStep { MiseWelcomeStep.tour[page] }

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .top) {
                MiseInk.canvas.ignoresSafeArea()
                ZStack {
                    MisePhoto(asset: step.image).id(step.image)
                    LinearGradient(stops: [.init(color: .black.opacity(0.52), location: 0), .init(color: .clear, location: 0.28), .init(color: .clear, location: 0.61), .init(color: MiseInk.canvas, location: 1)], startPoint: .top, endPoint: .bottom)
                }
                .frame(height: geo.size.height * 0.60 + geo.safeAreaInsets.top)
                .ignoresSafeArea(edges: .top)
                VStack(alignment: .leading, spacing: 0) {
                    HStack {
                        MiseBrand(size: 35)
                        Spacer()
                        Button("Skip", action: finish).font(MiseType.strong(15))
                            .foregroundStyle(.white).padding(.horizontal, 16).frame(height: 40)
                            .background(.black.opacity(0.45), in: Capsule())
                            .overlay(Capsule().strokeBorder(.white.opacity(0.2)))
                    }
                    Spacer(minLength: 12)
                    ScrollView {
                        VStack(alignment: .leading, spacing: 0) {
                            HStack(spacing: 11) {
                                Text(String(format: "%02d / 03", page + 1)).font(MiseType.mono(10))
                                    .foregroundStyle(MiseInk.canvas).padding(.horizontal, 9).padding(.vertical, 5)
                                    .background(MiseInk.blue, in: Capsule())
                                MiseTag(title: step.chapter)
                            }.padding(.bottom, 14)
                            Text(step.first).foregroundStyle(MiseInk.text)
                            Text(step.second).foregroundStyle(MiseInk.blue)
                            Text(step.detail).font(MiseType.body(17)).foregroundStyle(MiseInk.muted)
                                .fixedSize(horizontal: false, vertical: true).lineSpacing(3).padding(.top, 13)
                        }
                        .font(MiseType.display(geo.size.height < 670 ? 49 : 61))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }.scrollBounceBehavior(.basedOnSize)
                        .frame(maxHeight: geo.size.height < 670 ? 223 : 278)
                    HStack(spacing: 6) {
                        ForEach(0..<3) { index in
                            Capsule().fill(index <= page ? MiseInk.blue : MiseInk.raised)
                                .frame(width: index == page ? 27 : 8, height: 4)
                        }
                        Spacer()
                        if page > 0 {
                            Button("Back") { turn(-1) }.font(MiseType.strong(14)).foregroundStyle(MiseInk.muted)
                                .padding(.horizontal, 10).frame(minHeight: 36)
                        }
                    }.frame(height: 38)
                    MiseSolidButton(title: page == 2 ? "Enter the kitchen" : "Continue") {
                        if page < 2 { turn(1) } else { finish() }
                    }
                }
                .padding(.horizontal, 23).padding(.top, 7).padding(.bottom, 16)
            }
        }
    }

    private func turn(_ offset: Int) {
        MiseFeedback.tap()
        withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.22)) { page += offset }
    }
}

enum MiseStudioTab: String, CaseIterable {
    case kitchen = "Kitchen"
    case recipes = "Recipes"
    case gear = "Gear"
    case circuit = "Circuit"

    var icon: String {
        switch self {
        case .kitchen: "flame"
        case .recipes: "book.pages"
        case .gear: "frying.pan"
        case .circuit: "trophy"
        }
    }
}

struct MiseStudioShell: View {
    @EnvironmentObject private var store: EmberStore
    @State private var tab = MiseStudioTab.kitchen
    @State private var protein: EmberProtein?
    @State private var preferences = false
    @State private var showingProfile = false
    @State private var cook: EmberRecipe?

    var body: some View {
        VStack(spacing: 0) {
            Group {
                switch tab {
                case .kitchen: MiseKitchenDashboard(showRecipes: browse, showCircuit: { select(.circuit) }, showSettings: { preferences = true }, showProfile: { showingProfile = true }, cook: { cook = $0 })
                case .recipes: MiseRecipeLibrary(protein: $protein) { cook = $0 }
                case .gear: MiseWorkshop()
                case .circuit: MiseCompetitionView()
                }
            }.frame(maxWidth: .infinity, maxHeight: .infinity)
            HStack(spacing: 0) {
                ForEach(MiseStudioTab.allCases, id: \.self) { item in
                    Button { select(item) } label: {
                        VStack(spacing: 5) {
                            Image(systemName: item.icon + (item == tab ? ".fill" : ""))
                                .font(.system(size: 19, weight: .medium)).frame(height: 22)
                            Text(item.rawValue).font(MiseType.strong(11))
                        }
                        .foregroundStyle(tab == item ? MiseInk.blue : MiseInk.muted)
                        .frame(maxWidth: .infinity, minHeight: 53)
                        .contentShape(Rectangle())
                    }.buttonStyle(.plain)
                        .accessibilityAddTraits(item == tab ? [.isSelected] : [])
                }
            }
            .padding(.horizontal, 13).padding(.top, 5)
            .background(MiseInk.canvas)
            .overlay(alignment: .top) { Rectangle().fill(MiseInk.edge).frame(height: 1) }
        }
        .background(MiseInk.canvas.ignoresSafeArea())
        .foregroundStyle(MiseInk.text)
        .sheet(isPresented: $preferences) { MisePreferences() }
        .sheet(isPresented: $showingProfile) { MiseChefRecord() }
        .fullScreenCover(item: $cook) { recipe in MiseCookFlow(recipe: recipe) }
    }

    private func select(_ selection: MiseStudioTab) {
        if selection != tab { MiseFeedback.tap() }
        tab = selection
    }

    private func browse(_ family: EmberProtein?) {
        protein = family
        select(.recipes)
    }
}
