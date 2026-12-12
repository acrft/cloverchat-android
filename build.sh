#!/usr/bin/env bash
# Rebuild and sign CloverChat from this tree.
#
#   ./build.sh [output.apk]
#
# Environment (all optional):
#   APKTOOL_JAR   path to apktool_2.9.3.jar      (default ./tools/apktool.jar)
#   BUILD_TOOLS   Android build-tools directory  (default $HOME/android-build-tools/android-14)
#   KEYSTORE      signing keystore               (default $HOME/CloverChat-signing.keystore)
#   KS_PASS       keystore password              (required, no default)
#   KEY_PASS      key password                   (required, no default)
#   KEY_ALIAS     key alias                      (required, no default)
#
# No password or key material is stored in this repository on purpose.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
APKTOOL_JAR="${APKTOOL_JAR:-$ROOT/tools/apktool.jar}"
BUILD_TOOLS="${BUILD_TOOLS:-$HOME/android-build-tools/android-14}"
KEYSTORE="${KEYSTORE:-$HOME/CloverChat-signing.keystore}"
KS_PASS="${KS_PASS:?set KS_PASS to your keystore password}"
KEY_PASS="${KEY_PASS:?set KEY_PASS to your key password}"
KEY_ALIAS="${KEY_ALIAS:?set KEY_ALIAS to your key alias}"
OUT="${1:-$ROOT/out/CloverChat.apk}"

[ -f "$APKTOOL_JAR" ] || { echo "apktool jar not found: $APKTOOL_JAR" >&2; exit 1; }
[ -x "$BUILD_TOOLS/zipalign" ] || { echo "zipalign not found in $BUILD_TOOLS" >&2; exit 1; }
[ -x "$BUILD_TOOLS/apksigner" ] || { echo "apksigner not found in $BUILD_TOOLS" >&2; exit 1; }
[ -f "$KEYSTORE" ] || { echo "keystore not found: $KEYSTORE" >&2; exit 1; }

mkdir -p "$(dirname "$OUT")"
java -jar "$APKTOOL_JAR" b -f -o "$ROOT/out/unsigned.apk" "$ROOT/app"
"$BUILD_TOOLS/zipalign" -f -p 4 "$ROOT/out/unsigned.apk" "$ROOT/out/aligned.apk"
"$BUILD_TOOLS/apksigner" sign --ks "$KEYSTORE" --ks-pass "pass:$KS_PASS" \
  --key-pass "pass:$KEY_PASS" --ks-key-alias "$KEY_ALIAS" \
  --out "$OUT" "$ROOT/out/aligned.apk"
"$BUILD_TOOLS/apksigner" verify --print-certs "$OUT"
echo "built: $OUT"
