import SwiftUI
import StoreKit

struct MisePreferences: View {
    private static let privacyPolicyURL = URL(string: "https://www.freeprivacypolicy.com/live/236a38d0-f4cc-4e65-b285-ddd7221a31db")!

    @Environment(\.requestReview) private var requestReview
    @AppStorage("mise.haptics") private var haptics = true
    @AppStorage("mise.fahrenheit") private var fahrenheit = false
    @State private var tour = false
    @State private var scoreGuide = false
    @State private var privacy = false
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                MiseSheetHeader(title: "Settings")
                MiseTag(title: "Kitchen preferences").padding(.top, 8)
                VStack(spacing: 0) {
                    Toggle(isOn: $haptics) {
                        settingLabel("waveform", "Haptic feedback", "Tactile feedback during service.")
                    }.tint(MiseInk.blue).padding(14)
                    Divider().overlay(MiseInk.edge).padding(.leading, 14)
                    Toggle(isOn: $fahrenheit) {
                        settingLabel("thermometer.medium", "Fahrenheit", fahrenheit ? "Temperatures appear in °F." : "Temperatures appear in °C.")
                    }.tint(MiseInk.blue).padding(14)
                }.misePanel()
                MiseTag(title: "About the studio").padding(.top, 8)
                VStack(spacing: 0) {
                    actionRow("rectangle.stack", "Kitchen tour") { tour = true }
                    Divider().overlay(MiseInk.edge).padding(.leading, 14)
                    actionRow("chart.bar", "How scoring works") { scoreGuide = true }
                    Divider().overlay(MiseInk.edge).padding(.leading, 14)
                    actionRow("internaldrive", "Game data") { privacy = true }
                    Divider().overlay(MiseInk.edge).padding(.leading, 14)
                    Link(destination: Self.privacyPolicyURL) {
                        rowLabel("hand.raised", "Privacy Policy", accessory: "arrow.up.right")
                    }.buttonStyle(.plain)
                    Divider().overlay(MiseInk.edge).padding(.leading, 14)
                    actionRow("star", "Rate App") { requestReview() }
                }.misePanel()
                HStack {
                    MiseBrand(size: 24)
                    Spacer()
                    Text("VERSION " + (Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0"))
                        .font(MiseType.mono(10)).foregroundStyle(MiseInk.muted)
                }.padding(.top, 8)
            }.padding(20)
        }
        .background(MiseInk.canvas.ignoresSafeArea()).foregroundStyle(MiseInk.text)
        .fullScreenCover(isPresented: $tour) { MiseWelcomeTour { tour = false } }
        .sheet(isPresented: $privacy) {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    MiseSheetHeader(title: "Game data")
                    guide("On this iPhone", "Your progress, saved recipes, settings and service history are stored on this device. Removing the app removes its local game data.")
                    guide("Chef’s circuit", "Opening the circuit connects to the competition service using a random installation token. Finishing a competition submits its ticket and score. Offline submissions wait on this device until a connection is available.")
                    guide("Public standings", "The service uses a derived ID to assign a chef alias. Other players can see that alias and its score in the top 25. An entry stays on the board until a better personal score replaces it or other chefs move it out of the top 25.")
                }.padding(20)
            }.background(MiseInk.canvas.ignoresSafeArea()).foregroundStyle(MiseInk.text)
        }
        .sheet(isPresented: $scoreGuide) {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    MiseSheetHeader(title: "How judging works")
                    guide("Crust", "Give both sides time to brown. Watch the crust indicators and turn the cut while the surface still has room to develop. Match the spice in the brief.")
                    guide("Juiciness", "Pair the marinade and conditioning with the brief. Rest the cut in the serving window to keep the center juicy.")
                    guide("Doneness", "Watch the probe and pull the cut close to its target core temperature. Pro equipment increases your margin for error.")
                    guide("Rewards", "Every finished dish earns XP and kitchen credits. Beat a competition target to collect its medal and first-win prize.")
                }.padding(20)
            }.background(MiseInk.canvas.ignoresSafeArea()).foregroundStyle(MiseInk.text)
        }
    }

    private func settingLabel(_ icon: String, _ title: String, _ note: String) -> some View {
        HStack(spacing: 11) {
            Image(systemName: icon).foregroundStyle(MiseInk.blue).frame(width: 20)
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(MiseType.strong(16))
                Text(note).font(MiseType.body(14)).foregroundStyle(MiseInk.muted)
            }
        }
    }

    private func actionRow(_ icon: String, _ title: String, _ action: @escaping () -> Void) -> some View {
        Button(action: action) {
            rowLabel(icon, title, accessory: "chevron.right")
        }.buttonStyle(.plain)
    }

    private func rowLabel(_ icon: String, _ title: String, accessory: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon).foregroundStyle(MiseInk.blue).frame(width: 20)
            Text(title).font(MiseType.strong(16))
            Spacer()
            Image(systemName: accessory).foregroundStyle(MiseInk.muted).font(.system(size: 12, weight: .semibold))
        }.padding(15).contentShape(Rectangle())
    }

    private func guide(_ title: String, _ detail: String) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            Text(title).font(MiseType.display(25)).foregroundStyle(MiseInk.blue)
            Text(detail).font(MiseType.body(16)).foregroundStyle(MiseInk.muted)
        }.padding(15).frame(maxWidth: .infinity, alignment: .leading).misePanel()
    }
}

