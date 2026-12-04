#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
echo "[1/5] Installing Termux build prerequisites..."
pkg update -y
pkg install -y nodejs-lts openjdk-17 git
echo "[2/5] Installing npm dependencies..."
npm install
echo "[3/5] Building web assets..."
npm run build
echo "[4/5] Creating/syncing Capacitor Android project..."
if [ ! -d android ]; then npx cap add android; fi
npx cap sync android
echo "[5/5] Opening Android project (Android Studio must be installed/available)..."
npx cap open android
echo "Build assets synced. Use Android Studio to build APK; this script does not claim an APK was produced."
