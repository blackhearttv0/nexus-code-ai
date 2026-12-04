# NEXUS CODE AI — Termux Android starter

This project has a mobile-first React/Capacitor interface, a generated SVG app mark, and a Settings screen for entering a user-owned Gemini API key. The key is not hardcoded into source or a backend. The current sample stores it using Capacitor Preferences, which is device-local but **not encrypted secure storage**. Do not use a valuable unrestricted key; apply provider restrictions/quotas. Before production, replace Preferences with a reviewed Android Keystore-backed secure-storage plugin/native bridge.

## Termux setup

Install Termux from a trusted distribution and run:

```bash
termux-setup-storage
pkg update
pkg install nodejs-lts openjdk-17 git
```

Extract this project into Termux's private home, not `/sdcard` or shared Downloads (npm native packages and symlinks can fail there). Then:

```bash
cd ~/nexus-code-ai-termux
chmod +x scripts/termux-build.sh
bash scripts/termux-build.sh
```

This installs dependencies, builds the web UI and syncs the Android project. Android Studio is generally not available as a native Termux GUI; building APK from Termux requires a separately installed Android SDK/command-line tools and compatible Gradle/JDK setup. The script does not silently pretend to produce an APK. If you have the Android SDK configured, build with `cd android && ./gradlew assembleDebug`.

## Gemini

In the app open Settings → Gemini API Key and paste a key you obtained from Google AI Studio. It is used directly from the app to call Gemini. No backend key is needed. A client-side key can be extracted by a sufficiently capable user/device attacker, even if entered after installation. Configure restrictions and quotas. Google API access, network and quota still apply.

## Honest feature status

This is an initial mobile app scaffold, not a complete autonomous coding agent. Chat sends a real Gemini request after a key is configured. The screen does not yet edit project files, run arbitrary terminal commands, install packages, stream responses, or provide production MCP/Skills/Git/checkpoint execution. Termux itself supplies the real Node/npm environment; Capacitor WebView does not contain a full Linux shell. Never run arbitrary model-generated commands without explicit approval and project sandboxing.
