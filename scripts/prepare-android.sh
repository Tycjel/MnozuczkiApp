#!/usr/bin/env bash
# Przygotowuje projekt Androida (Capacitor) z plików strony. Użycie: npm ci && bash scripts/prepare-android.sh
set -euo pipefail
cd "$(dirname "$0")/.."

VERSION_CODE="${VERSION_CODE:-1}"
VERSION_NAME="${VERSION_NAME:-1.0.$VERSION_CODE}"

# 1) Pliki aplikacji (bez service workera – w APK wszystko jest już w środku)
rm -rf www android
mkdir -p www
cp index.html manifest.json config.js www/
cp -r icons www/icons

# 2) Projekt Androida
npx cap add android
RES=android/app/src/main/res

# 3) Ikona: adaptacyjna (Android 8+) + zwykła (starsze)
cp icons/icon-maskable-512.png "$RES/drawable/ic_launcher_fg.png"
for f in ic_launcher ic_launcher_round; do
cat > "$RES/mipmap-anydpi-v26/$f.xml" <<XML
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background"/>
    <foreground android:drawable="@drawable/ic_launcher_fg"/>
</adaptive-icon>
XML
done
for d in mdpi hdpi xhdpi xxhdpi xxxhdpi; do
  cp icons/icon-192.png "$RES/mipmap-$d/ic_launcher.png"
  cp icons/icon-192.png "$RES/mipmap-$d/ic_launcher_round.png"
  rm -f "$RES/mipmap-$d/ic_launcher_foreground.png"
done
cat > "$RES/values/ic_launcher_background.xml" <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="ic_launcher_background">#6C4CFF</color>
</resources>
XML

# 4) Ekran startowy: fioletowe tło zamiast domyślnego logo Capacitora
sed -i 's#<item name="android:background">@drawable/splash</item>#<item name="android:background">@color/ic_launcher_background</item>\n        <item name="windowSplashScreenBackground">@color/ic_launcher_background</item>#' "$RES/values/styles.xml"

# 5) Tylko pionowo
sed -i 's#android:launchMode="singleTask"#android:launchMode="singleTask"\n            android:screenOrientation="portrait"#' android/app/src/main/AndroidManifest.xml

# 6) Wersja (rośnie z każdym buildem, dzięki czemu APK instaluje się jako aktualizacja)
sed -i "s/versionCode [0-9]*/versionCode $VERSION_CODE/; s/versionName \"[^\"]*\"/versionName \"$VERSION_NAME\"/" android/app/build.gradle

npx cap sync android
echo "OK: projekt Androida gotowy (versionCode=$VERSION_CODE)"
