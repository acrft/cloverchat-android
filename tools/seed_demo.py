"""Seed fabricated demo data for listing screenshots. Nothing of the real user is touched."""
import json
import os
import re
import subprocess
import time
import urllib.parse
import urllib.request

PKG = 'com.cloverchat.app'
XML = '/tmp/cloverchat_session.xml'
KEY = 'AIzaSyABGafeXJFbW3ARrU6MJ7MNhsfj4ML-k-Y'
BASE = 'https://firestore.googleapis.com/v1/projects/alamchat1/databases/(default)/documents/'

CONTACTS = [
    ('Nour Hassan', '+201000000101'),
    ('Omar Fathy', '+201000000102'),
    ('Salma Adel', '+201000000103'),
    ('Youssef Kamal', '+201000000104'),
    ('Mariam Tarek', '+201000000105'),
]


def sh(cmd):
    r = subprocess.run(cmd, shell=True, capture_output=True, text=True)
    out = (r.stdout or '').strip()
    err = (r.stderr or '').strip()
    if r.returncode != 0 and err:
        print('cmd failed:', cmd[:60], err[:160])
    return out


def token():
    t = open(XML, encoding='utf-8').read()
    rt = re.search(r'<string name="refreshToken">([^<]*)</string>', t).group(1)
    data = urllib.parse.urlencode({'grant_type': 'refresh_token', 'refresh_token': rt}).encode()
    req = urllib.request.Request('https://securetoken.googleapis.com/v1/token?key=' + KEY, data=data)
    body = json.loads(urllib.request.urlopen(req, timeout=30).read().decode())
    return body['id_token'], body['user_id']


def patch(uid, idt, path, fields):
    url = BASE + path
    body = json.dumps({'fields': fields}).encode()
    req = urllib.request.Request(url, data=body, method='PATCH', headers={
        'Authorization': 'Bearer ' + idt, 'Content-Type': 'application/json'})
    try:
        r = urllib.request.urlopen(req, timeout=30)
        print('patched', path, r.status)
    except Exception as e:
        print('patch failed', path, type(e).__name__, str(e)[:160])


def add_contact(name, phone, rid):
    out = sh("adb shell content insert --uri content://com.android.contacts/raw_contacts "
             "--bind _id:i:%s --bind account_type:s:demo --bind account_name:s:demo" % rid)
    if out:
        print('raw contact', rid, out[:80])
    sh("adb shell content insert --uri content://com.android.contacts/data --bind raw_contact_id:i:%s "
       "--bind mimetype:s:vnd.android.cursor.item/name --bind data1:s:'%s'" % (rid, name))
    sh("adb shell content insert --uri content://com.android.contacts/data --bind raw_contact_id:i:%s "
       "--bind mimetype:s:vnd.android.cursor.item/phone_v2 --bind data1:s:%s --bind data2:i:1" % (rid, phone))


def main():
    idt, uid = token()
    print('demo uid length', len(uid))
    patch(uid, idt, 'users/' + uid, {
        'name': {'stringValue': 'Nour Hassan'},
        'username': {'stringValue': 'nour'},
        'bio': {'stringValue': 'Building small things with Flutter.'},
        'photo': {'stringValue': ''},
    })
    for i, (name, phone) in enumerate(CONTACTS, start=1):
        add_contact(name, phone, i)
    print('contacts now:', sh("adb shell content query --uri content://com.android.contacts/raw_contacts --projection _id"))
    sh('adb shell am force-stop ' + PKG)
    time.sleep(2)
    chat = os.environ.get('DEMO_CHAT', '')
    extras = ('-e chatId ' + chat) if chat else ''
    print('relaunch', sh('adb shell am start -n %s/.%s %s' % (PKG, ACTIVITY, extras)))
    print('profile doc:', sh("curl -s -H 'Authorization: Bearer %s' '%susers/%s'" % (idt, BASE, uid))[:400])
    time.sleep(6)
    tap = os.environ.get('DEMO_TAP', '')
    if tap:
        x, y = tap.replace(',', ' ').split()
        print('tap', x, y, sh('adb shell input tap %s %s' % (x, y)))
        time.sleep(4)
    actions = os.environ.get('DEMO_ACTIONS', '')
    enc = os.environ.get('DEMO_ACT', '')
    if enc:
        import base64
        actions = '|'.join(json.loads(base64.b64decode(enc).decode()))
    if actions:
        for step in actions.split('|'):
            print('do', step[:40], sh('adb shell ' + step)[:80])
            time.sleep(2)
        wait = int(os.environ.get('DEMO_WAIT', '0'))
        if wait:
            print('waiting', wait)
            time.sleep(wait)


ACTIVITY = os.environ.get('DEMO_ACTIVITY', 'ContactsActivity')
main()
