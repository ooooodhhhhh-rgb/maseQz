@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ========================================
echo MASERATI Quiz - iPad 실행 가이드
echo ========================================
echo.

echo [1단계] PC의 IP 주소 확인 중...
echo.

REM IP 주소 추출
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /i /c:"IPv4"') do (
    set "IP=%%a"
    set "IP=!IP: =!"
    if not "!IP!"=="" (
        echo ✓ PC의 IP 주소: !IP!
        echo.
        goto :found
    )
)

echo ⚠ IP 주소를 자동으로 찾을 수 없습니다.
echo.
echo 수동으로 확인하는 방법:
echo 1. 명령 프롬프트에서 'ipconfig' 실행
echo 2. 'IPv4 주소' 항목 확인
echo.
set /p IP="IP 주소를 직접 입력하세요: "

:found
echo.
echo [2단계] 웹 서버 시작 중...
echo.
echo ========================================
echo 서버가 실행되었습니다!
echo ========================================
echo.
echo 📱 iPad에서 다음 주소로 접속하세요:
echo.
echo    http://%IP%:8000
echo.
echo ========================================
echo.
echo ⚠ 중요 사항:
echo 1. PC와 iPad가 같은 WiFi에 연결되어 있어야 합니다
echo 2. PC의 방화벽에서 포트 8000을 허용해야 할 수 있습니다
echo 3. 서버를 중지하려면 Ctrl+C를 누르세요
echo.
echo ========================================
echo.

cd /d "%~dp0"
python -m http.server 8000

pause
