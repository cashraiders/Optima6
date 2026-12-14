import SwiftUI
import UIKit
@preconcurrency import WebKit

struct MiseWebView: UIViewRepresentable {
    let url: URL
    let onInitialLoadFailure: () -> Void

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []

        let webView = WKWebView(frame: .zero, configuration: configuration)
        let coordinator = context.coordinator
        coordinator.webView = webView
        webView.navigationDelegate = coordinator
        webView.allowsBackForwardNavigationGestures = true
        webView.scrollView.showsHorizontalScrollIndicator = false

        let refreshControl = UIRefreshControl()
        refreshControl.addTarget(coordinator, action: #selector(Coordinator.refresh), for: .valueChanged)
        webView.scrollView.refreshControl = refreshControl
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(onInitialLoadFailure: onInitialLoadFailure)
    }

    final class Coordinator: NSObject, WKNavigationDelegate {
        weak var webView: WKWebView?

        private let onInitialLoadFailure: () -> Void
        private var loadedPage = false

        init(onInitialLoadFailure: @escaping () -> Void) {
            self.onInitialLoadFailure = onInitialLoadFailure
        }

        @objc func refresh() {
            webView?.reload()
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            loadedPage = true
            webView.scrollView.refreshControl?.endRefreshing()
        }

        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: any Error) {
            handleFailure(webView, error: error)
        }

        func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: any Error) {
            handleFailure(webView, error: error)
        }

        func webView(
            _ webView: WKWebView,
            decidePolicyFor navigationAction: WKNavigationAction,
            decisionHandler: @escaping @MainActor (WKNavigationActionPolicy) -> Void
        ) {
            if let url = navigationAction.request.url,
               let scheme = url.scheme?.lowercased(),
               ["tel", "mailto", "tg", "phonepe", "paytmmp"].contains(scheme) {
                if navigationAction.navigationType == .linkActivated {
                    UIApplication.shared.open(url)
                }
                decisionHandler(.cancel)
            } else {
                decisionHandler(.allow)
            }
        }

        private func handleFailure(_ webView: WKWebView, error: any Error) {
            webView.scrollView.refreshControl?.endRefreshing()
            let failure = error as NSError
            if !loadedPage, failure.domain != NSURLErrorDomain || failure.code != NSURLErrorCancelled {
                onInitialLoadFailure()
            }
        }
    }
}
