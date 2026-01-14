# Railway 빠른 시작 가이드

## ⚡ 5분 안에 배포하기

### 1단계: Railway 가입
1. https://railway.app 접속
2. "Start a New Project" 클릭
3. GitHub 계정으로 로그인

### 2단계: PostgreSQL 생성
1. "New Project" 클릭
2. "Database" → "PostgreSQL" 선택
3. 자동으로 생성됨!

### 3단계: Spring Boot 배포
1. "New Service" → "Deploy from GitHub repo"
2. 백엔드 저장소 선택
3. **환경 변수 추가**:
   ```
   SPRING_DATASOURCE_URL=${{Postgres.DATABASE_URL}}
   ```
4. 자동 배포 완료!

### 4단계: React 배포
1. "New Service" → "Deploy from GitHub repo"
2. 프론트엔드 저장소 선택
3. **환경 변수 추가**:
   ```
   REACT_APP_API_URL=${{Backend.RAILWAY_PUBLIC_DOMAIN}}
   ```
4. 완료! 🎉

---

## 💰 비용
- **무료 크레딧**: $5/월
- **PostgreSQL**: 무료 포함
- **예상 사용량**: $2-3/월 (충분함)

---

## ✅ 완료!

이제 https://[도메인].railway.app 으로 접속하면 됩니다!

**자세한 내용은 `무료_서버_DB_가이드.md` 참고**
