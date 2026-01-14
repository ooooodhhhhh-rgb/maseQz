# Spring + React 프로젝트 서버 & DB 설정 가이드

Spring Framework + React 반응형 모바일 웹 프로젝트를 위한 서버 및 데이터베이스 설정 가이드입니다.

## 🎯 목표
- ✅ AWS 무료 티어 활용
- ✅ Spring Boot 서버 배포
- ✅ React 앱 배포
- ✅ 데이터베이스 설정
- ✅ 도메인 연결 (선택사항)

---

## 📋 준비사항

### 필수
1. **AWS 계정** (무료 가입)
2. **신용카드** (무료 티어 사용 시 필요, 실제 과금은 안 됨)
3. **도메인** (선택사항, 무료 도메인도 가능)

---

## ☁️ AWS 무료 티어 활용하기

### AWS 무료 티어 혜택 (12개월)
- **EC2**: t2.micro 인스턴스 750시간/월
- **RDS**: db.t2.micro 750시간/월 (MySQL, PostgreSQL)
- **S3**: 5GB 스토리지
- **CloudFront**: 50GB 데이터 전송
- **Route 53**: 호스팅 존 1개

---

## 🚀 1단계: EC2 서버 설정

### 1-1. EC2 인스턴스 생성

1. **AWS 콘솔 로그인**
   - https://aws.amazon.com 접속
   - 계정 생성 (무료)

2. **EC2 대시보드 이동**
   - 서비스 → EC2 선택

3. **인스턴스 시작**
   - "인스턴스 시작" 버튼 클릭

4. **AMI 선택**
   - **Amazon Linux 2023** 선택 (무료)
   - 또는 **Ubuntu Server 22.04 LTS** 선택

5. **인스턴스 유형**
   - **t2.micro** 선택 (무료 티어)
   - 체크박스: "무료 사용 대상" 확인

6. **키 페어 생성**
   - 새 키 페어 생성
   - 이름: `my-server-key`
   - 키 페어 다운로드 (`.pem` 파일)

7. **네트워크 설정**
   - 보안 그룹: 새 보안 그룹 생성
   - SSH (22): 내 IP만 허용
   - HTTP (80): 모든 위치
   - HTTPS (443): 모든 위치
   - 커스텀 TCP (8080): 모든 위치 (Spring Boot용)

8. **인스턴스 시작**
   - "인스턴스 시작" 클릭

### 1-2. EC2 서버 접속

#### Windows (PowerShell)
```powershell
# 키 파일 권한 설정
icacls "C:\path\to\my-server-key.pem" /inheritance:r
icacls "C:\path\to\my-server-key.pem" /grant:r "%username%:R"

# SSH 접속
ssh -i "C:\path\to\my-server-key.pem" ec2-user@[퍼블릭IP]
```

#### Mac/Linux
```bash
# 키 파일 권한 설정
chmod 400 my-server-key.pem

# SSH 접속
ssh -i my-server-key.pem ec2-user@[퍼블릭IP]
```

### 1-3. 서버 초기 설정

```bash
# 시스템 업데이트
sudo yum update -y  # Amazon Linux
# 또는
sudo apt update && sudo apt upgrade -y  # Ubuntu

# Java 17 설치 (Spring Boot용)
sudo yum install java-17-amazon-corretto -y  # Amazon Linux
# 또는
sudo apt install openjdk-17-jdk -y  # Ubuntu

# Node.js 설치 (React 빌드용)
curl -fsSL https://rpm.nodesource.com/setup_18.x | sudo bash -
sudo yum install -y nodejs  # Amazon Linux
# 또는
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs  # Ubuntu

# Nginx 설치 (웹 서버)
sudo yum install nginx -y  # Amazon Linux
# 또는
sudo apt install nginx -y  # Ubuntu

# Git 설치
sudo yum install git -y  # Amazon Linux
# 또는
sudo apt install git -y  # Ubuntu
```

---

## 🗄️ 2단계: 데이터베이스 설정 (RDS)

### 2-1. RDS 인스턴스 생성

1. **RDS 대시보드 이동**
   - 서비스 → RDS 선택

