# iOS 네이티브 앱 - 전체 가이드

## 📱 개요

이 프로젝트는 HTML/CSS/JavaScript로 만든 퀴즈를 **완전한 iOS 네이티브 앱**으로 변환합니다.

### 특징
- ✅ **Safari 제한 없음** - 완전한 네이티브 앱
- ✅ **오프라인 작동** - 인터넷 연결 불필요
- ✅ **직접 설치** - App Store 없이 .ipa 파일로 설치
- ✅ **모든 기능 정상** - 이미지, 오디오 모두 작동

---

## 🚀 빠른 시작

### 1. Mac에서 빌드하기

```bash
# 의존성 설치
npm install

# iOS 플랫폼 추가 (처음 한 번만)
npx cap add ios
npx cap sync

# Xcode 열기
npx cap open ios
```

### 2. Xcode에서 빌드

1. Xcode가 자동으로 열림
2. 상단에서 iPad 선택
3. ▶ (Run) 버튼 클릭
4. 앱이 iPad에 설치됩니다! 🎉

---

## 📚 상세 가이드

### 빌드 가이드
- **전체 가이드**: `iOS_네이티브앱_빌드가이드.md`
- **빠른 시작**: `iOS_앱_빌드_빠른시작.md`

### 사용 가이드
- **사용법**: `iOS_앱_사용법.md`

---

## ⚠️ 중요 사항

### 필수 요구사항
- **Mac 컴퓨터** (필수!)
- **Xcode** (Mac App Store에서 무료 다운로드)
- **Node.js** (https://nodejs.org)

### 코드 서명
- **무료 Apple ID**: 7일마다 재서명 필요, 최대 3대 설치
- **유료 계정 ($99/년)**: 1년 유효, 제한 없음

---

## 🔄 워크플로우

### 개발 중
1. 웹 파일 수정 (index.html, CSS, JS)
2. `npx cap sync ios` 실행
3. Xcode에서 다시 빌드
4. iPad에 자동 설치

### 배포
1. Xcode에서 Archive 생성
2. .ipa 파일 생성
3. 여러 iPad에 배포

---

## 📁 파일 구조

```
QZ/
├── index.html              # 메인 HTML
├── assets/                 # 이미지, 오디오, 아이콘
├── capacitor.config.json   # Capacitor 설정
├── package.json            # Node.js 설정
├── ios/                    # iOS 프로젝트 (자동 생성)
│   └── App/
│       └── App.xcworkspace # Xcode 프로젝트
└── [가이드 파일들]
```

---

## 🆚 다른 방법과 비교

### PWA (Progressive Web App)
- ❌ Safari 제한 있음
- ✅ 서버 불필요
- ✅ 홈 화면 추가 가능

### HTTP 서버
- ✅ 모든 기능 작동
- ❌ 서버 필요
- ❌ 인터넷 연결 필요

### **iOS 네이티브 앱 (이 방법)** ⭐
- ✅ Safari 제한 없음
- ✅ 서버 불필요
- ✅ 오프라인 완벽 지원
- ✅ 완전한 네이티브 앱

---

## 🎯 추천 사용 시나리오

### 시나리오 1: 한 대의 iPad에 설치
1. Mac에서 빌드
2. USB로 iPad 연결
3. Xcode에서 직접 설치

### 시나리오 2: 여러 iPad에 배포
1. Mac에서 .ipa 파일 생성
2. 각 iPad에 .ipa 파일 전송
3. Apple Configurator 2로 설치

### 시나리오 3: 개발 및 테스트
1. 웹 파일 수정
2. `npx cap sync ios`
3. Xcode에서 다시 빌드
4. 반복

---

## 💡 팁

### 앱 아이콘 변경
- Xcode: `ios/App/App/Assets.xcassets/AppIcon.appiconset/`
- 또는 `assets/icons/` 폴더의 이미지 사용

### 앱 이름 변경
- `capacitor.config.json`의 `appName` 수정
- 또는 Xcode 프로젝트 설정에서 변경

### 오프라인 테스트
- WiFi 끄기
- 앱 실행
- 모든 기능이 정상 작동해야 합니다

---

## 🐛 문제 해결

### 빌드 오류
- Xcode → Product → Clean Build Folder
- `npx cap sync ios` 다시 실행

### 설치 오류
- 설정 → 일반 → VPN 및 기기 관리
- 개발자 앱 신뢰 설정

### 자세한 문제 해결
- `iOS_네이티브앱_빌드가이드.md`의 "문제 해결" 섹션 참고

---

## ✅ 완료!

이제 Safari 없이도 완전한 네이티브 iOS 앱으로 사용할 수 있습니다!

**자세한 내용은 각 가이드 문서를 참고하세요.**
