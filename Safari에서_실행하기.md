# iPad Safari에서 index.html 실행하기 - 단계별 가이드

## 📱 방법 1: Files 앱 사용 (가장 쉬움!)

### 준비
1. **QZ 폴더 전체를 iPad에 복사**
   - AirDrop, iCloud Drive, USB 등 어떤 방법이든 OK

### 실행 단계

#### 1단계: Files 앱 열기
- iPad 홈 화면에서 **Files** 앱 찾기
- 파란색 폴더 아이콘

#### 2단계: QZ 폴더 찾기
- Files 앱에서 QZ 폴더 위치 확인
  - iCloud Drive
  - 내 iPad
  - 또는 다른 클라우드 서비스

#### 3단계: index.html 파일 열기
1. **QZ 폴더를 탭해서 열기**
2. **index.html 파일을 찾기**
3. **index.html 파일을 길게 누르기** (Long Press)
4. 메뉴가 나타남

#### 4단계: Safari에서 열기
1. 메뉴에서 **"공유"** 선택
2. 공유 메뉴에서 **"Safari에서 열기"** 선택
   - 또는 아래로 스크롤해서 "Safari에서 열기" 찾기
3. Safari가 자동으로 열리며 퀴즈가 실행됨!

## 📱 방법 2: 직접 Safari 주소창에 입력

### 준비
1. QZ 폴더가 iPad에 있어야 함
2. Files 앱에서 QZ 폴더의 위치 확인

### 실행 단계

#### 1단계: Safari 열기
- iPad의 Safari 브라우저 열기

#### 2단계: 주소창에 입력
1. 주소창 탭
2. 입력: `file:///var/mobile/Containers/Data/Application/[앱ID]/Documents/QZ/index.html`
   - ⚠️ 이 방법은 복잡하고 앱 ID를 알아야 함
   - **방법 1을 권장합니다!**

## 📱 방법 3: AirDrop으로 받은 경우

### 실행 단계
1. AirDrop으로 QZ 폴더 받기
2. 받은 파일을 탭
3. "Files에 저장" 선택
4. Files 앱에서 위의 **방법 1** 따라하기

## 📱 방법 4: iCloud Drive 사용

### 실행 단계
1. PC에서 iCloud Drive에 QZ 폴더 업로드
2. iPad에서 Files 앱 열기
3. iCloud Drive → QZ 폴더
4. index.html 길게 누르기
5. "Safari에서 열기" 선택

## 🎯 가장 쉬운 방법 (요약)

```
1. Files 앱 열기
   ↓
2. QZ 폴더 찾기
   ↓
3. index.html 길게 누르기
   ↓
4. "공유" 선택
   ↓
5. "Safari에서 열기" 선택
   ↓
완료! 🎉
```

## ⚠️ 주의사항

### 파일 구조 확인
- QZ 폴더 안에 `assets` 폴더도 있어야 함
- `index.html`과 `assets` 폴더가 같은 위치에 있어야 함

### 오디오 재생
- 로컬 파일로 열 경우 오디오가 재생되지 않을 수 있음
- 이미지와 텍스트는 정상 작동
- 오디오 없이도 퀴즈는 사용 가능

## 💡 팁

### 홈 화면에 추가하기
1. Safari에서 퀴즈가 열린 상태
2. 하단 공유 버튼(□↑) 클릭
3. "홈 화면에 추가" 선택
4. 다음부터는 홈 화면 아이콘만 탭하면 됨!

### 빠른 접근
- Files 앱에서 QZ 폴더를 즐겨찾기에 추가
- 자주 사용하는 위치로 설정

## 🔍 문제 해결

### "Safari에서 열기"가 안 보일 때
- 다른 앱에서 열기 옵션을 찾아보세요
- 또는 "공유" 메뉴에서 아래로 스크롤

### 파일이 안 열릴 때
- QZ 폴더 전체가 복사되었는지 확인
- assets 폴더도 함께 있는지 확인

### 이미지가 안 보일 때
- assets/images/ 폴더에 이미지 파일이 있는지 확인
- 파일 경로가 올바른지 확인
