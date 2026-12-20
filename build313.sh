#!/bin/bash
# v311: the public room description copy in its right place (green line short,
# grey paragraph the new sentence). AI cache work from v310 is unchanged.
set -e

V=313
VN=5.93
SHORT='u0645.u062c.u0645.u0648.u0639.u0629 .u0639.u0627.u0645.u0629"'
LONG_ESC='u0644.u062c.u0645.u064a.u0639 .u0645.u0633.u062a.u062e.u062f.u0645.u064a .u0643.u0644.u0648.u0641.u0631 .u0634.u0627.u062a'
LONG_AR='مجموعة عامة لجميع مستخدمي كلوفر شات.'

python3 - "$V" "$VN" <<'PY'
import re, sys
v, vn = sys.argv[1], sys.argv[2]
p = '/tmp/apk/src/apktool.yml'
s = open(p, encoding='utf-8').read()
s = re.sub(r'versionCode: \d+', 'versionCode: %s' % v, s)
s = re.sub(r'versionName: [\d.]+', 'versionName: %s' % vn, s)
open(p, 'w', encoding='utf-8').write(s)
q = '/tmp/apk/src/res/values/strings.xml'
t = open(q, encoding='utf-8').read()
t = re.sub(r'<string name="app_version">[^<]*</string>', '<string name="app_version">%s</string>' % vn, t)
open(q, 'w', encoding='utf-8').write(t)
print('version -> %s / %s' % (v, vn))
PY

# --- guards before the build ---
grep -q 'AiCache;->load(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;' /tmp/apk/src/smali/com/alamchat/app/'ChatActivity$loadAiHistory$1.smali' \
  || { echo 'PATCH GUARD FAILED: the AI history load does not go through AiCache.load' >&2; exit 1; }
grep -q 'Fs;->listObject' /tmp/apk/src/smali/com/alamchat/app/'ChatActivity$loadAiHistory$1.smali' \
  && { echo 'PATCH GUARD FAILED: the raw listObject call is still in the UI lambda' >&2; exit 1; }
grep -q 'mergeSave' /tmp/apk/src/smali/com/alamchat/app/AiCache.smali \
  && { echo 'PATCH GUARD FAILED: the old async merge is still in AiCache' >&2; exit 1; }
grep -q 'ai_visible' /tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali \
  || { echo 'PATCH GUARD FAILED: the AI action column is still visible at rest' >&2; exit 1; }
grep -q 'AiCache;->saveBubble' /tmp/apk/src/smali/com/alamchat/app/'ChatActivity$sendAi$1$1.smali' \
  || { echo 'PATCH GUARD FAILED: the user AI turn is not cached' >&2; exit 1; }
grep -q 'AiCache;->saveBubble' /tmp/apk/src/smali/com/alamchat/app/'ChatActivity$sendAi$1$2.smali' \
  || { echo 'PATCH GUARD FAILED: the assistant AI turn is not cached' >&2; exit 1; }
grep -q 'Cache;->saveAi' /tmp/apk/src/smali/com/alamchat/app/'ChatActivity$loadAiHistory$1.smali' \
  && { echo 'PATCH GUARD FAILED: the old overwrite is still in the history load' >&2; exit 1; }
grep -q "$LONG_ESC" /tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali \
  && { echo 'COPY GUARD FAILED: the chat header still carries the long sentence' >&2; exit 1; }
grep -q "$SHORT" /tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali \
  || { echo 'COPY GUARD FAILED: the chat header lost its short label' >&2; exit 1; }
python3 - <<'PY'
p = '/tmp/apk/src/smali_classes2/com/alamchat/app/RoomCard.smali'
s = open(p, encoding='utf-8').read()
short = 'const-string v3, "\\u0645\\u062c\\u0645\\u0648\\u0639\\u0629 \\u0639\\u0627\\u0645\\u0629"'
long_ = 'const-string v4, "\\u0645\\u062c\\u0645\\u0648\\u0639\\u0629 \\u0639\\u0627\\u0645\\u0629 \\u0644\\u062c\\u0645\\u064a\\u0639 \\u0645\\u0633\\u062a\\u062e\\u062f\\u0645\\u064a \\u0643\\u0644\\u0648\\u0641\\u0631 \\u0634\\u0627\\u062a."'
assert s.count(short) == 1, 'COPY GUARD FAILED: the green line is not the short label'
assert s.count(long_) == 1, 'COPY GUARD FAILED: the grey paragraph is not the new sentence'
print('COPY GUARD OK: green line short, grey paragraph the new sentence')
PY

