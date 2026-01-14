# 무료 서버 & PostgreSQL 설정 가이드

Spring + React 프로젝트를 위한 **완전 무료** 서버 및 PostgreSQL 데이터베이스 설정 가이드입니다.

## 🎯 추천 조합

### 옵션 1: Railway (가장 추천!) ⭐
- **서버**: 무료 크레딧 $5/월 (충분함)
- **PostgreSQL**: 무료 포함
- **장점**: 설정 간단, 자동 배포, 무료 크레딧 충분

### 옵션 2: Render
- **서버**: 무료 티어 (제한적)
- **PostgreSQL**: 무료 티어
- **장점**: 완전 무료, 15분 비활성화 후 슬리프 모드

### 옵션 3: Supabase + Vercel
- **PostgreSQL**: Supabase (완전 무료)
- **서버**: Vercel (프론트엔드 무료) + Serverless Functions
- **장점**: 각각 최고의 무료 서비스

---

## 🚂 옵션 1: Railway (가장 추천!)

### Railway 무료 크레딧
- **$5/월 무료 크레딧** (충분히 사용 가능)
- **PostgreSQL 무료 포함**
- **자동 배포**
- **SSL 자동 설정**

### 1단계: Railway 가입
1. https://railway.app 접속
2. GitHub 계정으로 로그인
3. 무료 플랜 선택

### 2단계: PostgreSQL 데이터베이스 생성
1. Railway 대시보드 → "New Project"
2. "Database" → "PostgreSQL" 선택
3. 자동으로 생성됨
4. **연결 정보 확인**:
   - Host, Port, Database, User, Password 자동 생성

### 3단계: Spring Boot 배포
1. GitHub에 프로젝트 푸시
2. Railway → "New Project" → "Deploy from GitHub repo"
3. 저장소 선택
4. **빌드 설정**:
   - Build Command: `cd backend && ./mvnw clean package`
   - Start Command: `cd backend && java -jar target/app.jar`
5. **환경 변수 설정**:
   ```
   DATABASE_URL=${{Postgres.DATABASE_URL}}
   SPRING_DATASOURCE_URL=jdbc:postgresql://${{Postgres.PGHOST}}:${{Postgres.PGPORT}}/${{Postgres.PGDATABASE}}
   SPRING_DATASOURCE_USERNAME=${{Postgres.PGUSER}}
   SPRING_DATASOURCE_PASSWORD=${{Postgres.PGPASSWORD}}
   ```

### 4단계: React 앱 배포
1. Railway → "New Service" → "Deploy from GitHub repo"
2. 프론트엔드 저장소 선택
3. **빌드 설정**:
   - Build Command: `npm install && npm run build`
   - Start Command: `npx serve -s build`
4. **환경 변수**:
   ```
   REACT_APP_API_URL=https://[백엔드도메인]
   ```

### 장점
- ✅ 설정 매우 간단
- ✅ 자동 배포
- ✅ SSL 자동 설정
- ✅ PostgreSQL 무료 포함
- ✅ $5/월 크레딧으로 충분

---

## 🎨 옵션 2: Render

### Render 무료 티어
- **서버**: 무료 (15분 비활성화 시 슬리프)
- **PostgreSQL**: 무료 (90일 후 삭제, 연장 가능)
- **완전 무료**

### 1단계: Render 가입
1. https://render.com 접속
2. GitHub 계정으로 로그인
3. 무료 플랜 선택

### 2단계: PostgreSQL 데이터베이스 생성
1. Render 대시보드 → "New +" → "PostgreSQL"
2. 이름: `quiz-db`
3. 데이터베이스: `quiz_db`
4. 지역: Singapore (가까운 곳)
5. "Create Database" 클릭
6. **연결 정보 확인**:
   - Internal Database URL 자동 생성

### 3단계: Spring Boot 배포
1. Render → "New +" → "Web Service"
2. GitHub 저장소 연결
3. **설정**:
   - Name: `quiz-backend`
   - Environment: `Java`
   - Build Command: `cd backend && ./mvnw clean package`
   - Start Command: `cd backend && java -jar target/app.jar`
