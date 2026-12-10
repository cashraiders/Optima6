import SwiftUI

@main
struct MiseKitchenApp: App {
    @StateObject private var kitchen = EmberStore()
    @StateObject private var circuit = MiseContestWire()

    @Environment(\.scenePhase) private var scenePhase

    init() { MiseType.register() }

    var body: some Scene {
        WindowGroup {
            MiseLaunchRoot()
                .environmentObject(kitchen)
                .environmentObject(circuit)
                .environment(\.locale, Locale(identifier: "en_US"))
                .preferredColorScheme(.dark)
                .tint(MiseInk.blue)
                .onChange(of: scenePhase) { _, phase in circuit.setForeground(phase == .active) }
        }
    }
}
