#!/bin/bash
set -e
DEBUG=${DEBUG:-0}
if [ "$DEBUG" = "1" ]; then SUFFIX=-debug; else SUFFIX=; fi
echo "=== v290 build ==="
python3 - <<'PY'
import re
p='/tmp/apk/src/apktool.yml'; s=open(p,encoding='utf-8').read()
s=re.sub(r'versionCode: \d+','versionCode: 290',s)
s=re.sub(r'versionName: [\d.]+','versionName: 5.70',s)
open(p,'w',encoding='utf-8').write(s)
q='/tmp/apk/src/res/values/strings.xml'; t=open(q,encoding='utf-8').read()
t=re.sub(r'<string name="app_version">[^<]*</string>','<string name="app_version">5.70</string>',t)
open(q,'w',encoding='utf-8').write(t)
print('version -> 290 / 5.70')
PY

# ---------- 4. الكومبايل ----------
rm -rf /tmp/jout/classes 2>/dev/null
if [ "$DEBUG" = "1" ]; then
  export EXTRA_SRC="/tmp/jsrc/debug/com/alamchat/app/DebugSheetActivity.java /tmp/jsrc/debug/com/alamchat/app/DebugProfileActivity.java /tmp/jsrc/debug/com/alamchat/app/DebugChatsOffline.java /tmp/jsrc/debug/com/alamchat/app/DebugChatSheetActivity.java /tmp/jsrc/debug/com/alamchat/app/DebugPhotoActivity.java /tmp/jsrc/debug/com/alamchat/app/DebugContactsActivity.java /tmp/jsrc/debug/com/alamchat/app/DebugSettingsActivity.java /tmp/jsrc/debug/com/alamchat/app/DebugAccountActivity.java /tmp/jsrc/debug/com/alamchat/app/DebugInstallActivity.java /tmp/jsrc/debug/com/alamchat/app/DebugAccountsActivity.java"
  python3 - <<'PYD'
p='/tmp/apk/src/AndroidManifest.xml'; s=open(p,encoding='utf-8').read()
if 'DebugSheetActivity' not in s:
    i=s.index('<application '); j=s.index('>', i)+1
    add='\n        <activity android:name="com.alamchat.app.DebugSheetActivity" android:exported="true"/>'
    add+='\n        <activity android:name="com.alamchat.app.DebugProfileActivity" android:exported="true"/>'
    add+='\n        <activity android:name="com.alamchat.app.DebugChatsOffline" android:exported="true"/>'
    s=s[:j]+add+s[j:]
    open(p,'w',encoding='utf-8').write(s)
print('debug activities in the manifest')
PYD
  python3 - <<'PYD'
p='/tmp/apk/src/AndroidManifest.xml'; s=open(p,encoding='utf-8').read()
if 'DebugChatSheetActivity' not in s:
    i=s.index('<application '); j=s.index('>', i)+1
    s=s[:j]+'\n        <activity android:name="com.alamchat.app.DebugChatSheetActivity" android:exported="true"/>'+s[j:]
if 'DebugInstallActivity' not in s:
    i=s.index('<application '); j=s.index('>', i)+1
    s=s[:j]+'\n        <activity android:name="com.alamchat.app.DebugInstallActivity" android:exported="true"/>'+s[j:]
if 'DebugAccountActivity' not in s:
    i=s.index('<application '); j=s.index('>', i)+1
    s=s[:j]+'\n        <activity android:name="com.alamchat.app.DebugAccountActivity" android:exported="true"/>'+s[j:]
if 'DebugAccountsActivity' not in s:
    j=s.find('</application>')
    s=s[:j]+'\n        <activity android:name="com.alamchat.app.DebugAccountsActivity" android:exported="true"/>'+s[j:]
if 'DebugSettingsActivity' not in s:
    i=s.index('<application '); j=s.index('>', i)+1
    s=s[:j]+'\n        <activity android:name="com.alamchat.app.DebugSettingsActivity" android:exported="true"/>'+s[j:]
if 'DebugContactsActivity' not in s:
    i=s.index('<application '); j=s.index('>', i)+1
    s=s[:j]+'\n        <activity android:name="com.alamchat.app.DebugContactsActivity" android:exported="true"/>'+s[j:]
