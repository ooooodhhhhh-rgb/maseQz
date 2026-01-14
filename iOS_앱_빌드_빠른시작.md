# iOS 앱 빌드 - 빠른 시작 가이드

## ⚡ 5분 안에 iOS 앱 만들기

### 전제 조건
- ✅ Mac 컴퓨터 필요
- ✅ Xcode 설치 필요
- ✅ Node.js 설치 필요

---

## 🚀 빠른 시작 (3단계)

### 1단계: 의존성 설치
```bash
cd QZ
npm install
```

### 2단계: iOS 플랫폼 추가
```bash
npx cap add ios
npx cap sync
```

### 3단계: Xcode에서 빌드
```bash
npx cap open ios
```

Xcode가 열리면:
1. 상단에서 **iPad 선택** (또는 시뮬레이터)
2. **▶ (Run) 버튼 클릭**
3. 완료! 🎉

---

## 📱 iPad에 설치하기

### 방법 1: USB로 직접 설치 (가장 간단)
1. iPad를 Mac에 USB로 연결
2. Xcode 상단에서 iPad 선택
3. ▶ 버튼 클릭
4. 앱이 자동으로 설치되고 실행됩니다!

### 방법 2: 무선 설치 (WiFi)
1. Xcode → Window → Devices and Simulators
2. iPad 선택 → "Connect via network" 체크
3. 이후부터는 WiFi로 연결 가능

---

## ⚠️ 중요 사항

### 코드 서명 설정
1. Xcode에서 프로젝트 선택
2. "Signing & Capabilities" 탭
3. Team 선택 (Apple ID로 로그인)
4. Bundle Identifier 고유하게 변경

### 무료 Apple ID 사용 시
- 7일마다 재서명 필요
- 최대 3대의 디바이스에 설치 가능

### 유료 계정 ($99/년)
- 1년간 유효
- 제한 없이 설치 가능

---

## 🔄 파일 변경 후 업데이트

웹 파일(index.html, CSS, JS 등)을 수정한 후:

```bash
# 변경사항을 iOS 프로젝트에 동기화
npx cap sync ios

# Xcode 다시 열기
npx cap open ios

# 다시 빌드
```

---

## ✅ 완료!

이제 Safari 없이도 완전한 네이티브 iOS 앱으로 사용할 수 있습니다!

**자세한 내용은 `iOS_네이티브앱_빌드가이드.md` 참고**