4. **환경 변수**:
   ```
   SPRING_DATASOURCE_URL=${{quiz-db.internalDatabaseUrl}}
   SPRING_PROFILES_ACTIVE=production
   ```

### 4단계: React 앱 배포
1. Render → "New +" → "Static Site"
2. GitHub 저장소 연결
3. **설정**:
   - Build Command: `npm install && npm run build`
   - Publish Directory: `build`
4. **환경 변수**:
   ```
   REACT_APP_API_URL=https://[백엔드도메인]
   ```

### 주의사항
- ⚠️ 무료 서버는 15분 비활성화 시 슬리프 모드
- ⚠️ 첫 요청 시 깨어나는데 시간 소요 (약 30초)
- ⚠️ PostgreSQL 무료는 90일 후 삭제 (연장 가능)

---

## 🔥 옵션 3: Supabase + Vercel (완전 무료!)

### Supabase (PostgreSQL)
- **완전 무료**
- **500MB 데이터베이스**
- **2GB 파일 스토리지**
- **무제한 API 요청**

### Vercel (프론트엔드)
- **완전 무료**
- **무제한 배포**
- **자동 SSL**
- **Serverless Functions 지원**

### 1단계: Supabase 설정
1. https://supabase.com 접속
2. GitHub 계정으로 로그인
3. "New Project" 생성
4. **연결 정보 확인**:
   - Project URL: `https://xxxxx.supabase.co`
   - API Key: `eyJhbGc...`
   - Database URL: `postgresql://postgres:[PASSWORD]@db.xxxxx.supabase.co:5432/postgres`

### 2단계: Spring Boot 설정
```properties
# application.properties
spring.datasource.url=jdbc:postgresql://db.[프로젝트ID].supabase.co:5432/postgres
spring.datasource.username=postgres
spring.datasource.password=[비밀번호]
spring.datasource.driver-class-name=org.postgresql.Driver
```

### 3단계: Vercel 배포
1. https://vercel.com 접속
2. GitHub 저장소 연결
3. **프론트엔드 자동 배포**
4. **환경 변수**:
   ```
   REACT_APP_API_URL=[백엔드URL]
   ```

### 4단계: 백엔드 배포 (선택)
- **옵션 A**: Railway 또는 Render 사용
- **옵션 B**: Vercel Serverless Functions 사용

---

## 📊 비교표

| 서비스 | 서버 | PostgreSQL | 장점 | 단점 |
|--------|------|------------|------|------|
| **Railway** | $5/월 크레딧 | 무료 포함 | 설정 간단, 자동 배포 | 크레딧 소진 시 과금 |
| **Render** | 무료 (슬리프) | 무료 (90일) | 완전 무료 | 슬리프 모드, 느린 시작 |
| **Supabase + Vercel** | Vercel 무료 | Supabase 무료 | 각각 최고 | 백엔드 별도 필요 |

---

## 🚀 빠른 시작 (Railway 추천)

### 1. Railway 가입
- https://railway.app
- GitHub 로그인

### 2. PostgreSQL 생성
- New Project → Database → PostgreSQL

### 3. Spring Boot 배포
- New Project → Deploy from GitHub
- 저장소 선택
- 환경 변수 설정

### 4. React 배포
- New Service → Deploy from GitHub
- 프론트엔드 저장소 선택

### 완료! 🎉

---

## 💡 추가 팁

### PostgreSQL 연결 문자열 예시
```
postgresql://user:password@host:5432/database
```

### Spring Boot application.properties
```properties
spring.datasource.url=jdbc:postgresql://[호스트]:5432/[데이터베이스]
spring.datasource.username=[사용자]
spring.datasource.password=[비밀번호]
spring.jpa.hibernate.ddl-auto=update
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.PostgreSQLDialect
```

### 비용 관리
- **Railway**: $5/월 크레딧 모니터링
- **Render**: 무료 티어 한도 확인
- **Supabase**: 500MB 데이터베이스 한도

---

## ✅ 추천

**Railway를 가장 추천합니다!**
- 설정이 가장 간단
- $5/월 크레딧으로 충분
- PostgreSQL 무료 포함
- 자동 배포 및 SSL

**완전 무료가 필요하면 Render!**
- 완전 무료
- 슬리프 모드만 감수하면 됨
