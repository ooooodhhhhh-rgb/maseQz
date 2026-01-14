# iPad에서 서버 없이 사용하기

## 🎯 목표: 서버 없이 iPad에서 직접 실행

## 방법 1: Files 앱 사용 (가장 간단!)

### 준비
1. **QZ 폴더 전체를 iPad에 복사**
   - 방법 A: AirDrop 사용
   - 방법 B: iCloud Drive 사용
   - 방법 C: USB 케이블로 파일 전송

### 실행 단계

1. **iPad의 Files 앱 열기**
2. **QZ 폴더 찾기**
3. **index.html 파일 길게 누르기**
4. **"공유" 선택**
5. **"Safari에서 열기" 선택**
6. **완료! 바로 사용 가능!**

### 홈 화면에 추가
1. Safari에서 열린 상태에서
2. 공유 버튼(□↑) 클릭
3. "홈 화면에 추가" 선택
4. 앱처럼 사용!

## 방법 2: AirDrop으로 전송

### PC에서 (Mac이 있는 경우)
1. QZ 폴더를 AirDrop으로 iPad에 전송
2. iPad에서 받기
3. Files 앱에서 열기

### Windows에서
1. iCloud Drive에 QZ 폴더 업로드
2. iPad에서 iCloud Drive 접속
3. Files 앱에서 열기

## 방법 3: USB 케이블 사용

1. iPad를 PC에 USB로 연결
2. iTunes/Finder에서 파일 전송
3. Files 앱에서 열기

## 📁 필요한 파일 구조 (iPad에 복사)

```
QZ/
├── index.html          ← 필수!
├── manifest.json       ← 필수!
└── assets/
    ├── audio/         ← MP3 파일들
    │   ├── question1.mp3
    │   ├── question2.mp3
    │   └── ...
    └── images/        ← 이미지 파일들
        ├── neptune_fountain.jpg
        └── ...
```

**중요**: assets 폴더와 그 안의 파일들도 모두 함께 복사해야 합니다!

## ⚠️ 주의사항

### 오디오 재생 제한
- iPad Safari에서 로컬 파일(file://)로 열 경우
- 일부 오디오 파일이 재생되지 않을 수 있습니다
- **해결책**: 
  - Safari에서 열기 (Chrome보다 Safari가 더 잘 작동)
  - 또는 오디오 없이 사용 (audio 속성 제거)

### 파일 경로
- 모든 파일이 같은 폴더 구조로 있어야 합니다
- assets 폴더가 index.html과 같은 위치에 있어야 합니다

## 💡 팁

### 빠른 접근
1. Files 앱에서 QZ 폴더를 즐겨찾기에 추가
2. 홈 화면에 추가하면 앱처럼 사용 가능

### 오디오 문제 해결
- 오디오가 재생되지 않으면, HTML에서 audio 속성을 제거하고 이미지만 사용
- 또는 작은 오디오 파일 사용 (용량이 작을수록 잘 작동)

## 🎉 완료!

이제 서버 없이 iPad에서 직접 사용할 수 있습니다!