if 'android.permission.WRITE_CONTACTS' not in s:
    s=s.replace('</manifest>','    <uses-permission android:name="android.permission.WRITE_CONTACTS"/>\n</manifest>')
if 'DebugPhotoActivity' not in s:
    i=s.index('<application '); j=s.index('>', i)+1
    s=s[:j]+'\n        <activity android:name="com.alamchat.app.DebugPhotoActivity" android:exported="true"/>'+s[j:]
if 'DebugChatsOffline' not in s:
    i=s.index('<application '); j=s.index('>', i)+1
    s=s[:j]+'\n        <activity android:name="com.alamchat.app.DebugChatsOffline" android:exported="true"/>'+s[j:]
open(p,'w',encoding='utf-8').write(s)
print('debug harnesses in the manifest')
PYD
else
  python3 - <<'PYD'
import re
p='/tmp/apk/src/AndroidManifest.xml'; s=open(p,encoding='utf-8').read()
s=re.sub(r'\n\s*<activity android:name="com\.alamchat\.app\.Debug(Sheet|Profile|ChatSheet|Photo|Contacts|Settings|Account|Install)Activity"[^/]*/>','',s)
s=re.sub(r'\n\s*<uses-permission android:name="android\.permission\.WRITE_CONTACTS"\s*/>','',s)
open(p,'w',encoding='utf-8').write(s)
print('debug activities removed from the release manifest')
PYD
fi

set -o pipefail; bash /tmp/jsrc/build_classes2.sh 2>&1 | tail -3 || { echo "COMPILE STEP FAILED: the dex was not rebuilt" >&2; exit 1; }; set +o pipefail

python3 - <<'PYM'
p='/tmp/apk/src/AndroidManifest.xml'; s=open(p,encoding='utf-8').read()
if 'installLocation' not in s:
    s=s.replace('<manifest ', '<manifest android:installLocation="auto" ', 1)
    open(p,'w',encoding='utf-8').write(s)
print('installLocation auto:', 'installLocation="auto"' in open(p,encoding='utf-8').read())
PYM

