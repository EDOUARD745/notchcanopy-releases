#!/bin/zsh
# Reprend un DMG déjà construit, corrige l'app, la signe en Developer ID et refait le DMG.
# Usage : signature/signer.sh <dmg source> <version> <build> [--notariser <profil notarytool>]
# Sans --notariser, rien n'est envoyé à Apple pour validation.
set -euo pipefail

SOURCE=${1:A}; VERSION=$2; BUILD=$3
MODE=${4:-}; PROFIL=${5:-}
[[ -z $MODE || ( $MODE == --notariser && -n $PROFIL ) ]] || { echo "Usage : signer.sh <dmg> <version> <build> [--notariser <profil>]"; exit 1 }
IDENTITE=${IDENTITE:-"Developer ID Application: Travailler Moins (U9Y8376RC7)"}
ICI=${0:A:h}; DIST=${ICI:h}/dist
DMG="$DIST/Boring-Notch-Canopy-$VERSION.dmg"
TMP=$(mktemp -d); MONT="$TMP/volume"
trap '[[ -d "$MONT/Boring Notch.app" ]] && hdiutil detach -quiet "$MONT" || true; rm -rf "$TMP"' EXIT
mkdir -p "$DIST" "$MONT"; rm -f "$DMG"

# Copie modifiable du DMG : elle garde le fond et le raccourci Applications
hdiutil convert -quiet "$SOURCE" -format UDRW -o "$TMP/rw.dmg"
hdiutil resize -size 80m "$TMP/rw.dmg"
hdiutil attach -quiet -nobrowse -noautoopen -mountpoint "$MONT" "$TMP/rw.dmg"
APP="$TMP/Boring Notch.app"
ditto "$MONT/Boring Notch.app" "$APP"
C="$APP/Contents"; AIDE="$C/XPCServices/BoringNotchXPCHelper.xpc"

# Version, et connexions non chiffrées limitées à ce Mac (YouTube Music sur localhost)
P=/usr/libexec/PlistBuddy
for f in "$C/Info.plist" "$AIDE/Contents/Info.plist"; do
  $P -c "Set :CFBundleShortVersionString $VERSION" -c "Set :CFBundleVersion $BUILD" "$f"
done
$P -c "Delete :NSAppTransportSecurity" \
   -c "Add :NSAppTransportSecurity:NSAllowsLocalNetworking bool true" \
   -c "Add :NSAppTransportSecurity:NSExceptionDomains:localhost:NSExceptionAllowsInsecureHTTPLoads bool true" "$C/Info.plist"

# Signature, de l'intérieur vers l'extérieur
xattr -cr "$APP"
signer() { codesign --force --timestamp --options runtime --sign "$IDENTITE" "$@" }
S="$C/Frameworks/Sparkle.framework/Versions/B"
signer "$S/XPCServices/Installer.xpc"
signer --preserve-metadata=entitlements "$S/XPCServices/Downloader.xpc"
signer "$S/Autoupdate"
signer "$S/Updater.app"
signer "$C/Frameworks/Sparkle.framework"
signer "$C/Frameworks/Lottie.framework"
signer "$C/Frameworks/MediaRemoteAdapter.framework"
signer "$C/Resources/MediaRemoteAdapterTestClient"
for b in "$C"/Resources/*.bundle; do signer "$b"; done
signer --entitlements "$ICI/aide.entitlements" "$AIDE"
signer --entitlements "$ICI/app.entitlements" "$APP"
codesign --verify --deep --strict "$APP"

notariser() { xcrun notarytool submit "$1" --keychain-profile "$PROFIL" --wait --timeout 20m | tee "$TMP/reponse"; grep -q 'status: Accepted' "$TMP/reponse" }
if [[ $MODE == --notariser ]]; then
  ditto -c -k --keepParent "$APP" "$TMP/app.zip"
  notariser "$TMP/app.zip"; xcrun stapler staple "$APP"
fi

rm -rf "$MONT/Boring Notch.app"
ditto "$APP" "$MONT/Boring Notch.app"
rm -rf "$MONT/.fseventsd" "$MONT/.Trashes"
hdiutil detach -quiet "$MONT"
hdiutil convert -quiet "$TMP/rw.dmg" -format UDZO -imagekey zlib-level=9 -o "$DMG"
codesign --force --timestamp --sign "$IDENTITE" "$DMG"
if [[ $MODE == --notariser ]]; then notariser "$DMG"; xcrun stapler staple "$DMG"; fi
echo "Prêt : $DMG"
shasum -a 256 "$DMG"
