import SwiftUI

struct MiseLaunchShell<Content: View>: View {
    @StateObject private var router = MiseLaunchRouter(configuration: .production)
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @ViewBuilder let content: () -> Content

    var body: some View {
        ZStack {
            MiseInk.canvas.ignoresSafeArea()
            switch router.phase {
            case .loading:
                MiseWarmupView()
            case .kitchen:
                content()
            case .web(let url):
                MiseWebView(url: url, onInitialLoadFailure: router.openKitchen)
            }
        }
        .animation(reduceMotion ? nil : .easeOut(duration: 0.26), value: router.phase)
        .task { await router.resolve() }
    }
}
