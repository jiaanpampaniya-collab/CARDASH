import SwiftUI
import WebKit

struct ContentView: View {
    var body: some View {
        CarDashBrowser()
            .ignoresSafeArea()
            .preferredColorScheme(.dark)
    }
}

struct CarDashBrowser: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        let webView = WKWebView(frame: .zero, configuration: configuration)

        webView.isOpaque = false
        webView.backgroundColor = UIColor(
            red: 8/255, green: 10/255, blue: 16/255, alpha: 1
        )
        webView.scrollView.backgroundColor = webView.backgroundColor
        webView.scrollView.bounces = false

        if let url = Bundle.main.url(
            forResource: "index",
            withExtension: "html"
        ) {
            webView.loadFileURL(
                url,
                allowingReadAccessTo: url.deletingLastPathComponent()
            )
        }

        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
