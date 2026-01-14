# Swift Playgrounds로 하이브리드 앱 만들기

iPad에서 Swift Playgrounds 앱을 사용해서 HTML/CSS/JavaScript 퀴즈를 **하이브리드 앱**으로 만드는 가이드입니다.

## 🎯 목표
- ✅ iPad에서 직접 앱 만들기 (Mac 불필요!)
- ✅ Swift Playgrounds 앱만 있으면 됨
- ✅ WKWebView로 HTML 로드
- ✅ 완전한 네이티브 앱처럼 작동

---

## 📋 준비사항

### 필수
1. **iPad** (iOS 15.0 이상)
2. **Swift Playgrounds 앱** (App Store에서 무료 다운로드)
3. **QZ 폴더** (HTML, CSS, JS, assets 포함)

---

## 🚀 앱 만들기 (단계별)

### 1단계: Swift Playgrounds 앱 열기

1. **iPad에서 Swift Playgrounds 앱 실행**
2. **"앱 만들기" 선택**
3. **"빈 앱" 선택**
4. **앱 이름 입력** (예: "MASERATI Quiz")

### 2단계: Swift 코드 작성

Swift Playgrounds에서 다음 코드를 작성합니다:

```swift
import SwiftUI
import WebKit

struct ContentView: View {
    var body: some View {
        WebView(url: Bundle.main.url(forResource: "index", withExtension: "html")!)
    }
}

struct WebView: UIViewRepresentable {
    let url: URL
    
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        return webView
    }
    
    func updateUIView(_ webView: WKWebView, context: Context) {
        let request = URLRequest(url: url)
        webView.load(request)
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    class Coordinator: NSObject, WKNavigationDelegate {
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            // 페이지 로드 완료
        }
    }
}

@main
struct MaseratiQuizApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
```

### 3단계: HTML 파일 추가

1. **Swift Playgrounds에서 "파일 추가" 선택**
2. **QZ 폴더의 `index.html` 파일 추가**
3. **`assets` 폴더 전체 추가** (이미지, 오디오 포함)

### 4단계: 파일 구조 확인

Swift Playgrounds 앱 내에서:
```
앱 이름/
├── ContentView.swift (위의 Swift 코드)
├── index.html
└── assets/
    ├── images/
    ├── audio/
    └── icons/
```

### 5단계: 앱 실행

1. **▶ (실행) 버튼 클릭**
2. **앱이 실행됩니다!** 🎉

---

## 📱 앱 빌드 및 설치

### Swift Playgrounds에서 앱 내보내기

1. **Swift Playgrounds에서 앱 프로젝트 열기**
2. **상단 메뉴에서 "공유" 선택**
3. **"앱으로 내보내기" 선택**
4. **앱이 홈 화면에 설치됩니다!**

---

## 🔧 고급 설정

### 로컬 파일 접근 허용

Swift 코드에 추가:

```swift
func makeUIView(context: Context) -> WKWebView {
    let configuration = WKWebViewConfiguration()
    configuration.preferences.setValue(true, forKey: "allowFileAccessFromFileURLs")
    configuration.setValue(true, forKey: "allowUniversalAccessFromFileURLs")
    
    let webView = WKWebView(frame: .zero, configuration: configuration)
    webView.navigationDelegate = context.coordinator
    return webView
}
```

### 오디오 재생 허용

```swift
import AVFoundation

// AppDelegate 또는 SceneDelegate에서
func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
    do {
        try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        try AVAudioSession.sharedInstance().setActive(true)
    } catch {
        print("오디오 세션 설정 실패: \(error)")
    }
    return true
}
```

---

## 💡 팁

### 파일 경로 확인
- HTML 파일에서 `assets/` 경로는 그대로 사용 가능
- Swift Playgrounds가 자동으로 번들에 포함시킵니다

### 오프라인 작동
- 모든 파일이 앱 번들에 포함되므로 오프라인에서도 작동합니다

### 앱 아이콘 설정
- Swift Playgrounds에서 앱 설정 → 아이콘 선택

---

## 🐛 문제 해결

### HTML 파일이 로드되지 않을 때
- 파일이 프로젝트에 추가되었는지 확인
- 파일 이름이 정확한지 확인 (`index.html`)

### 이미지/오디오가 표시되지 않을 때
- `assets` 폴더가 프로젝트에 포함되었는지 확인
- HTML에서 경로가 올바른지 확인 (`assets/images/...`)

### 오디오가 재생되지 않을 때
- 위의 "오디오 재생 허용" 코드 추가
- iPad 볼륨 확인

---

## ✅ 완료!

이제 iPad에서 직접 만든 하이브리드 앱을 사용할 수 있습니다!

**장점:**
- ✅ Mac 불필요
- ✅ Xcode 불필요
- ✅ iPad에서 직접 만들기
- ✅ 완전한 네이티브 앱
