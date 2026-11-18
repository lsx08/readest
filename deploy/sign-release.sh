#!/bin/bash
# Sign the unsigned release APK with a local keystore so it can be sideloaded.
# Usage (inside the builder container): bash /workspace/deploy/sign-release.sh
set -e
BT=/opt/android-sdk/build-tools/35.0.0
KS=/workspace/deploy/readest-local.jks
UNSIGNED=/workspace/apps/readest-app/src-tauri/gen/android/app/build/outputs/apk/universal/release/app-universal-release-unsigned.apk
ALIGNED=/workspace/deploy/output/app-universal-release-aligned.apk
SIGNED=/workspace/deploy/output/app-universal-release-signed.apk

if [ ! -f "$KS" ]; then
  keytool -genkeypair -v -keystore "$KS" -alias readest-local \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass readest123 -keypass readest123 \
    -dname "CN=Readest Local Signer"
fi

"$BT/zipalign" -f 4 "$UNSIGNED" "$ALIGNED"
"$BT/apksigner" sign --ks "$KS" --ks-key-alias readest-local \
  --ks-pass pass:readest123 --key-pass pass:readest123 \
  --out "$SIGNED" "$ALIGNED"
rm -f "$ALIGNED"
"$BT/apksigner" verify --verbose "$SIGNED" | head -4
ls -la "$SIGNED"