cd /tmp/apk
rm -rf build && java -jar apktool.jar b -f -o out$V.apk src > /tmp/apktool-b$V.log 2>&1 || { echo "APKTOOL BUILD FAILED" >&2; tail -20 /tmp/apktool-b$V.log >&2; exit 1; }
grep -qi 'Error for input' /tmp/apktool-b$V.log && { echo 'APKTOOL SMALI ERROR' >&2; grep -m3 -i 'Error for input' /tmp/apktool-b$V.log >&2; exit 1; }
tail -2 /tmp/apktool-b$V.log

rm -f work$V.apk && cp out$V.apk work$V.apk
python3 - <<'PYZ'
import zipfile
z = zipfile.ZipFile('/tmp/apk/work313.apk')
print('dexes:', [n for n in z.namelist() if n.endswith('.dex')])
PYZ

bt=/tmp/apk/bt/android-14
$bt/zipalign -f -p 4 /tmp/apk/work$V.apk /tmp/apk/aligned$V.apk
$bt/apksigner sign --ks /tmp/ai/ks.keystore --ks-pass pass:android \
  --key-pass pass:android --ks-key-alias androiddebugkey \
  --out /tmp/apk/CloverChat-v$V.apk /tmp/apk/aligned$V.apk
$bt/apksigner verify --print-certs /tmp/apk/CloverChat-v$V.apk | head -3
BADGE=$($bt/aapt2 dump badging /tmp/apk/CloverChat-v$V.apk 2>/dev/null | head -1)
echo "$BADGE"
echo "$BADGE" | grep -q "versionCode='$V'" || { echo "VERSION GUARD FAILED -> $BADGE" >&2; exit 1; }
echo "$BADGE" | grep -q "versionName='$VN'" || { echo "VERSION GUARD FAILED -> $BADGE" >&2; exit 1; }
$bt/apksigner verify --print-certs /tmp/apk/CloverChat-v$V.apk | grep -qi '4d53f9f51e48923bf9ad55c23968497757481d7d' \
  || { echo 'CERT GUARD FAILED: wrong signing key' >&2; exit 1; }

rm -rf /tmp/v$V-chk && mkdir -p /tmp/v$V-chk && cd /tmp/v$V-chk && unzip -o -q /tmp/apk/CloverChat-v$V.apk 'classes*.dex'
strings classes.dex | grep -q 'Lcom/alamchat/app/AiCache;' || { echo 'APK GUARD FAILED: AiCache is not in the app dex' >&2; exit 1; }
for d in classes.dex classes2.dex; do
  n=$(grep -ac "$LONG_AR" /tmp/v$V-chk/$d || true)
  if [ "$d" = "classes2.dex" ]; then
    [ "$n" = "1" ] || { echo "COPY GUARD FAILED: the new sentence is not in $d ($n)" >&2; exit 1; }
  else
    [ "$n" = "0" ] || { echo "COPY GUARD FAILED: the new sentence is in the chat header ($d, $n)" >&2; exit 1; }
  fi
done
python3 - <<'PY'
import zipfile, struct
def defs(data):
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
z = zipfile.ZipFile('/tmp/apk/CloverChat-v313.apk')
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
print('DUP GUARD OK: no class defined twice (%d app classes)' % len(seen))
PY
python3 - <<'PY'
d = open('/tmp/v313-chk/classes.dex', 'rb').read()
assert d.count(b'\xef\xbf\xbd') == 0, 'ENCODING GUARD FAILED: replacement characters in the dex'
print('ENCODING GUARD OK')
PY
echo '=== v311 BUILD OK ==='
md5sum /tmp/apk/CloverChat-v$V.apk
ls -la /tmp/apk/CloverChat-v$V.apk
