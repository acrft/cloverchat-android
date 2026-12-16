#!/bin/bash
set -e
DEBUG=${DEBUG:-0}
if [ "$DEBUG" = "1" ]; then SUFFIX=-debug; else SUFFIX=; fi
echo "=== v267: شيت الكاميرا بقى الشيت نفسه — معاينة من الحرف للحرف، المفاتيح فوقها، والشريط في الآخر، والسحب بيفتح منتقي النظام ==="

# ---------- 1. الإصدار ----------
python3 - <<'PY'
import re
p='/tmp/apk/src/apktool.yml'; s=open(p,encoding='utf-8').read()
s=re.sub(r'versionCode: \d+','versionCode: 267',s)
s=re.sub(r'versionName: [\d.]+','versionName: 5.47',s)
open(p,'w',encoding='utf-8').write(s)
q='/tmp/apk/src/res/values/strings.xml'; t=open(q,encoding='utf-8').read()
t=re.sub(r'<string name="app_version">[^<]*</string>','<string name="app_version">5.47</string>',t)
open(q,'w',encoding='utf-8').write(t)
print('version -> 267 / 5.47')
PY

# ---------- 2. المانيفست: صلاحية الكاميرا + خدمة المعرض المدمج ----------
python3 - <<'PY'
p='/tmp/apk/src/AndroidManifest.xml'; s=open(p,encoding='utf-8').read()
if 'android.permission.CAMERA' not in s:
    s=s.replace('<uses-permission android:name="android.permission.INTERNET"/>',
                '<uses-permission android:name="android.permission.INTERNET"/>\n    <uses-permission android:name="android.permission.CAMERA"/>\n    <uses-feature android:name="android.hardware.camera" android:required="false"/>',1)
if 'EmbeddedService.BIND' not in s:
    s=s.replace('    <queries>\n','    <queries>\n        <intent>\n            <action android:name="com.android.photopicker.core.embedded.EmbeddedService.BIND"/>\n        </intent>\n',1)
assert 'android.permission.CAMERA' in s and 'EmbeddedService.BIND' in s
assert 'android.permission.READ_MEDIA_IMAGES' in s, 'PERM GUARD FAILED: READ_MEDIA_IMAGES missing'
assert 'android.permission.READ_EXTERNAL_STORAGE' in s, 'PERM GUARD FAILED: READ_EXTERNAL_STORAGE missing'
assert 'android.permission.CAMERA' in s, 'PERM GUARD FAILED: CAMERA missing'
assert 'CameraXConfig.Provider' in s, 'PERM GUARD FAILED: CameraX provider meta-data missing'
if 'MetadataHolderService' not in s:
    s=s.replace('</application>', '        <service android:name="androidx.camera.core.impl.MetadataHolderService" android:enabled="false" android:exported="false"/>\n    </application>',1)
assert 'MetadataHolderService' in s, 'CAMERA GUARD FAILED: MetadataHolderService missing from the manifest'
open(p,'w',encoding='utf-8').write(s)
print('manifest: CAMERA + media permissions + CameraX provider meta-data')
PY

# ---------- 3. نقط الدخول: نفس الشيت من المحادثة ومن صورة البروفايل ----------
python3 - <<'PY'
import io
def patch(path, method, call):
    s=open(path,encoding='utf-8').read()
    head='.method private final %s()V' % method
    i=s.index(head); j=s.index('.end method', i)+len('.end method')
    body=('%s\n    .locals 2\n\n    move-object v0, p0\n\n'
          '    check-cast v0, Landroid/app/Activity;\n\n'
          '    invoke-static {v0}, %s\n\n    return-void\n.end method' % (head, call))
    s=s[:i]+body+s[j:]
    assert s.count('AttachSheet;->open')==1, 'ENTRY GUARD FAILED: %s' % method
    open(path,'w',encoding='utf-8').write(s)
    print('patched', path, method)
