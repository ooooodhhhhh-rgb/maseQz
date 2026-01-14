#!/bin/bash

# MASERATI Quiz iOS 앱 설치 스크립트
# Mac에서 실행하세요

echo "🚀 MASERATI Quiz iOS 앱 설정을 시작합니다..."

# Node.js 확인
if ! command -v node &> /dev/null; then
    echo "❌ Node.js가 설치되어 있지 않습니다."
    echo "   https://nodejs.org 에서 다운로드하세요."
    exit 1
fi

echo "✅ Node.js 확인 완료: $(node --version)"

# npm 패키지 설치
echo "📦 npm 패키지를 설치합니다..."
npm install

# Capacitor 초기화 (처음만)
if [ ! -f "capacitor.config.json" ]; then
    echo "🔧 Capacitor를 초기화합니다..."
    npx cap init "MASERATI Quiz" "com.maserati.quiz" --web-dir="."
else
    echo "✅ Capacitor 설정 파일이 이미 있습니다."
fi

# iOS 플랫폼 추가
if [ ! -d "ios" ]; then
    echo "📱 iOS 플랫폼을 추가합니다..."
    npx cap add ios
else
    echo "✅ iOS 플랫폼이 이미 있습니다."
fi

# 프로젝트 동기화
echo "🔄 프로젝트를 동기화합니다..."
npx cap sync ios

echo ""
echo "✅ 설정 완료!"
echo ""
echo "다음 단계:"
echo "1. Xcode를 엽니다: npx cap open ios"
echo "2. 또는 수동으로: ios/App/App.xcworkspace 파일을 Xcode로 열기"
echo "3. Xcode에서 iPad 시뮬레이터를 선택하고 Run 버튼 클릭"
echo ""
echo "실제 iPad에 설치하려면:"
echo "1. iPad를 Mac에 USB로 연결"
echo "2. Xcode에서 iPad를 선택"
echo "3. Run 버튼 클릭"
echo ""
