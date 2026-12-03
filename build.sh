#!/usr/bin/env bash
set -e
npm install
[ -d android ] || npx cap add android
npx @capacitor/assets generate --android || echo "تخطي الأيقونة"
python3 - <<'PY'
p='android/app/src/main/AndroidManifest.xml'
s=open(p,encoding='utf-8').read()
if 'RECORD_AUDIO' not in s:
    add='''    <uses-permission android:name="android.permission.RECORD_AUDIO" />
    <queries><intent><action android:name="android.speech.RecognitionService" /></intent></queries>
'''
    s=s.replace('</manifest>',add+'</manifest>')
    open(p,'w',encoding='utf-8').write(s)
PY
npx cap sync android
cd android && chmod +x gradlew && ./gradlew assembleDebug
echo "الملف: android/app/build/outputs/apk/debug/app-debug.apk"
