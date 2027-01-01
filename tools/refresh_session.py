import os
import re
import subprocess
import time
import urllib.parse
import urllib.request

XML = '/tmp/cloverchat_session.xml'
KEY = 'AIzaSyABGafeXJFbW3ARrU6MJ7MNhsfj4ML-k-Y'
PKG = 'com.cloverchat.app'
PREFS = '/data/data/%s/shared_prefs/cloverchat_session.xml' % PKG


def sh(cmd):
    r = subprocess.run(cmd, shell=True, capture_output=True, text=True)
    out = (r.stdout or '').strip()
    err = (r.stderr or '').strip()
    if r.returncode != 0 and err:
        print('cmd failed:', cmd.split()[0], err[:160])
    return out


def main():
    if not os.path.exists(XML):
        print('no seeded session file on the runner')
        return
    t = open(XML, encoding='utf-8').read()
    keys = re.findall(r'name="([^"]+)"', t)
    print('seed keys:', keys)
    m = re.search(r'<string name="refreshToken">([^<]*)</string>', t)
    if not m:
        print('seed has no refreshToken')
        return
    rt = m.group(1)
    print('refreshToken length:', len(rt))
    data = urllib.parse.urlencode({'grant_type': 'refresh_token', 'refresh_token': rt}).encode()
    try:
        req = urllib.request.Request('https://securetoken.googleapis.com/v1/token?key=' + KEY, data=data)
        resp = urllib.request.urlopen(req, timeout=30)
        body = resp.read().decode()
    except urllib.error.HTTPError as e:
        print('refresh HTTP', e.code, e.read().decode()[:300])
        return
    except Exception as e:
        print('refresh failed:', type(e).__name__, str(e)[:200])
        return
    print('refresh body keys:', sorted(__import__('json').loads(body).keys()))
    d = __import__('json').loads(body)
    idt = d.get('id_token')
    rt2 = d.get('refresh_token')
    print('id_token length:', len(idt or ''), 'expires_in:', d.get('expires_in'))
    if not idt:
        return
    t2 = re.sub(r'<string name="idToken">[^<]*</string>', '<string name="idToken">%s</string>' % idt, t)
    if rt2:
        t2 = re.sub(r'<string name="refreshToken">[^<]*</string>', '<string name="refreshToken">%s</string>' % rt2, t2)
    open('/tmp/session_new.xml', 'w', encoding='utf-8').write(t2)
    sh('adb push /tmp/session_new.xml /data/local/tmp/session_new.xml')
    uid = sh('adb shell stat -c %%u /data/data/%s' % PKG)
    gid = sh('adb shell stat -c %%g /data/data/%s' % PKG)
    sh('adb shell cp /data/local/tmp/session_new.xml %s' % PREFS)
    sh('adb shell chown %s:%s %s' % (uid, gid, PREFS))
    sh('adb shell chmod 660 %s' % PREFS)
    sh('adb shell restorecon %s' % PREFS)
    print('session written back')
    try:
        import json as _j
        url = 'https://firestore.googleapis.com/v1/projects/alamchat1/databases/(default)/documents/chat?pageSize=5'
        rq = urllib.request.Request(url, headers={'Authorization': 'Bearer ' + idt})
        rs = urllib.request.urlopen(rq, timeout=30)
        payload = _j.loads(rs.read().decode())
        docs = payload.get('documents') or []
        print('REST room documents:', len(docs), 'names:', [d.get('name', '').split('/')[-1] for d in docs][:5])
        fields = docs[0].get('fields', {}) if docs else {}
        print('REST first doc field keys:', sorted(fields.keys())[:12])
    except urllib.error.HTTPError as e:
        print('REST room HTTP', e.code, e.read().decode()[:200])
    except Exception as e:
        print('REST room failed:', type(e).__name__, str(e)[:160])
    try:
        import json as _j2
        q = {'structuredQuery': {'from': [{'collectionId': 'chat'}], 'limit': 300,
             'orderBy': [{'field': {'fieldPath': 'time'}, 'direction': 'DESCENDING'}]}}
        rq2 = urllib.request.Request(
            'https://firestore.googleapis.com/v1/projects/alamchat1/databases/(default)/documents:runQuery',
            data=_j2.dumps(q).encode(), headers={'Authorization': 'Bearer ' + idt, 'Content-Type': 'application/json'})
        rs2 = urllib.request.urlopen(rq2, timeout=30)
        txt = rs2.read().decode()
        print('RUNQUERY code', rs2.status, 'bytes', len(txt), 'docs', txt.count('"document"'))
        print('RUNQUERY head', txt[:300].replace('\n', ' '))
    except urllib.error.HTTPError as e:
        print('RUNQUERY HTTP', e.code, e.read().decode()[:400].replace('\n', ' '))
    except Exception as e:
        print('RUNQUERY failed:', type(e).__name__, str(e)[:200])
    sh('adb shell am force-stop ' + PKG)
    time.sleep(2)
    sh('adb shell am start -n %s/.OpenChatActivity -e chatId chat' % PKG)
    time.sleep(90)
    print('cache after online:', sh('adb shell find /data/data/%s/files -name "*.json" | head -20' % PKG))
    print('app log:', sh('adb shell logcat -d -t 400 | grep -iE "firestore|cloverchat.app.*(E|W) |CCP |CCSESS" | tail -25'))
    sh('adb shell input keyevent 3')
    time.sleep(4)
    sh('adb shell am force-stop ' + PKG)
    uid = sh('adb shell stat -c %u /data/data/' + PKG)
    print('app uid:', uid)
    sh('adb shell su 0 iptables -A OUTPUT -m owner --uid-owner ' + uid + ' -j REJECT')
    sh('adb shell su 0 ip6tables -A OUTPUT -m owner --uid-owner ' + uid + ' -j REJECT')
    time.sleep(2)
    print('app net check:', sh('adb shell run-as ' + PKG + ' ping -c 1 -W 2 8.8.8.8'))
    print('runner net check:', sh('curl -s -o /dev/null -w "%{http_code}" --max-time 8 https://firestore.googleapis.com/'))
    print('threads before offline:', sh('adb shell find /data/data/%s/files/cache -name "*.json" | grep threads | head' % PKG))
    sh('adb shell am start -n %s/.OpenChatActivity -e chatId chat' % PKG)
    time.sleep(25)
    print('app log offline:', sh('adb shell logcat -d -t 300 | grep -E "CCW|CCSAVE|CCHTTP|skeleton" | tail -20'))
    print('sequence done')


main()