2. **데이터베이스 생성**
   - "데이터베이스 생성" 버튼 클릭

3. **데이터베이스 설정**
   - **엔진 옵션**: MySQL 또는 PostgreSQL 선택
   - **템플릿**: 무료 사용 대상 선택
   - **DB 인스턴스 식별자**: `my-quiz-db`
   - **마스터 사용자 이름**: `admin`
   - **마스터 암호**: 강력한 비밀번호 설정

4. **인스턴스 구성**
   - **DB 인스턴스 클래스**: db.t2.micro (무료 티어)
   - **스토리지**: 20GB (무료)

5. **연결 설정**
   - **퍼블릭 액세스**: 예 (EC2에서 접근 가능하도록)
   - **VPC 보안 그룹**: 새로 생성
   - **데이터베이스 포트**: 3306 (MySQL) 또는 5432 (PostgreSQL)

6. **데이터베이스 생성**
   - "데이터베이스 생성" 클릭
   - 생성 완료까지 5-10분 소요

### 2-2. RDS 보안 그룹 설정

1. **EC2 대시보드 → 보안 그룹**
2. **RDS 보안 그룹 선택**
3. **인바운드 규칙 편집**
   - 유형: MySQL/Aurora (3306) 또는 PostgreSQL (5432)
   - 소스: EC2 보안 그룹 ID 선택
   - 저장

### 2-3. 데이터베이스 연결 정보 확인

RDS 대시보드에서:
- **엔드포인트**: `my-quiz-db.xxxxx.ap-northeast-2.rds.amazonaws.com`
- **포트**: 3306 (MySQL) 또는 5432 (PostgreSQL)
- **사용자 이름**: `admin`
- **비밀번호**: 생성 시 설정한 비밀번호

---

## 🔧 3단계: Spring Boot 설정

### 3-1. application.properties 설정

```properties
# 서버 설정
server.port=8080
server.address=0.0.0.0

# 데이터베이스 설정 (MySQL 예시)
spring.datasource.url=jdbc:mysql://[RDS엔드포인트]:3306/quiz_db?useSSL=false&serverTimezone=Asia/Seoul
spring.datasource.username=admin
spring.datasource.password=[비밀번호]
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# JPA 설정
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect

# CORS 설정
spring.web.cors.allowed-origins=http://[EC2퍼블릭IP],http://localhost:3000
spring.web.cors.allowed-methods=GET,POST,PUT,DELETE,OPTIONS
spring.web.cors.allowed-headers=*
spring.web.cors.allow-credentials=true
```

### 3-2. Spring Boot 배포 스크립트

EC2 서버에서 실행할 배포 스크립트:

```bash
#!/bin/bash
# deploy.sh

# 프로젝트 클론 또는 업데이트
cd /home/ec2-user
git clone [GitHub저장소URL] || cd [프로젝트폴더] && git pull

# Spring Boot 빌드
cd [프로젝트폴더]/backend
./mvnw clean package -DskipTests

# 기존 프로세스 종료
pkill -f "java -jar quiz-app.jar" || true

# 새 버전 실행
nohup java -jar target/quiz-app-0.0.1-SNAPSHOT.jar > app.log 2>&1 &
```

---

## ⚛️ 4단계: React 앱 설정

### 4-1. React 빌드 설정

```javascript
// package.json
{
  "scripts": {
    "build": "react-scripts build",
    "build:prod": "REACT_APP_API_URL=http://[EC2퍼블릭IP]:8080 npm run build"
  }
}
```

### 4-2. 환경 변수 설정

```bash
# .env.production
REACT_APP_API_URL=http://[EC2퍼블릭IP]:8080/api
REACT_APP_ENV=production
```

### 4-3. React 빌드 및 배포

```bash
# 로컬에서 빌드
npm run build:prod

# EC2 서버로 업로드
scp -i my-server-key.pem -r build/* ec2-user@[EC2퍼블릭IP]:/var/www/html/
```

---

## 🌐 5단계: Nginx 설정

### 5-1. Nginx 설정 파일

