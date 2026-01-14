# MASERATI Quiz - 로컬 앱 설치 가이드

호스팅 없이, 서버 없이 실행할 수 있는 로컬 데스크톱 앱입니다.

## 설치 방법

### 방법 1: Electron으로 실행 (개발 모드)

1. **Node.js 설치** (아직 없다면)
   - https://nodejs.org 에서 다운로드
   - LTS 버전 권장

2. **의존성 설치**
   ```bash
   cd QZ
   npm install
   ```

3. **앱 실행**
   ```bash
   npm start
   ```

### 방법 2: 실행 파일 빌드 (배포용)

1. **빌드**
   ```bash
   npm run build
   ```

2. **실행 파일 위치**
   - Windows: `dist/MASERATI Quiz Setup.exe`
   - Mac: `dist/MASERATI Quiz.dmg`
   - Linux: `dist/MASERATI Quiz.AppImage`

3. **설치 및 실행**
   - 빌드된 파일을 더블클릭하여 설치
   - 설치 후 바로 실행 가능

## 간단한 방법: HTML 파일 직접 열기

Electron 설치가 번거롭다면:

1. **`index.html` 파일을 더블클릭**
2. 브라우저에서 열림
3. ⚠️ 주의: 일부 브라우저에서는 오디오 재생이 제한될 수 있습니다
   - Chrome/Edge: 대부분 정상 작동
   - Firefox: 정상 작동
   - Safari: 제한적

## 파일 구조

```
QZ/
├── index.html          # 메인 HTML 파일
├── main.js            # Electron 메인 프로세스
├── package.json       # Node.js 설정
├── assets/
│   ├── audio/        # MP3 파일들
│   ├── images/       # 이미지 파일들
│   └── icons/        # 앱 아이콘
└── README_로컬앱.md  # 이 파일
```

## 장점

✅ **서버 불필요** - 웹 서버 없이 실행  
✅ **오프라인 작동** - 인터넷 연결 불필요  
✅ **설치 간편** - 실행 파일만 더블클릭  
✅ **로컬 파일 접근** - MP3, 이미지 모두 정상 작동  

## 문제 해결

### Electron이 실행되지 않을 때
- Node.js가 설치되어 있는지 확인
- `npm install`을 먼저 실행했는지 확인

### 오디오가 재생되지 않을 때
- 파일 경로가 올바른지 확인
- `assets/audio/` 폴더에 MP3 파일이 있는지 확인

### 빌드가 실패할 때
- `electron-builder`가 설치되어 있는지 확인
- `npm install`을 다시 실행

## 빠른 시작 (가장 간단)

1. `index.html` 파일을 더블클릭
2. 브라우저에서 열림
3. 바로 사용 가능!

(단, Chrome/Edge 브라우저 권장)
