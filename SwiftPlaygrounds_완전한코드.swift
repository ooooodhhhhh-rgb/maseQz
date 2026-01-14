//
//  ContentView.swift
//  MASERATI Quiz
//
//  Swift Playgrounds용 완전한 하이브리드 앱 코드
//

import SwiftUI
import WebKit
import AVFoundation

// MARK: - 메인 앱
@main
struct MaseratiQuizApp: App {
    init() {
        // 오디오 재생 허용 설정
        setupAudioSession()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
    
    private func setupAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [])
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("오디오 세션 설정 실패: \(error.localizedDescription)")
        }
    }
}

// MARK: - 메인 뷰
struct ContentView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            if let htmlURL = Bundle.main.url(forResource: "index", withExtension: "html") {
                WebView(url: htmlURL)
            } else {
                VStack {
                    Text("index.html 파일을 찾을 수 없습니다")
                        .foregroundColor(.white)
                        .padding()
                    
                    Text("프로젝트에 index.html 파일을 추가해주세요")
                        .foregroundColor(.gray)
                        .font(.caption)
                }
            }
        }
    }
}

// MARK: - WebView 래퍼
struct WebView: UIViewRepresentable {
    let url: URL
    
    func makeUIView(context: Context) -> WKWebView {
        // WebView 설정
        let configuration = WKWebViewConfiguration()
        
        // 로컬 파일 접근 허용
        configuration.preferences.setValue(true, forKey: "allowFileAccessFromFileURLs")
        if #available(iOS 14.0, *) {
            configuration.defaultWebpagePreferences.allowsContentJavaScript = true
        }
        
        // 미디어 자동 재생 허용
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []
        
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        webView.allowsBackForwardNavigationGestures = false
        
        // 배경색 설정
        webView.backgroundColor = .black
        webView.isOpaque = false
        webView.scrollView.backgroundColor = .black
        
        return webView
    }
    
    func updateUIView(_ webView: WKWebView, context: Context) {
        // URL 로드
        let request = URLRequest(url: url)
        webView.load(request)
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    // MARK: - Navigation Delegate
    class Coordinator: NSObject, WKNavigationDelegate {
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            print("페이지 로드 완료")
        }
        
        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            print("페이지 로드 실패: \(error.localizedDescription)")
        }
        
        func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            // 모든 네비게이션 허용
            decisionHandler(.allow)
        }
    }
}

// MARK: - 프리뷰 (Swift Playgrounds에서 사용)
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
