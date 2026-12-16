#!/bin/bash
set -e
echo "=== v259: شيت المرفقات — كاميرا حية + شبكة معرض النظام، ومن غير أي صلاحية للصور ==="

# ---------- 1. الإصدار ----------
python3 - <<'PY'
import re
p='/tmp/apk/src/apktool.yml'; s=open(p,encoding='utf-8').read()
s=re.sub(r'versionCode: \d+','versionCode: 259',s)
s=re.sub(r'versionName: [\d.]+','versionName: 5.39',s)
open(p,'w',encoding='utf-8').write(s)
q='/tmp/apk/src/res/values/strings.xml'; t=open(q,encoding='utf-8').read()
t=re.sub(r'<string name="app_version">[^<]*</string>','<string name="app_version">5.39</string>',t)
open(q,'w',encoding='utf-8').write(t)
print('version -> 259 / 5.39')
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
assert 'READ_MEDIA_IMAGES' not in s and 'READ_EXTERNAL_STORAGE' not in s, 'PERM GUARD FAILED: a media permission slipped into the manifest'
open(p,'w',encoding='utf-8').write(s)
print('manifest: CAMERA + embedded picker query, no media permission')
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

# ---------- 4. الكومبايل ----------
bash /tmp/jsrc/build_classes2.sh 2>&1 | tail -3

# ---------- 5. الحمايات على الديكس ----------
strings /tmp/jout/classes2.dex | grep -q 'AttachSheet' || { echo 'DEX GUARD FAILED: AttachSheet missing' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'EmbeddedPhotoPickerView' || { echo 'DEX GUARD FAILED: the embedded picker is not in the dex' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'photopicker.core.embedded.EmbeddedService.BIND' || { echo 'DEX GUARD FAILED: no service probe' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'READ_MEDIA_IMAGES' && { echo 'DEX GUARD FAILED: a media permission is referenced' >&2; exit 1; }
python3 - <<'PY'
d=open('/tmp/jout/classes2.dex','rb').read()
assert d.count(b'\xef\xbf\xbd')==0, 'ENCODING GUARD FAILED: replacement characters in the dex'
print('DEX GUARD OK: sheet + embedded picker in the dex, no media permission, Arabic intact')
PY

# ---------- 6. البناء والتوقيع ----------
cd /tmp/apk
java -jar apktool.jar b -f -o out259.apk src 2>&1 | tail -2
rm -f work259.apk && cp out259.apk work259.apk
cd /tmp/jout && zip -X -q /tmp/apk/work259.apk classes2.dex
bt=/tmp/apk/bt/android-14
$bt/zipalign -f -p 4 /tmp/apk/work259.apk /tmp/apk/aligned259.apk
$bt/apksigner sign --ks /downloads/CloverChat-signing-25d3b6bc.keystore --ks-pass pass:android \
  --key-pass pass:android --ks-key-alias androiddebugkey --out /tmp/apk/CloverChat-v259.apk /tmp/apk/aligned259.apk
$bt/apksigner verify --print-certs /tmp/apk/CloverChat-v259.apk | head -2
BADGE=$($bt/aapt2 dump badging /tmp/apk/CloverChat-v259.apk 2>/dev/null | head -1)
echo "$BADGE"
echo "$BADGE" | grep -q "versionCode='259'" || { echo "VERSION GUARD FAILED -> $BADGE" >&2; exit 1; }
echo "$BADGE" | grep -q "versionName='5.39'" || { echo "VERSION GUARD FAILED -> $BADGE" >&2; exit 1; }
$bt/aapt2 dump badging /tmp/apk/CloverChat-v259.apk 2>/dev/null | grep -q "android.permission.CAMERA" || { echo "MANIFEST GUARD FAILED: CAMERA missing from the apk" >&2; exit 1; }
$bt/aapt2 dump badging /tmp/apk/CloverChat-v259.apk 2>/dev/null | grep -qE "READ_MEDIA_IMAGES|READ_EXTERNAL_STORAGE" && { echo "MANIFEST GUARD FAILED: media permission in the apk" >&2; exit 1; }
rm -rf /tmp/v259chk && mkdir -p /tmp/v259chk && cd /tmp/v259chk && unzip -o -q /tmp/apk/CloverChat-v259.apk classes2.dex
strings classes2.dex | grep -q 'AttachSheet' || { echo 'APK GUARD FAILED: sheet missing from the apk dex' >&2; exit 1; }
strings classes2.dex | grep -q 'EmbeddedPhotoPickerView' || { echo 'APK GUARD FAILED: embedded picker missing from the apk dex' >&2; exit 1; }
md5sum /tmp/apk/CloverChat-v259.apk
ls -la /tmp/apk/CloverChat-v259.apk
echo "=== v259 BUILD OK ==="
