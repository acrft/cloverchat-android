#!/bin/bash
set -e
export GIT_ASKPASS=/tmp/askpass.sh
export GIT_TOKEN=$(cat /home/sandbox/.vault/github-site-deploy-token-cloverchat-19410e/password)
CF=$(cat /home/sandbox/.vault/cloudflare-api-token-workers-edit-alam-62f789/password)
TOK="$GIT_TOKEN"
ACC=635a2f9f7259fed122293c130ec9292e
KV=159e33d2c2d743c3a37c103697f53bc0
DL=https://cloverchat-dl.eldinalam91.workers.dev
cd /tmp/repo
cp /tmp/apk/src/apktool.yml app/apktool.yml
cp /tmp/jsrc/Fail.java src-java/
cp /tmp/build206.sh build206.sh
cp /tmp/publish206.sh publish206.sh
git add app/apktool.yml src-java/Fail.java build206.sh publish206.sh
git -c user.email=agent@instinct.local -c user.name=Instinct commit -q -m "v206: a 429 says what it is, and the chat poll backs off to 6s"
git push "https://acrft@github.com/acrft/cloverchat-android.git" HEAD:main 2>&1 | tail -1
echo "pushed $(git rev-parse --short HEAD)"
REL=$(curl -s -X POST -H "Authorization: token $TOK" -H "Accept: application/vnd.github+json" \
  https://api.github.com/repos/acrft/cloverchat-android/releases \
  -d '{"tag_name":"v206","name":"CloverChat v206 (4.86)","body":"لما السيرفر يرد محاولات كتير، التطبيق بقى يقول السبب الحقيقي ويقول إنه هيرجع لوحده، بدل ما يقول مش قادر أجيب المحادثات. وتحديث الشات بقى كل 6 ثواني بدل ثانيتين."}')
RID=$(echo "$REL" | python3 -c "import json,sys;print(json.load(sys.stdin).get('id',''))")
echo "release $(echo "$REL" | python3 -c "import json,sys;d=json.load(sys.stdin);print(d.get('html_url'),d.get('message',''))")"
curl -s -X POST -H "Authorization: token $TOK" -H "Content-Type: application/vnd.android.package-archive" \
  --data-binary @/tmp/apk/CloverChat-v206.apk \
  "https://uploads.github.com/repos/acrft/cloverchat-android/releases/$RID/assets?name=CloverChat-v206.apk" \
  | python3 -c "import json,sys;d=json.load(sys.stdin);print('asset',d.get('name'),d.get('size'),d.get('browser_download_url'),d.get('message',''))"
echo "--- cloudflare kv ---"
curl -s -X PUT -H "Authorization: Bearer $CF" -H "Content-Type: application/vnd.android.package-archive" \
  --data-binary @/tmp/apk/CloverChat-v206.apk \
  "https://api.cloudflare.com/client/v4/accounts/$ACC/storage/kv/namespaces/$KV/values/CloverChat-v206.apk" \
  | python3 -c "import json,sys;d=json.load(sys.stdin);print('kv upload',d.get('success'),d.get('errors'))"
cd /tmp/site
cp /tmp/apk/CloverChat-v206.apk downloads/CloverChat-v206.apk
SIZE=$(stat -c%s downloads/CloverChat-v206.apk); MD5=$(md5sum downloads/CloverChat-v206.apk | cut -d' ' -f1)
python3 - "$SIZE" "$MD5" "$DL" <<'PY'
import json, sys
size, md5, dl = sys.argv[1], sys.argv[2], sys.argv[3]
m = {"version":206,"versionName":"4.86",
     "apk": dl + "/CloverChat-v206.apk",
     "apkAlt":"https://cloverchat.github.io/downloads/CloverChat-v206.apk",
     "size":int(size),"md5":md5,
     "note":"لو السيرفر رد بمحاولات كتير، السطر بيقول كده وبيقول إنه هيرجع لوحده. الدوس على السطر بيفتح النص كامل مع زرار نسخ."}
open('/tmp/site/update.json','w',encoding='utf-8').write(json.dumps(m, ensure_ascii=False, indent=2) + "\n")
print('manifest', size, md5)
PY
git add downloads/CloverChat-v206.apk update.json
git -c user.email=agent@instinct.local -c user.name=Instinct commit -q -m "update: publish v206 and update.json (update.json and the apk only, staged by path)"
git push origin HEAD:main 2>&1 | tail -1
git log --oneline -1