patch('/tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali','pickImage',
      'Lcom/alamchat/app/AttachSheet;->openChat(Landroid/app/Activity;)Lcom/alamchat/app/AttachSheet;')
patch('/tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali','pickPhoto',
      'Lcom/alamchat/app/AttachSheet;->openAvatar(Landroid/app/Activity;)Lcom/alamchat/app/AttachSheet;')
# مافيش مسار صور تاني غير الشيت في الشاشتين
for f in ['ChatActivity','ProfileActivity']:
    t=open('/tmp/apk/src/smali/com/alamchat/app/%s.smali'%f,encoding='utf-8').read()
    assert 'GET_CONTENT' not in t, 'ENTRY GUARD FAILED: %s still opens a file picker itself' % f
print('entry guards OK: both screens go through the sheet, no GET_CONTENT left')
PY


# ---------- 3b. مكتبة المعرض المدمج (نفس اللي جوجل ماسدجز بتستخدمها) ----------
# AAR مالوش أي resources، فبندخّل كلاساته في الديكس زي ما هي.
if [ ! -f /tmp/jout/pp.jar ]; then
  mkdir -p /tmp/pp && cd /tmp/pp
  curl -sL -o photopicker-embedded.aar "https://dl.google.com/dl/android/maven2/androidx/photopicker/photopicker-embedded/1.0.0-beta01/photopicker-embedded-1.0.0-beta01.aar"
  rm -rf /tmp/pp/j && mkdir -p /tmp/pp/j && cd /tmp/pp/j && unzip -o -q ../photopicker-embedded.aar classes.jar && unzip -o -q classes.jar
  python3 - <<'PYJ'
import zipfile,os
src='/tmp/pp/j'
with zipfile.ZipFile('/tmp/jout/pp.jar','w',zipfile.ZIP_DEFLATED) as z:
    for root,dirs,files in os.walk(src):
        for f in files:
            if f.endswith('.class'):
                p=os.path.join(root,f); z.write(p, os.path.relpath(p,src))
PYJ
  cd /tmp
fi
[ -f /tmp/jout/pp.jar ] || { echo 'PICKER GUARD FAILED: the embedded picker classes are missing' >&2; exit 1; }

