#!/usr/bin/env bash
set -euo pipefail

echo "Installing Capacitor Android wrapper dependencies..."
npm install

if [ ! -d "android" ]; then
  npx cap add android
fi

node patch-manifest.cjs
npx cap sync android

echo "Building debug APK with Gradle..."
cd android
chmod +x gradlew
./gradlew assembleDebug
echo "APK ready at: android/app/build/outputs/apk/debug/app-debug.apk"
