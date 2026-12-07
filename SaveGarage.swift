import SwiftUI
import WebKit

@main struct SaveGarageApp: App {
    var body: some Scene { WindowGroup { ContentView() } }
}
final class Browser: NSObject, ObservableObject, WKNavigationDelegate, WKUIDelegate {
    @Published var status = "غير متصل"
    let web = WKWebView(frame: .zero)
    override init() { super.init(); web.navigationDelegate = self; web.uiDelegate = self; web.allowsBackForwardNavigationGestures = true }
    func connect(_ ip: String) {
        let parts = ip.trimmingCharacters(in: .whitespacesAndNewlines).split(separator: ".", omittingEmptySubsequences: false)
        guard parts.count == 4, parts.allSatisfy({ UInt8($0) != nil }), let url = URL(string: "http://\(parts.joined(separator: ".")):7283") else { status = "أدخل IPv4 الكمبيوتر"; return }
        status = "جاري الاتصال"; web.load(URLRequest(url: url, timeoutInterval: 20))
    }
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) { status = "تم تحميل الصفحة" }
    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) { status = error.localizedDescription }
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) { status = error.localizedDescription }
    func webView(_ webView: WKWebView, createWebViewWith configuration: WKWebViewConfiguration, for navigationAction: WKNavigationAction, windowFeatures: WKWindowFeatures) -> WKWebView? { if navigationAction.targetFrame == nil, let url = navigationAction.request.url { UIApplication.shared.open(url) }; return nil }
}
struct WebPanel: UIViewRepresentable {
    let web: WKWebView
    func makeUIView(context: Context) -> WKWebView { web }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
struct ContentView: View {
    @StateObject private var browser = Browser()
    @AppStorage("computerIP") private var ip = ""
    var body: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 12) {
                Label("Save Garage • GTA VI", systemImage: "gamecontroller.fill").font(.title2.bold())
                Text("أدخل عنوان الكمبيوتر، وليس البلايستيشن").font(.caption).foregroundStyle(.secondary)
                HStack { TextField("192.168.8.10", text: $ip).keyboardType(.numbersAndPunctuation).autocorrectionDisabled().textFieldStyle(.roundedBorder); Button("اتصال") { browser.connect(ip) }.buttonStyle(.borderedProminent).tint(.purple) }
                HStack { Button { browser.web.goBack() } label: { Image(systemName: "chevron.left") }; Spacer(); Button { browser.web.goForward() } label: { Image(systemName: "chevron.right") }; Spacer(); Button { browser.web.reload() } label: { Image(systemName: "arrow.clockwise") }; Spacer(); Button { browser.connect(ip) } label: { Image(systemName: "house") } }.font(.title3).tint(.purple)
                Text(browser.status).font(.caption).foregroundStyle(.secondary)
            }.padding().background(Color(uiColor: .secondarySystemBackground))
            WebPanel(web: browser.web)
        }.preferredColorScheme(.dark)
    }
}