# ---------- 3c. CameraX (المكتبة الرسمية لكاميرا جوجل) ----------
if [ ! -f /tmp/jout/cx.jar ]; then
  mkdir -p /tmp/cx && cd /tmp/cx
  for a in camera-core camera-camera2 camera-lifecycle camera-view camera-video; do
    curl -sL -o $a.aar "https://dl.google.com/dl/android/maven2/androidx/camera/$a/1.3.4/$a-1.3.4.aar"
    rm -rf x-$a && mkdir -p x-$a && (cd x-$a && unzip -o -q ../$a.aar classes.jar && unzip -o -q classes.jar -d cls)
  done
  for spec in exifinterface:1.3.7 tracing:1.2.0 tracing-ktx:1.2.0; do
    n=${spec%%:*}; v=${spec##*:}
    curl -sL -o $n.aar "https://dl.google.com/dl/android/maven2/androidx/${n%%-*}/$n/$v/$n-$v.aar"
    rm -rf x-$n && mkdir -p x-$n && (cd x-$n && unzip -o -q ../$n.aar classes.jar && unzip -o -q classes.jar -d cls)
  done
  python3 - <<'PYC'
import zipfile,os
out='/tmp/jout/cx.jar'
with zipfile.ZipFile(out,'w',zipfile.ZIP_DEFLATED) as z:
    for d in ['x-camera-core/cls','x-camera-camera2/cls','x-camera-lifecycle/cls','x-camera-view/cls','x-camera-video/cls','x-exifinterface/cls','x-tracing/cls','x-tracing-ktx/cls']:
        for root,dirs,files in os.walk('/tmp/cx/'+d):
            for f in files:
                if f.endswith('.class'):
                    p=os.path.join(root,f); z.write(p, os.path.relpath(p,'/tmp/cx/'+d))
PYC
  cd /tmp
fi
[ -f /tmp/jout/cx.jar ] || { echo 'CAMERA GUARD FAILED: CameraX classes are missing' >&2; exit 1; }

python3 /tmp/patch_livedata.py
python3 /tmp/patch_viewcompat.py
python3 /tmp/patch_livedata.py

# ---------- 4. الكومبايل ----------
if [ "$DEBUG" = "1" ]; then
  export EXTRA_SRC=/tmp/jsrc/debug/com/alamchat/app/DebugSheetActivity.java
  python3 - <<'PYD'
p='/tmp/apk/src/AndroidManifest.xml'; s=open(p,encoding='utf-8').read()
if 'DebugSheetActivity' not in s:
    s=s.replace('    <application ', '    <application ',1)
    i=s.index('<application '); j=s.index('>', i)+1
    s=s[:j]+'\n        <activity android:name="com.alamchat.app.DebugSheetActivity" android:exported="true"/>'+s[j:]
    open(p,'w',encoding='utf-8').write(s)
print('debug activity in the manifest')
PYD
fi
bash /tmp/jsrc/build_classes2.sh 2>&1 | tail -3

# ---------- 5. الحمايات على الديكس ----------
strings /tmp/jout/classes2.dex | grep -q 'AttachSheet' || { echo 'DEX GUARD FAILED: AttachSheet missing' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'EmbeddedPhotoPickerView' || { echo 'DEX GUARD FAILED: the embedded picker is not in the dex' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'photopicker.core.embedded.EmbeddedService.BIND' || { echo 'DEX GUARD FAILED: no service probe' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'READ_MEDIA_IMAGES' || { echo 'DEX GUARD FAILED: the sheet does not ask for the media permission' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'androidx/camera/view/PreviewView' || { echo 'DEX GUARD FAILED: CameraX PreviewView missing' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'ACTION_IMAGE_CAPTURE\|android.media.action.IMAGE_CAPTURE' && { echo 'DEX GUARD FAILED: a system camera intent is referenced' >&2; exit 1; }
grep -q 'android.hardware.camera2' /tmp/jsrc/AttachSheet.java && { echo 'DEX GUARD FAILED: hand-rolled camera2 is back' >&2; exit 1; }
python3 - <<'PY'
d=open('/tmp/jout/classes2.dex','rb').read()
assert d.count(b'\xef\xbf\xbd')==0, 'ENCODING GUARD FAILED: replacement characters in the dex'
print('DEX GUARD OK: sheet + embedded picker in the dex, no media permission, Arabic intact')
PY

# ---------- 6. البناء والتوقيع ----------
cd /tmp/apk
java -jar apktool.jar b -f -o out267.apk src 2>&1 | tail -2
rm -f work267.apk && cp out267.apk work267.apk
cd /tmp/jout && zip -X -q /tmp/apk/work267.apk classes2.dex
bt=/tmp/apk/bt/android-14
$bt/zipalign -f -p 4 /tmp/apk/work267.apk /tmp/apk/aligned267.apk
$bt/apksigner sign --ks /downloads/CloverChat-signing-25d3b6bc.keystore --ks-pass pass:android \
  --key-pass pass:android --ks-key-alias androiddebugkey --out /tmp/apk/CloverChat-v267$SUFFIX.apk /tmp/apk/aligned267.apk
$bt/apksigner verify --print-certs /tmp/apk/CloverChat-v267$SUFFIX.apk | head -2
BADGE=$($bt/aapt2 dump badging /tmp/apk/CloverChat-v267$SUFFIX.apk 2>/dev/null | head -1)
echo "$BADGE"
echo "$BADGE" | grep -q "versionCode='267'" || { echo "VERSION GUARD FAILED -> $BADGE" >&2; exit 1; }
echo "$BADGE" | grep -q "versionName='5.47'" || { echo "VERSION GUARD FAILED -> $BADGE" >&2; exit 1; }
$bt/aapt2 dump badging /tmp/apk/CloverChat-v267$SUFFIX.apk 2>/dev/null | grep -q "android.permission.CAMERA" || { echo "MANIFEST GUARD FAILED: CAMERA missing from the apk" >&2; exit 1; }
$bt/aapt2 dump badging /tmp/apk/CloverChat-v267$SUFFIX.apk 2>/dev/null | grep -q "READ_MEDIA_IMAGES" || { echo "MANIFEST GUARD FAILED: READ_MEDIA_IMAGES not in the apk" >&2; exit 1; }
$bt/aapt2 dump badging /tmp/apk/CloverChat-v267$SUFFIX.apk 2>/dev/null | grep -q "android.permission.CAMERA" || { echo "MANIFEST GUARD FAILED: CAMERA missing from the apk" >&2; exit 1; }
rm -rf /tmp/v267chk && mkdir -p /tmp/v267chk && cd /tmp/v267chk && unzip -o -q /tmp/apk/CloverChat-v267$SUFFIX.apk classes2.dex
strings classes2.dex | grep -q 'AttachSheet' || { echo 'APK GUARD FAILED: sheet missing from the apk dex' >&2; exit 1; }
strings classes2.dex | grep -q 'EmbeddedPhotoPickerView' || { echo 'APK GUARD FAILED: embedded picker missing from the apk dex' >&2; exit 1; }
md5sum /tmp/apk/CloverChat-v267$SUFFIX.apk
ls -la /tmp/apk/CloverChat-v267$SUFFIX.apk

rm -rf /tmp/v267d && java -jar /tmp/apk/apktool.jar d -f -o /tmp/v267d /tmp/apk/CloverChat-v267$SUFFIX.apk >/dev/null 2>&1
grep -q '<init>(Ljava/lang/Object;)V' /tmp/v267d/smali/androidx/lifecycle/MutableLiveData.smali || { echo 'DEX GUARD FAILED: MutableLiveData still has no (Object) constructor' >&2; exit 1; }
cp /tmp/manifest_check.py /tmp/repo/qa/manifest_check.py
python3 /tmp/manifest_check.py /tmp/apk/CloverChat-v267$SUFFIX.apk || { echo 'MANIFEST GUARD FAILED: the built apk does not declare what CameraX needs' >&2; exit 1; }
python3 /tmp/dexcheck.py /tmp/v267d /tmp/jout/cx.jar /tmp/jout/pp.jar || exit 1
if [ "$DEBUG" != "1" ]; then
  grep -q 'DebugSheetActivity' /tmp/v267d/AndroidManifest.xml && { echo 'DEBUG GUARD FAILED: the debug activity is in the release manifest' >&2; exit 1; }
  grep -rq 'DebugSheetActivity' /tmp/v267d/smali*/com/alamchat/app/ 2>/dev/null && { echo 'DEBUG GUARD FAILED: the debug activity is in the release dex' >&2; exit 1; }
  echo 'DEBUG GUARD OK: no debug entry point in the release build'
else
  grep -q 'DebugSheetActivity' /tmp/v267d/AndroidManifest.xml || { echo 'DEBUG BUILD FAILED: the debug activity is not in the manifest' >&2; exit 1; }
  strings /tmp/v267d/smali*/com/alamchat/app/DebugSheetActivity.smali >/dev/null 2>&1 || ls /tmp/v267d/smali*/com/alamchat/app/DebugSheetActivity.smali >/dev/null || { echo 'DEBUG BUILD FAILED: the debug activity class is not in the dex' >&2; exit 1; }
  echo 'DEBUG BUILD: debug activity present in the manifest and the dex'
fi
echo "=== v267 DEX CHECK OK ==="
echo "=== v267 BUILD OK ==="
