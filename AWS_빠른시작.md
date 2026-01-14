# AWS 빠른 시작 가이드

## ⚡ 10분 안에 서버 구축하기

### 1단계: AWS 계정 생성
1. https://aws.amazon.com 접속
2. "AWS 계정 생성" 클릭
3. 신용카드 정보 입력 (무료 티어 사용 시 필요)

### 2단계: EC2 서버 생성
1. EC2 대시보드 → "인스턴스 시작"
2. Amazon Linux 2023 선택
3. t2.micro 선택 (무료 티어)
4. 키 페어 생성 및 다운로드
5. 보안 그룹: HTTP(80), HTTPS(443), 커스텀 TCP(8080) 허용
6. "인스턴스 시작" 클릭

### 3단계: RDS 데이터베이스 생성
1. RDS 대시보드 → "데이터베이스 생성"
2. MySQL 또는 PostgreSQL 선택
3. 무료 사용 대상 선택
4. db.t2.micro 선택
5. 마스터 사용자 이름/비밀번호 설정
6. 퍼블릭 액세스: 예
7. "데이터베이스 생성" 클릭

### 4단계: 서버 접속 및 설정
```bash
# SSH 접속
ssh -i my-server-key.pem ec2-user@[퍼블릭IP]

# 필수 패키지 설치
sudo yum update -y
sudo yum install java-17-amazon-corretto nginx git -y
```

### 5단계: 애플리케이션 배포
```bash
# 프로젝트 클론
git clone [GitHub저장소URL]
cd [프로젝트폴더]

# Spring Boot 빌드 및 실행
cd backend
./mvnw clean package
nohup java -jar target/app.jar > app.log 2>&1 &

# React 빌드 및 배포
cd ../frontend
npm install
npm run build
sudo cp -r build/* /var/www/html/
```

---

## ✅ 완료!

이제 http://[EC2퍼블릭IP] 로 접속하면 앱이 실행됩니다!

**자세한 내용은 `서버_DB_설정가이드.md` 참고**