struct MiseChefRecord: View {
    @EnvironmentObject private var store: EmberStore
    @State private var result: EmberCookResult?
    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 14) {
                MiseSheetHeader(title: "Chef record")
                MiseRankPanel()
                HStack(spacing: 8) {
                    MiseSmallStat(title: "Cooks", value: "\(store.history.count)")
                    MiseSmallStat(title: "Best plate", value: store.history.map(\.score).max().map(String.init) ?? "—")
                    MiseSmallStat(title: "Credits", value: "\(store.credits)")
                }
                MiseSectionTitle(title: "Service history").padding(.top, 8)
                if store.history.isEmpty {
                    MiseEmptyPanel(symbol: "fork.knife", title: "Your first service awaits", detail: "Finish a recipe to record your score, tasting notes and rewards here.")
                } else {
                    ForEach(store.history) { record in
                        Button { result = record } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(record.recipeName).font(MiseType.bold(17))
                                    Text(record.date.formatted(.dateTime.locale(Locale(identifier: "en_US")).month(.abbreviated).day().year().hour().minute())).font(MiseType.body(13)).foregroundStyle(MiseInk.muted)
                                }
                                Spacer()
                                Text("\(record.score)").font(MiseType.display(27)).foregroundStyle(MiseInk.blue)
                                Image(systemName: "chevron.right").font(.caption).foregroundStyle(MiseInk.muted)
                            }.padding(13).misePanel(13)
                        }.buttonStyle(.plain)
                    }
                }
            }.padding(20)
        }.background(MiseInk.canvas.ignoresSafeArea()).foregroundStyle(MiseInk.text)
            .sheet(item: $result) { plate in
                ScrollView {
                    VStack(alignment: .leading, spacing: 15) {
                        MiseSheetHeader(title: "Tasting notes")
                        Text(plate.recipeName).font(MiseType.display(30))
                        Text(plate.date.formatted(.dateTime.locale(Locale(identifier: "en_US")).month(.wide).day().year().hour().minute())).font(MiseType.body(14)).foregroundStyle(MiseInk.muted)
                        HStack(spacing: 8) {
                            MiseSmallStat(title: "Crust", value: "\(plate.crust)")
                            MiseSmallStat(title: "Juiciness", value: "\(plate.juiciness)")
                            MiseSmallStat(title: "Doneness", value: "\(plate.doneness)")
                        }
                        MiseFactLine(name: "Plate score", value: "\(plate.score) / 100")
                        MiseFactLine(name: "Experience earned", value: "\(plate.xp) XP")
                        MiseFactLine(name: "Kitchen credits", value: "+\(plate.credits) cr")
                        if let id = plate.competitionID, let event = store.competitions.first(where: { $0.id == id }) {
                            MiseFactLine(name: event.name, value: plate.wonCompetition ? "Medal earned" : "Target \(event.targetScore)")
                        }
                    }.padding(20)
                }.background(MiseInk.canvas.ignoresSafeArea()).foregroundStyle(MiseInk.text)
                    .presentationDetents([.medium, .large])
            }
    }
}
