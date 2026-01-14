# iOS 네이티브 앱 빌드 및 사용 가이드

이 가이드는 HTML/CSS/JavaScript로 만든 퀴즈를 **실제 iOS 앱(.ipa)**으로 빌드하고 설치하는 방법을 설명합니다.

## 🎯 목표
- ✅ App Store 없이 직접 설치 가능한 iOS 앱
- ✅ Safari 제한 없이 완전한 네이티브 앱
- ✅ 오프라인 완벽 지원
- ✅ 모든 기능 정상 작동
- ✅ APK처럼 직접 설치 가능한 .ipa 파일

---

## 📋 준비사항

### 필수 요구사항
1. **Mac 컴퓨터** (필수!)
   - iOS 앱 빌드는 Mac에서만 가능합니다
   - Windows에서는 빌드할 수 없습니다

2. **Xcode 설치**
   - Mac App Store에서 무료로 다운로드
   - 최신 버전 권장

3. **Node.js 설치**
   - https://nodejs.org 에서 다운로드
   - LTS 버전 권장

4. **Apple Developer 계정** (선택사항)
   - 무료 계정: 개발용 앱만 설치 가능 (7일 제한)
   - 유료 계정 ($99/년): 배포용 앱 설치 가능

---

## 🚀 빌드 방법

### 1단계: 프로젝트 준비

#### Windows에서 작업하는 경우:
1. **QZ 폴더 전체를 Mac으로 복사**
   - USB, 네트워크 공유, 클라우드 등 사용 가능

#### Mac에서 작업하는 경우:
1. **QZ 폴더로 이동**
   ```bash
   cd /path/to/QZ
   ```

### 2단계: 의존성 설치

```bash
npm install
```

### 3단계: Capacitor 초기화 (처음 한 번만)

```bash
# Capacitor CLI 전역 설치
npm install -g @capacitor/cli

# iOS 플랫폼 추가
npx cap add ios

# 프로젝트 동기화
npx cap sync
```

### 4단계: iOS 프로젝트 열기

```bash
npx cap open ios
```

이 명령어가 실행되면:
- Xcode가 자동으로 열립니다
- `ios/App/App.xcworkspace` 파일이 열립니다

---

## 📱 Xcode에서 빌드하기

### 1단계: 프로젝트 설정

1. **Xcode에서 프로젝트 열기**
   - `ios/App/App.xcworkspace` 파일 열기
   - ⚠️ `.xcodeproj`가 아닌 `.xcworkspace`를 열어야 합니다!

2. **번들 ID 설정**
   - 왼쪽 프로젝트 네비게이터에서 "App" 선택
   - "Signing & Capabilities" 탭 선택
   - Bundle Identifier 변경 (예: `com.yourcompany.maseratiquiz`)

3. **팀(Team) 선택**
   - "Signing & Capabilities"에서 Team 선택
   - Apple ID로 로그인하면 자동으로 나타납니다

### 2단계: 디바이스 선택

1. **상단 툴바에서 디바이스 선택**
   - "Any iOS Device" 또는 연결된 iPad 선택
   - 시뮬레이터도 선택 가능

### 3단계: 빌드 및 실행

#### 방법 A: 직접 iPad에 설치 (권장)

1. **iPad를 Mac에 USB로 연결**
2. **Xcode 상단에서 iPad 선택**
3. **▶ (Run) 버튼 클릭**
   - 또는 `Cmd + R` 단축키
4. **앱이 iPad에 설치되고 실행됩니다!** 🎉

#### 방법 B: .ipa 파일 생성 (배포용)

1. **Product → Archive 선택**
2. **Archive 완료 후 Organizer 창이 열림**
3. **"Distribute App" 클릭**
4. **배포 방법 선택:**
   - **Ad Hoc**: 특정 iPad에 직접 설치
   - **Development**: 개발용 설치
   - **App Store**: App Store 배포 (유료 계정 필요)

---

## 📲 iPad에 설치하기

### 방법 1: Xcode에서 직접 설치 (가장 간단)

1. **iPad를 Mac에 USB로 연결**
2. **Xcode에서 ▶ 버튼 클릭**
3. **자동으로 설치되고 실행됩니다**

### 방법 2: .ipa 파일로 설치

#### 준비:
1. **.ipa 파일 생성** (위의 "방법 B" 참고)
2. **Apple Configurator 2 설치** (Mac App Store)

#### 설치:
1. **Apple Configurator 2 실행**
2. **iPad 연결**
3. **.ipa 파일을 드래그 앤 드롭**
4. **설치 완료!**

### 방법 3: TestFlight 사용 (배포용)

1. **App Store Connect에서 TestFlight 설정**
2. **.ipa 파일 업로드**
3. **iPad에서 TestFlight 앱으로 설치**

---

## 🔧 자주 사용하는 명령어

### 프로젝트 동기화
```bash
# 웹 파일 변경 후 iOS 프로젝트에 반영
npx cap sync ios
```

### Xcode 열기
```bash
npx cap open ios
```

### Android 빌드 (참고)
```bash
npx cap open android
```

---

## ⚠️ 주의사항

### 코드 서명 (Code Signing)
- **무료 Apple ID**: 7일마다 재서명 필요
- **유료 계정**: 1년간 유효

### 배포 제한
- **무료 계정**: 최대 3대의 디바이스에 설치 가능
- **유료 계정**: 제한 없음

### 파일 경로
- Capacitor는 `assets/` 폴더의 파일들을 자동으로 번들에 포함시킵니다
- 모든 이미지, 오디오 파일이 앱에 포함됩니다

---

## 🐛 문제 해결

### "No such module 'Capacitor'" 오류
```bash
cd ios/App
pod install
cd ../..
npx cap sync ios
```

### 빌드 실패 시
1. **Xcode → Product → Clean Build Folder** (`Cmd + Shift + K`)
2. **다시 빌드 시도**

### 앱이 설치되지 않을 때
1. **iPad 설정 → 일반 → VPN 및 기기 관리**
2. **개발자 앱 신뢰 설정**

### 오디오가 재생되지 않을 때
- Capacitor는 로컬 파일 접근이 완벽합니다
- 모든 오디오 파일이 정상 작동해야 합니다

---

## 📦 최종 결과물

빌드가 완료되면:
- ✅ **완전한 iOS 네이티브 앱**
- ✅ **Safari 제한 없음**
- ✅ **오프라인 완벽 지원**
- ✅ **모든 기능 정상 작동**
- ✅ **홈 화면에 앱 아이콘으로 설치**
- ✅ **APK처럼 .ipa 파일로 배포 가능**

---

## 🎉 완료!

이제 Safari 없이도 완전한 네이티브 iOS 앱으로 사용할 수 있습니다!

### 다음 단계
- 앱 아이콘 커스터마이징: `ios/App/App/Assets.xcassets/AppIcon.appiconset/`
- 앱 이름 변경: Xcode 프로젝트 설정에서 변경
- 스플래시 스크린 설정: `capacitor.config.json`에서 설정

### 관련 문서
- **빠른 시작**: `iOS_앱_빌드_빠른시작.md`
- **사용법**: `iOS_앱_사용법.md`