```nginx
# /etc/nginx/conf.d/quiz-app.conf

# React 앱 서빙
server {
    listen 80;
    server_name [도메인또는EC2IP];

    root /var/www/html;
    index index.html;

    # React 라우팅 지원
    location / {
        try_files $uri $uri/ /index.html;
    }

    # API 프록시
    location /api {
        proxy_pass http://localhost:8080;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }

    # 정적 파일 캐싱
    location ~* \.(jpg|jpeg|png|gif|ico|css|js)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }
}
```

### 5-2. Nginx 재시작

```bash
sudo nginx -t  # 설정 테스트
sudo systemctl restart nginx
sudo systemctl enable nginx  # 부팅 시 자동 시작
```

---

## 🔒 6단계: 보안 설정

### 6-1. 방화벽 설정

```bash
# Amazon Linux
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --permanent --add-service=https
sudo firewall-cmd --reload

# Ubuntu
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw allow 22/tcp
sudo ufw enable
```

### 6-2. SSL 인증서 설정 (Let's Encrypt 무료)

```bash
# Certbot 설치
sudo yum install certbot python3-certbot-nginx -y  # Amazon Linux
# 또는
sudo apt install certbot python3-certbot-nginx -y  # Ubuntu

# SSL 인증서 발급
sudo certbot --nginx -d [도메인]

# 자동 갱신 설정
sudo certbot renew --dry-run
```

---

## 📊 7단계: 모니터링 설정

### 7-1. CloudWatch 설정 (무료)

- EC2 메트릭 자동 수집
- RDS 메트릭 자동 수집
- 알람 설정 (선택사항)

### 7-2. 로그 확인

```bash
# Spring Boot 로그
tail -f /home/ec2-user/app.log

# Nginx 로그
sudo tail -f /var/log/nginx/access.log
sudo tail -f /var/log/nginx/error.log
```

---

## 💰 비용 관리

### 무료 티어 한도 내 사용 팁

1. **EC2**: t2.micro만 사용 (750시간/월 = 24시간 × 31일)
2. **RDS**: db.t2.micro만 사용 (750시간/월)
3. **데이터 전송**: 1GB/월 무료
4. **알람 설정**: 비용 초과 시 알림 받기

### 비용 알람 설정

1. **CloudWatch → 청구 → 알람**
2. **$5 알람 생성** (무료 티어 초과 시 알림)

---

## 🚀 배포 체크리스트

### 배포 전 확인사항

- [ ] EC2 인스턴스 실행 중
- [ ] RDS 인스턴스 실행 중
- [ ] 보안 그룹 규칙 설정 완료
- [ ] Spring Boot 빌드 성공
- [ ] React 빌드 성공
- [ ] Nginx 설정 완료
- [ ] 데이터베이스 연결 테스트 성공
- [ ] API 엔드포인트 테스트 성공
- [ ] 프론트엔드 접속 테스트 성공

---

## 🐛 문제 해결

### EC2 접속 안 될 때
- 보안 그룹에서 SSH(22) 포트 확인
- 키 파일 권한 확인
- 퍼블릭 IP 확인

### RDS 연결 안 될 때
- RDS 보안 그룹에 EC2 보안 그룹 추가
- 퍼블릭 액세스 활성화 확인
- 엔드포인트 주소 확인

### Spring Boot 실행 안 될 때
- Java 버전 확인: `java -version`
- 포트 8080 사용 중 확인: `netstat -tulpn | grep 8080`
- 로그 확인: `tail -f app.log`

### React 빌드 실패 시
- Node.js 버전 확인: `node -v`
- 의존성 재설치: `rm -rf node_modules && npm install`

---

## 📚 추가 리소스

### 무료 대안

1. **Heroku** (무료 티어 종료됨)
2. **Railway** (무료 크레딧 제공)
3. **Render** (무료 티어 제공)
4. **Vercel** (프론트엔드 무료)
5. **Supabase** (PostgreSQL 무료)

### 학습 자료

- AWS 공식 문서: https://docs.aws.amazon.com
- Spring Boot 가이드: https://spring.io/guides
- React 문서: https://react.dev

---

## ✅ 완료!

이제 Spring + React 프로젝트를 AWS에서 실행할 수 있습니다!

**예상 월 비용: $0 (무료 티어 내에서 사용 시)**
