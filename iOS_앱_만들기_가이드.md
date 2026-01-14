# iPad용 iOS 앱 만들기 가이드

이 가이드는 HTML/CSS/JS로 만든 퀴즈를 **실제 iOS 앱(.ipa 파일)**으로 변환하는 방법을 설명합니다.

## 🎯 목표
- ✅ App Store에 등록 가능한 iOS 앱
- ✅ Safari 제한 없이 완전한 네이티브 앱
- ✅ 홈 화면에 설치 가능
- ✅ 오프라인 완벽 지원

---

## 📋 필요 사항

### 필수 요구사항
1. **Mac 컴퓨터** (필수!)
   - iOS 앱 빌드는 Mac에서만 가능합니다
   - Windows에서는 불가능합니다

2. **Xcode** (무료)
   - Mac App Store에서 다운로드
   - 최신 버전 권장

3. **Apple Developer 계정** (선택사항)
   - **무료**: 개발용 앱만 설치 가능 (7일마다 재서명 필요)
   - **유료 ($99/년)**: App Store 배포 및 1년간 유효한 앱

4. **Node.js** (이미 설치되어 있을 수 있음)
   - https://nodejs.org 에서 다운로드

---

## 🚀 설치 및 설정 (Mac에서)

### 1단계: Capacitor 설치

```bash
cd QZ
npm install
```

### 2단계: Capacitor 초기화

```bash
npx cap init
```

설정 질문에 답변:
- **App name**: MASERATI Quiz
- **App ID**: com.maserati.quiz
- **Web dir**: . (현재 디렉토리)

### 3단계: iOS 플랫폼 추가

```bash
npx cap add ios
```

### 4단계: iOS 프로젝트 생성

```bash
npx cap sync ios
```

이 명령어가 실행되면 `ios/` 폴더가 생성됩니다.

---

## 📱 Xcode에서 앱 빌드하기

### 1단계: Xcode 프로젝트 열기

```bash
npx cap open ios
```

또는 수동으로:
- `ios/App/App.xcworkspace` 파일을 Xcode로 열기

### 2단계: 프로젝트 설정

1. Xcode에서 왼쪽 프로젝트 네비게이터에서 **App** 선택
2. **Signing & Capabilities** 탭 선택
3. **Team** 선택:
   - 무료 계정: "Personal Team" 선택
   - 유료 계정: Apple Developer 계정 선택

### 3단계: 앱 아이콘 설정 (선택사항)

1. `ios/App/App/Assets.xcassets/AppIcon.appiconset/` 폴더에 아이콘 이미지 추가
2. 필요한 크기:
   - 1024x1024 (App Store용)
   - 180x180 (iPhone)
   - 152x152 (iPad)

### 4단계: 빌드 및 실행

#### 시뮬레이터에서 테스트:
1. 상단 툴바에서 시뮬레이터 선택 (예: "iPad Pro")
2. **▶️ Run** 버튼 클릭 (또는 `Cmd + R`)
3. 시뮬레이터에서 앱이 실행됩니다!

#### 실제 iPad에 설치:
1. iPad를 Mac에 USB로 연결
2. Xcode 상단에서 iPad 선택
3. **▶️ Run** 버튼 클릭
4. iPad에서 앱이 설치되고 실행됩니다!

---

## 📦 앱 배포 방법

### 방법 1: 개발용 설치 (무료, 7일 유효)

1. Xcode에서 **Product** → **Archive**
2. Archive 완료 후 **Distribute App** 클릭
3. **Development** 선택
4. iPad에 직접 설치

### 방법 2: TestFlight 배포 (유료 계정 필요)

1. Xcode에서 **Product** → **Archive**
2. **App Store Connect** 선택
3. TestFlight에 업로드
4. iPad에서 TestFlight 앱으로 설치

### 방법 3: App Store 배포 (유료 계정 필요)

1. App Store Connect에서 앱 등록
2. Xcode에서 Archive 후 업로드
3. 심사 제출
4. 승인 후 App Store에서 다운로드 가능

---

## 🔧 Windows에서 할 수 있는 작업

Windows에서는 iOS 앱을 직접 빌드할 수 없지만, 다음 작업은 가능합니다:

### 1. 프로젝트 준비
```bash
cd QZ
npm install
```

### 2. 설정 파일 확인
- `capacitor.config.json` 확인
- `package.json` 확인

### 3. Mac으로 전송
- QZ 폴더 전체를 Mac으로 전송
- Mac에서 위의 단계 따르기

---

## 💡 빠른 시작 (Mac 사용자)

```bash
# 1. 의존성 설치
cd QZ
npm install

# 2. Capacitor 초기화 (처음 한 번만)
npx cap init

# 3. iOS 플랫폼 추가
npx cap add ios

# 4. 프로젝트 동기화
npx cap sync ios

# 5. Xcode 열기
npx cap open ios
```

그 다음 Xcode에서 빌드하면 끝!

---

## ⚠️ 주의사항

### Windows 사용자
- ❌ Windows에서는 iOS 앱을 빌드할 수 없습니다
- ✅ Mac이 있거나 Mac 사용 가능한 환경이 필요합니다
- ✅ 클라우드 Mac 서비스 (MacStadium, AWS Mac 등) 사용 가능

### Apple Developer 계정
- **무료 계정**: 개발용으로만 사용 가능, 7일마다 재서명 필요
- **유료 계정 ($99/년)**: App Store 배포, 1년간 유효한 앱

### 코드 서명
- 앱을 실제 기기에 설치하려면 코드 서명이 필요합니다
- Xcode에서 자동으로 처리해줍니다

---

## 🎯 대안: Android 앱 만들기

iOS 앱이 어렵다면 Android 앱도 만들 수 있습니다:

```bash
# Android 플랫폼 추가
npx cap add android

# Android Studio 열기
npx cap open android
```

Android는 Windows에서도 빌드 가능합니다!

---

## 📚 추가 리소스

- [Capacitor 공식 문서](https://capacitorjs.com/docs)
- [Apple Developer 가이드](https://developer.apple.com/documentation/)
- [Xcode 다운로드](https://apps.apple.com/app/xcode/id497799835)

---

## ✅ 완료!

이제 HTML/CSS/JS로 만든 퀴즈를 실제 iOS 앱으로 변환할 수 있습니다! 🎉
