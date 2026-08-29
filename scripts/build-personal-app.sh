#!/bin/zsh
set -euo pipefail

ROOT="${0:A:h:h}"
PERSONAL_NAME="${PERSONAL_APP_NAME:-XMic}"
SOURCE_APP="$ROOT/dist/SayAll.app"
PERSONAL_APP="$ROOT/dist/$PERSONAL_NAME.app"
PERSONAL_ICON="$ROOT/Resources/XMicAppIcon.icns"

if [[ "$#" -ne 0 ]]; then
  print -u2 "usage: $0"
  exit 1
fi

if [[ -z "$PERSONAL_NAME" || ! "$PERSONAL_NAME" =~ '^[A-Za-z0-9._ -]+$' ]]; then
  print -u2 "PERSONAL_APP_NAME may only contain letters, numbers, spaces, dots, underscores, and hyphens"
  exit 1
fi

"$ROOT/scripts/build-app.sh"

test -d "$SOURCE_APP"
test -f "$PERSONAL_ICON"

case "$PERSONAL_APP" in
  "$ROOT/dist/"*.app) ;;
  *) print -u2 "refusing to replace unexpected app path: $PERSONAL_APP"; exit 1 ;;
esac

rm -rf -- "$PERSONAL_APP"
ditto --norsrc --noextattr --noqtn --noacl "$SOURCE_APP" "$PERSONAL_APP"

plutil -replace CFBundleDisplayName -string "$PERSONAL_NAME" \
  "$PERSONAL_APP/Contents/Info.plist"
plutil -replace CFBundleName -string "$PERSONAL_NAME" \
  "$PERSONAL_APP/Contents/Info.plist"
plutil -insert XMicPersonalBuild -bool true \
  "$PERSONAL_APP/Contents/Info.plist"
plutil -replace SUEnableAutomaticChecks -bool false \
  "$PERSONAL_APP/Contents/Info.plist"
plutil -replace SUAutomaticallyUpdate -bool false \
  "$PERSONAL_APP/Contents/Info.plist"
plutil -remove SUFeedURL "$PERSONAL_APP/Contents/Info.plist" 2>/dev/null || true
plutil -remove SUPublicEDKey "$PERSONAL_APP/Contents/Info.plist" 2>/dev/null || true

for localization_dir in "$PERSONAL_APP"/Contents/Resources/*.lproj(N); do
  info_strings="$localization_dir/InfoPlist.strings"
  localizable_strings="$localization_dir/Localizable.strings"
  sed -i '' -E \
    "s/\"CFBundleDisplayName\" = \"[^\"]*\";/\"CFBundleDisplayName\" = \"$PERSONAL_NAME\";/" \
    "$info_strings"
  sed -i '' -E \
    "s/\"CFBundleName\" = \"[^\"]*\";/\"CFBundleName\" = \"$PERSONAL_NAME\";/" \
    "$info_strings"
  sed -i '' -E \
    "s/\"app.name\" = \"[^\"]*\";/\"app.name\" = \"$PERSONAL_NAME\";/" \
    "$localizable_strings"
  sed -i '' \
    -e "s/无线麦SayAll\.app/$PERSONAL_NAME/g" \
    -e "s/SayAll/$PERSONAL_NAME/g" \
    -e "s/无线麦/$PERSONAL_NAME/g" \
    "$localizable_strings"
done

ditto --norsrc --noextattr --noqtn --noacl \
  "$PERSONAL_ICON" "$PERSONAL_APP/Contents/Resources/AppIcon.icns"

codesign --force --timestamp=none --sign - "$PERSONAL_APP"
codesign --verify --deep --strict "$PERSONAL_APP"

print "PERSONAL APP: $PERSONAL_APP"
print "DISPLAY NAME: $PERSONAL_NAME"
print "SIGNING: ad-hoc local testing only"
