#!/usr/bin/env bash
# Writes the upload keystore and key.properties from CI secrets.
# key.properties needs: storePassword, keyPassword, keyAlias (storeFile is set here).
set -euo pipefail

: "${KEYSTORE_BASE64:?Set the ANDROID_KEYSTORE_BASE64 secret}"
: "${KEY_PROPERTIES:?Set the ANDROID_KEY_PROPERTIES secret}"

echo "$KEYSTORE_BASE64" | base64 --decode > android/app/upload-keystore.jks
{ echo "$KEY_PROPERTIES"; echo "storeFile=upload-keystore.jks"; } > android/key.properties
echo "Signing files written."
