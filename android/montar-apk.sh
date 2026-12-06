#!/bin/bash
# Quiz Bíblico - celular Android: monta o APK no WSL Ubuntu (ou Linux), numa cópia em
# ~/kc-quiz-celular-apk (o build fica fora da pasta do Windows). Só usa pastas deste
# repositório: android/ e ui/. Assinado com a chave debug padrão do Android SDK
# (~/.android/debug.keystore), a mesma de todas as versões, para instalar por cima.
# A versão (versionName/versionCode) fica em android/app/build.gradle.kts.
# Uso (PowerShell, na raiz do repositório):
#   wsl -e bash android/montar-apk.sh                  -> release-1.0/QuizBiblico.apk
#   wsl -e bash android/montar-apk.sh pasta nome.apk   -> pasta/nome.apk
set -euo pipefail
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"  # raiz do repositório
COPIA="$HOME/kc-quiz-celular-apk"
SAIDA="$RAIZ/${1:-release-1.0}"
NOME="${2:-QuizBiblico.apk}"
SDK="${ANDROID_SDK:-$HOME/android-sdk}"

mkdir -p "$COPIA" "$SAIDA"
rsync -a --delete --exclude 'build/' --exclude '.gradle/' --exclude 'local.properties' "$RAIZ/android/" "$COPIA/android/"
rsync -a --delete "$RAIZ/ui/" "$COPIA/ui/"
echo "sdk.dir=$SDK" > "$COPIA/android/local.properties"
cd "$COPIA/android"
sed -i 's/\r$//' gradlew
chmod +x gradlew
./gradlew --no-daemon -q assembleDebug

APK="$COPIA/android/app/build/outputs/apk/debug/app-debug.apk"
DEST="$SAIDA/$NOME"
cp "$APK" "$DEST"
BT="$SDK/build-tools/34.0.0"
echo "== apksigner verify"
"$BT/apksigner" verify --print-certs "$DEST" | head -4
"$BT/apksigner" verify "$DEST" && echo "ASSINATURA_OK"
echo "== aapt badging"
"$BT/aapt" dump badging "$DEST" | grep -E "^(package|application-label|application:|sdkVersion|targetSdkVersion|uses-permission)" || true
echo "== permissoes"
"$BT/aapt" dump permissions "$DEST"
echo "== assets do quiz"
unzip -l "$DEST" | grep 'assets/ui/' | awk '{print $4}'
echo "== sha256"
sha256sum "$DEST"
ls -l "$DEST"