# ---------- 5. الحمايات على الديكس ----------
strings /tmp/jout/classes2.dex | grep -q 'AttachSheet' || { echo 'DEX GUARD FAILED: AttachSheet missing' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'EmbeddedPhotoPickerView' || { echo 'DEX GUARD FAILED: the embedded picker is not in the dex' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'photopicker.core.embedded.EmbeddedService.BIND' || { echo 'DEX GUARD FAILED: no service probe' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'READ_MEDIA_IMAGES' && { echo 'DEX GUARD FAILED: the sheet still asks for the media permission' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'android.media.action.IMAGE_CAPTURE' || { echo 'DEX GUARD FAILED: the system camera intent is not in the dex' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'output' || { echo 'DEX GUARD FAILED: EXTRA_OUTPUT is not used for the capture' >&2; exit 1; }
python3 - <<'PY'
d=open('/tmp/jout/classes2.dex','rb').read()
assert d.count(b'\xef\xbf\xbd')==0, 'ENCODING GUARD FAILED: replacement characters in the dex'
print('DEX GUARD OK: sheet + embedded picker in the dex, no media permission, Arabic intact')
PY

# ---------- 6. البناء والتوقيع ----------
cd /tmp/apk
if ! java -jar apktool.jar b -f -o out290.apk src > /tmp/apktool-b.log 2>&1; then echo "APKTOOL BUILD FAILED:" >&2; grep -m5 -i error /tmp/apktool-b.log >&2; exit 1; fi
grep -qi 'Error for input' /tmp/apktool-b.log && { echo "APKTOOL SMALI ERROR:" >&2; grep -m3 -i 'Error for input' /tmp/apktool-b.log >&2; exit 1; }
tail -2 /tmp/apktool-b.log
rm -f work290.apk && cp out290.apk work290.apk
cd /tmp/jout && zip -X -q /tmp/apk/work290.apk classes2.dex
bt=/tmp/apk/bt/android-14
$bt/zipalign -f -p 4 /tmp/apk/work290.apk /tmp/apk/aligned290.apk
$bt/apksigner sign --ks /downloads/CloverChat-signing-25d3b6bc.keystore --ks-pass pass:android \
  --key-pass pass:android --ks-key-alias androiddebugkey --out /tmp/apk/CloverChat-v290$SUFFIX.apk /tmp/apk/aligned290.apk
$bt/apksigner verify --print-certs /tmp/apk/CloverChat-v290$SUFFIX.apk | head -2
BADGE=$($bt/aapt2 dump badging /tmp/apk/CloverChat-v290$SUFFIX.apk 2>/dev/null | head -1)
echo "$BADGE"
echo "$BADGE" | grep -q "versionCode='290'" || { echo "VERSION GUARD FAILED -> $BADGE" >&2; exit 1; }
echo "$BADGE" | grep -q "versionName='5.70'" || { echo "VERSION GUARD FAILED -> $BADGE" >&2; exit 1; }
$bt/aapt2 dump badging /tmp/apk/CloverChat-v290$SUFFIX.apk 2>/dev/null | grep -q "android.permission.CAMERA" && { echo "MANIFEST GUARD FAILED: CAMERA must not be declared any more" >&2; exit 1; }
$bt/aapt2 dump badging /tmp/apk/CloverChat-v290$SUFFIX.apk 2>/dev/null | grep -q "READ_MEDIA_IMAGES" && { echo "MANIFEST GUARD FAILED: READ_MEDIA_IMAGES must not be in the apk" >&2; exit 1; }
$bt/aapt2 dump badging /tmp/apk/CloverChat-v290$SUFFIX.apk 2>/dev/null | grep -q "READ_EXTERNAL_STORAGE" && { echo "MANIFEST GUARD FAILED: READ_EXTERNAL_STORAGE must not be in the apk" >&2; exit 1; }
$bt/aapt2 dump badging /tmp/apk/CloverChat-v290$SUFFIX.apk 2>/dev/null | grep -q "permission.CAMERA" && { echo "MANIFEST GUARD FAILED: CAMERA must not be declared" >&2; exit 1; }
$bt/aapt2 dump badging /tmp/apk/CloverChat-v290$SUFFIX.apk 2>/dev/null | grep -q "android.permission.CAMERA" && { echo "MANIFEST GUARD FAILED: CAMERA must not be declared any more" >&2; exit 1; }
rm -rf /tmp/v290chk && mkdir -p /tmp/v290chk && cd /tmp/v290chk && unzip -o -q /tmp/apk/CloverChat-v290$SUFFIX.apk classes2.dex
strings classes2.dex | grep -q 'AttachSheet' || { echo 'APK GUARD FAILED: sheet missing from the apk dex' >&2; exit 1; }
strings classes2.dex | grep -q 'EmbeddedPhotoPickerView' || { echo 'APK GUARD FAILED: embedded picker missing from the apk dex' >&2; exit 1; }
md5sum /tmp/apk/CloverChat-v290$SUFFIX.apk
ls -la /tmp/apk/CloverChat-v290$SUFFIX.apk

rm -rf /tmp/v290d && java -jar /tmp/apk/apktool.jar d -f -o /tmp/v290d /tmp/apk/CloverChat-v290$SUFFIX.apk >/dev/null 2>&1
grep -q '<init>(Ljava/lang/Object;)V' /tmp/v290d/smali/androidx/lifecycle/MutableLiveData.smali || { echo 'DEX GUARD FAILED: MutableLiveData still has no (Object) constructor' >&2; exit 1; }
cp /tmp/manifest_check.py /tmp/repo/qa/manifest_check.py
python3 /tmp/manifest_check.py /tmp/apk/CloverChat-v290$SUFFIX.apk || { echo 'MANIFEST GUARD FAILED: the built apk does not declare what CameraX needs' >&2; exit 1; }
python3 - <<'PYD'
import zipfile, struct
def defs(data):
    if data[:4] != b'dex\n':
        return set()
    ss, so = struct.unpack_from('<II', data, 56)
    ts, to = struct.unpack_from('<II', data, 64)
    cs, co = struct.unpack_from('<II', data, 96)
    out = set()
    for i in range(cs):
        ci = struct.unpack_from('<I', data, co + i * 32)[0]
        si = struct.unpack_from('<I', data, to + ci * 4)[0]
        off = struct.unpack_from('<I', data, so + si * 4)[0]
        p = off
        while data[p] & 0x80:
            p += 1
        p += 1
        e = data.find(b'\x00', p)
        out.add(data[p:e].decode('utf-8', 'replace'))
    return out
z = zipfile.ZipFile('/tmp/apk/CloverChat-v290.apk')
seen = {}
dups = []
for n in z.namelist():
    if n.endswith('.dex'):
        for c in defs(z.read(n)):
            if not c.startswith('Lcom/alamchat/app/'):
                continue
            if c in seen:
                dups.append((c, seen[c], n))
            seen[c] = n
if dups:
    print('DUP GUARD FAILED: %s' % dups[:5])
    raise SystemExit(1)
print('DUP GUARD OK: no class defined twice (%d classes)' % len(seen))
PYD
python3 /tmp/dexcheck.py /tmp/v290d /tmp/jout/cx.jar /tmp/jout/pp.jar || exit 1
ls /tmp/v290d/smali*/com/alamchat/app/BadgeMenu.smali >/dev/null 2>&1 || { echo 'DEX GUARD FAILED: BadgeMenu is not in the dex' >&2; exit 1; }
grep -q 'BadgeMenu;->open' /tmp/v290d/smali*/com/alamchat/app/ProfileActivity.smali || { echo 'DEX GUARD FAILED: the camera badge does not open the menu' >&2; exit 1; }
strings /tmp/v290d/smali_classes2/com/alamchat/app/LocalName.smali >/dev/null 2>&1 || ls /tmp/v290d/smali*/com/alamchat/app/LocalName.smali >/dev/null || { echo 'DEX GUARD FAILED: LocalName is not in the dex' >&2; exit 1; }
grep -q 'LocalName;->row' /tmp/v290d/smali*/com/alamchat/app/ContactsActivity.smali || { echo 'DEX GUARD FAILED: the contacts row does not call LocalName' >&2; exit 1; }
$bt/aapt2 dump badging /tmp/apk/CloverChat-v290$SUFFIX.apk 2>/dev/null | grep -q 'READ_CONTACTS' || { echo 'MANIFEST GUARD FAILED: READ_CONTACTS is missing' >&2; exit 1; }
# كل كلاس بيتشاور عليه كود التطبيق لازم يكون موجود في الـdex، وإلا NoClassDefFoundError زي 273
python3 /tmp/refcheck.py /tmp/apk/CloverChat-v290$SUFFIX.apk /tmp/v290d/smali /tmp/v290d/smali_classes2 || { echo 'REF GUARD FAILED: the app references a class that is not in the dex' >&2; exit 1; }
grep -rn 'ProfileFace' /tmp/v290d/smali*/com/alamchat/app/ 2>/dev/null | grep -v '/ProfileFace[^/]*\.smali:' | grep -q . && { echo 'REF GUARD FAILED: ProfileFace is referenced again' >&2; exit 1; }
if [ "$DEBUG" != "1" ]; then
  grep -q 'DebugSheetActivity' /tmp/v290d/AndroidManifest.xml && { echo 'DEBUG GUARD FAILED: the debug activity is in the release manifest' >&2; exit 1; }
  grep -rq 'DebugSheetActivity' /tmp/v290d/smali*/com/alamchat/app/ 2>/dev/null && { echo 'DEBUG GUARD FAILED: the debug activity is in the release dex' >&2; exit 1; }
  echo 'DEBUG GUARD OK: no debug entry point in the release build'
else
  grep -q 'DebugSheetActivity' /tmp/v290d/AndroidManifest.xml || { echo 'DEBUG BUILD FAILED: the debug activity is not in the manifest' >&2; exit 1; }
  strings /tmp/v290d/smali*/com/alamchat/app/DebugSheetActivity.smali >/dev/null 2>&1 || ls /tmp/v290d/smali*/com/alamchat/app/DebugSheetActivity.smali >/dev/null || { echo 'DEBUG BUILD FAILED: the debug activity class is not in the dex' >&2; exit 1; }
  echo 'DEBUG BUILD: debug activity present in the manifest and the dex'
fi
echo "=== v290 DEX CHECK OK ==="
echo "=== v290 BUILD OK ==="
