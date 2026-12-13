#!/bin/bash
set -e
strings /tmp/jout/classes2.dex | grep -q "noAnswer" || { echo "DEX GUARD FAILED: ChatCache not in classes2.dex" >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q "force" || { echo "DEX GUARD FAILED: Render.force not in classes2.dex" >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q "adoptIfEmpty" || { echo "DEX GUARD FAILED: Sessions not in classes2.dex" >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q "clearMem" || { echo "DEX GUARD FAILED: Rows not in classes2.dex" >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q "preload" || { echo "DEX GUARD FAILED: Rows.preload not in classes2.dex" >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q "done" || { echo "DEX GUARD FAILED: EmptyState not in classes2.dex" >&2; exit 1; }
python3 - <<'PYG'
import sys
prof=open('/tmp/apk/src/res/layout/activity_profile.xml',encoding='utf-8').read()
sett=open('/tmp/apk/src/res/layout/activity_settings.xml',encoding='utf-8').read()
ROW='<LinearLayout android:visibility="gone" android:gravity="center_vertical" android:orientation="horizontal" android:layout_width="fill_parent" android:layout_height="wrap_content" android:layout_marginTop="16.0dip" android:layout_marginBottom="4.0dip">'
assert prof.count(ROW)==2, 'PROFILE GUARD FAILED: the notify/update rows are not hidden as whole rows'
assert 'android:id="@id/btnLogout" android:background="@drawable/btn_logout"' in prof
i=prof.index('@id/btnLogout'); j=prof.rindex('<LinearLayout ',0,i)
assert 'visibility="gone"' in prof[j:prof.index('>',j)], 'PROFILE GUARD FAILED: logout still visible'
def elem(text,start):
    depth=0;j=start
    while True:
        lt=text.index('<',j);gt=text.index('>',lt);tag=text[lt:gt+1]
        if tag.startswith('</'):
            depth-=1
            if depth==0: return text[start:gt+1]
        elif tag.endswith('/>'): 
            if depth==0: return tag
        else: depth+=1
        j=gt+1
clean=prof.replace(' android:visibility="gone"','')
i1=prof.index(ROW); i2=prof.index(ROW,i1+1)
i3=prof.index('@id/notifyState'); i4=prof.index('@id/btnLogout')
blocks=[elem(prof,i1),elem(prof,i2),
        elem(prof,prof.rindex('<',0,i3)),elem(prof,prof.rindex('<',0,i4))]
for b in blocks:
    assert b.replace(' android:visibility="gone"','') in clean, 'SETTINGS GUARD FAILED: a moved block is not the profile original'
    assert b.replace(' android:visibility="gone"','') in sett, 'SETTINGS GUARD FAILED: a profile original is missing from settings'
for need in ('@id/swNotify','@id/notifyState','@id/updVer','@id/updStatus','@id/updLast','@id/updCheck','@id/btnLogout','@id/updBar','@id/updPct'):
    assert need in sett, 'SETTINGS GUARD FAILED: %s missing from settings layout' % need
print('layout identity ok')
PYG
! grep -q 'label("الإشعارات"' /tmp/jsrc/SettingsActivity.java || { echo 'SETTINGS GUARD FAILED: still builds its own notification row' >&2; exit 1; }
! grep -q 'label("تحديث التطبيق"' /tmp/jsrc/SettingsActivity.java || { echo 'SETTINGS GUARD FAILED: still builds its own update row' >&2; exit 1; }
! grep -q 'label("تسجيل الخروج"' /tmp/jsrc/SettingsActivity.java || { echo 'SETTINGS GUARD FAILED: still builds its own logout row' >&2; exit 1; }
grep -q 'UpdateRow.auto(this, updStatus, updLast, updCheck, bar, pct)' /tmp/jsrc/SettingsActivity.java || { echo 'SETTINGS GUARD FAILED: update row not wired to the progress bar' >&2; exit 1; }
grep -q 'getContentLengthLong' /tmp/jsrc/Install.java || { echo 'INSTALL GUARD FAILED: no Content-Length' >&2; exit 1; }
grep -q 'elapsedRealtime' /tmp/jsrc/Install.java || { echo 'INSTALL GUARD FAILED: no throttle clock' >&2; exit 1; }
! grep -q 'setProgress(.*Timer\|estimate' /tmp/jsrc/Install.java || { echo 'INSTALL GUARD FAILED: fake progress' >&2; exit 1; }
grep -q 'bar.setIndeterminate(true)' /tmp/jsrc/Install.java || { echo 'INSTALL GUARD FAILED: no unknown-length path' >&2; exit 1; }
grep -q 'Class.forName("com.alamchat.app.Fonts")' /tmp/jsrc/SettingsActivity.java || { echo 'FONT GUARD FAILED: settings does not apply the app font' >&2; exit 1; }
grep -q 'android:id="@id/bottomNav"' /tmp/apk/src/res/layout/activity_profile.xml || { echo 'PROFILE GUARD FAILED: no bottom bar' >&2; exit 1; }
grep -q 'android:layout_height="88.0dip"' /tmp/apk/src/res/layout/activity_profile.xml || { echo 'PROFILE GUARD FAILED: no full-screen header' >&2; exit 1; }
! grep -q 'bg_scrim' /tmp/apk/src/res/layout/activity_profile.xml || { echo 'PROFILE GUARD FAILED: still a scrim card' >&2; exit 1; }

grep -q 'Accounts.choose(' /tmp/jsrc/SettingsActivity.java || { echo 'SWITCH GUARD FAILED: settings no longer opens the sheet' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'btnSwitchAccount' || { echo 'SWITCH GUARD FAILED: accounts helper lost its switch row reference' >&2; exit 1; }
grep -q 'Accounts;->wire' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali || { echo 'PROFILE GUARD FAILED: wire not restored' >&2; exit 1; }
grep -q 'ProfileHide;->apply' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali || { echo 'PROFILE GUARD FAILED: hide hook missing' >&2; exit 1; }
grep -q 'ic_mark_ai' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'MARK GUARD FAILED: AI mark not wired' >&2; exit 1; }
grep -q 'ic_mark_general' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'MARK GUARD FAILED: general mark not wired' >&2; exit 1; }
! grep -q 'Avatars;->loadOr' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'MARK GUARD FAILED: specialRow still loads a remote avatar' >&2; exit 1; }
grep -q 'Alive;->intervalMs' /tmp/apk/src/smali/com/alamchat/app/KeepAliveService\$Companion.smali || { echo 'ALIVE GUARD FAILED: keep-alive is not adaptive' >&2; exit 1; }
grep -q 'Foreground.touch()' /tmp/jsrc/Nav.java || { echo 'ALIVE GUARD FAILED: foreground not tracked' >&2; exit 1; }
grep -q 'const-wide/32 v4, 0x36ee80' /tmp/apk/src/smali/com/alamchat/app/BackgroundSync.smali || { echo 'BATTERY GUARD FAILED: background sync still every 15 min' >&2; exit 1; }

grep -q 'Accounts.choose(' /tmp/jsrc/SettingsActivity.java || { echo 'SWITCH GUARD FAILED: settings no longer opens the sheet' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'btnSwitchAccount' || { echo 'SWITCH GUARD FAILED: accounts helper lost its switch row reference' >&2; exit 1; }
grep -q 'Accounts;->wire' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali || { echo 'PROFILE GUARD FAILED: wire not restored' >&2; exit 1; }
grep -q 'ProfileHide;->apply' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali || { echo 'PROFILE GUARD FAILED: hide hook missing' >&2; exit 1; }
grep -q 'ic_mark_ai' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'MARK GUARD FAILED: AI mark not wired' >&2; exit 1; }
grep -q 'ic_mark_general' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'MARK GUARD FAILED: general mark not wired' >&2; exit 1; }
! grep -q 'Avatars;->loadOr' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'MARK GUARD FAILED: specialRow still loads a remote avatar' >&2; exit 1; }
grep -q 'Alive;->intervalMs' /tmp/apk/src/smali/com/alamchat/app/KeepAliveService\$Companion.smali || { echo 'BATTERY GUARD FAILED: keep-alive interval not adaptive' >&2; exit 1; }
! grep -q 'const-wide/32 v4, 0xea60' /tmp/apk/src/smali/com/alamchat/app/KeepAliveService\$Companion.smali || { echo 'BATTERY GUARD FAILED: keep-alive still hard-coded to 60s' >&2; exit 1; }

# ---- v185 guards ----
grep -q 'if-eqz p3, :cond_tag_null' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'CRASH GUARD FAILED: specialRow tag check is not null-safe' >&2; exit 1; }
awk '/\.method private final specialRow\(/,/^\.end method/' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali | grep -B3 'String;->length()I' | grep -q 'if-eqz p3' || { echo 'CRASH GUARD FAILED: String.length() on the tag without a null test' >&2; exit 1; }
grep -q 'afterCancel' /tmp/jsrc/UpdateRow.java || { echo 'CANCEL GUARD FAILED: no afterCancel' >&2; exit 1; }
grep -c 'Install.isRunning()' /tmp/jsrc/UpdateRow.java | grep -q 2 || { echo 'CANCEL GUARD FAILED: cancel not wired on both buttons' >&2; exit 1; }
grep -q 'UpdateRow.afterCancel(a, status, btn, bar, pct)' /tmp/jsrc/Install.java || { echo 'CANCEL GUARD FAILED: install does not hand the row back' >&2; exit 1; }
grep -q 'public static void cancel()' /tmp/jsrc/Install.java || { echo 'CANCEL GUARD FAILED: no cancel()' >&2; exit 1; }
grep -q 'e.putBoolean("upd_new", false)' /tmp/jsrc/UpdateRow.java || { echo 'CANCEL GUARD FAILED: the dot is not cleared' >&2; exit 1; }
grep -q 'UpdateRow.kick(act)' /tmp/jsrc/Nav.java || { echo 'STARTCHECK GUARD FAILED: no app-start check' >&2; exit 1; }
grep -q 'dot(act, updNew(act))' /tmp/jsrc/Nav.java || { echo 'DOT GUARD FAILED: the settings dot is not drawn' >&2; exit 1; }
grep -q 'meLine(act)' /tmp/jsrc/Nav.java || { echo 'MELINE GUARD FAILED: meLine not filled' >&2; exit 1; }
! grep -q 'ChatsActivity$$ExternalSyntheticLambda7;-><init>' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'LISTENER GUARD FAILED: chats still binds its own settings listener' >&2; exit 1; }
! grep -q 'ContactsActivity$$ExternalSyntheticLambda4;-><init>' /tmp/apk/src/smali/com/alamchat/app/ContactsActivity.smali || { echo 'LISTENER GUARD FAILED: contacts still binds its own settings listener' >&2; exit 1; }
grep -q 'private static void wire(' /tmp/jsrc/Nav.java || { echo 'LISTENER GUARD FAILED: nav no longer wires the tabs' >&2; exit 1; }
grep -q 'const/16 v0, 0xb9' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'WHATSNEW GUARD FAILED: not bumped to 185' >&2; exit 1; }
grep -q 'Nav;->install' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'NAV GUARD FAILED: chats does not style its own pill on resume' >&2; exit 1; }
python3 - <<'PYG'
import re
layout=open('/tmp/apk/src/res/layout/activity_profile.xml',encoding='utf-8').read()
ids=set(re.findall(r'@id/([A-Za-z0-9_]+)',layout))
need=set()
import glob
for f in glob.glob('/tmp/apk/src/smali/com/alamchat/app/ProfileActivity*.smali'):
    need |= set(re.findall(r'R\$id;->([A-Za-z0-9_]+)', open(f,encoding='utf-8').read()))
missing = sorted(n for n in need if n not in ids)
assert not missing, 'PROFILE GUARD FAILED: ProfileActivity looks up ids that are not in the layout: %s' % missing
print('profile id parity ok')
PYG
grep -q 'Nav;->install' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali || { echo 'PROFILE GUARD FAILED: bar not installed' >&2; exit 1; }
! grep -q 'btn.setText("جارٍ التحقق…")' /tmp/jsrc/UpdateRow.java || { echo 'UPDATE GUARD FAILED: duplicate checking label back' >&2; exit 1; }
grep -q 'SaveFail;->handle' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity\$save\$1.smali || { echo 'SMALI GUARD FAILED: save failure not wired' >&2; exit 1; }
grep -q 'Bidi;->fixProfile' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali || { echo 'SMALI GUARD FAILED: phone number isolate not wired' >&2; exit 1; }
grep -q 'profileActive' /tmp/jsrc/Nav.java || { echo 'NAV GUARD FAILED: profile tab has no active state' >&2; exit 1; }
grep -q 'lastTotal' /tmp/jsrc/Nav.java || { echo 'NAV GUARD FAILED: badge total not shared across screens' >&2; exit 1; }
! grep -q 'contacts.setBackgroundResource(chatsActive ? 0 : pill)' /tmp/jsrc/Nav.java || { echo 'NAV GUARD FAILED: contacts still lit when chats is not active' >&2; exit 1; }
grep -q '0x20020000' /tmp/jsrc/Nav.java || { echo 'NAV GUARD FAILED: tabs do not reuse instances' >&2; exit 1; }
grep -q 'UpdateRow.auto(' /tmp/jsrc/SettingsActivity.java || { echo 'SETTINGS GUARD FAILED: no auto() call' >&2; exit 1; }
! grep -q 'UpdateRow.start(' /tmp/jsrc/SettingsActivity.java || { echo 'SETTINGS GUARD FAILED: start() on the open path' >&2; exit 1; } || { echo 'SETTINGS GUARD FAILED: still checks for updates on open' >&2; exit 1; }
grep -c 'launchMode="singleTop"' /tmp/apk/src/AndroidManifest.xml | grep -q 4 || { echo 'MANIFEST GUARD FAILED: launchMode' >&2; exit 1; }
grep -q 'android:id="@id/navProfileLabel" android:textSize="9.0sp"' /tmp/apk/src/res/layout/activity_chats.xml || { echo "LAYOUT GUARD FAILED: label size not fixed" >&2; exit 1; }
grep -q 'android:maxLines="1" android:ellipsize="none"' /tmp/apk/src/res/layout/activity_chats.xml || { echo "LAYOUT GUARD FAILED: labels can truncate" >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q "Fail" || { echo "DEX GUARD FAILED: Fail class missing" >&2; exit 1; }
for f in ChatActivity.smali 'ChatActivity$confirmDelete$1$1.smali' 'ChatsActivity$connect$2.smali' 'ContactsActivity$sync$1.smali' Outbox.smali; do
  grep -q 'Lcom/alamchat/app/Fail;->' "/tmp/apk/src/smali/com/alamchat/app/$f" || { echo "SMALI GUARD FAILED: no failure message wired in $f" >&2; exit 1; }
done
grep -q 'Fail;->soon' /tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali || { echo "SMALI GUARD FAILED: send failure not scheduled" >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q "SettingsActivity" || { echo "DEX GUARD FAILED: SettingsActivity missing" >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q "forUid" || { echo "DEX GUARD FAILED: Rows.forUid not in classes2.dex" >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q "realRows" || { echo "DEX GUARD FAILED: ListState.realRows not in classes2.dex" >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q "skel" || { echo "DEX GUARD FAILED: skeleton tag not in classes2.dex" >&2; exit 1; }
# receipts: the token must not be read on the main thread any more
awk '/^.method private final markReceipts\(Ljava\/util\/List;\)V/,/^.end method/' \
  /tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali | grep -q 'Store;->token' && \
  { echo "SMALI GUARD FAILED: markReceipts reads Store.token() again" >&2; exit 1; }
grep -q 'receiptWrite' /tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali || \
  { echo "SMALI GUARD FAILED: receiptWrite missing" >&2; exit 1; }
# seedFromMemory must ask Rows for the memory of the current uid, never read the raw field
awk '/^.method private final seedFromMemory\(\)V/,/^.end method/' \
  /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali | grep -q 'Rows;->forUid' || \
  { echo "SMALI GUARD FAILED: seedFromMemory does not check the uid" >&2; exit 1; }
awk '/^.method private final seedFromMemory\(\)V/,/^.end method/' \
  /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali | grep -q 'sget-object.*memChats' && \
  { echo "SMALI GUARD FAILED: seedFromMemory reads memChats directly" >&2; exit 1; }
for f in Accounts.java; do :; done
grep -q 'Rows;->clearMem' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali || \
  { echo "SMALI GUARD FAILED: logout does not clear the list memory" >&2; exit 1; }
grep -q 'Rows;->clearMem' /tmp/apk/src/smali/com/alamchat/app/Flow.smali || \
  { echo "SMALI GUARD FAILED: session-clear path does not clear the list memory" >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q "clearMem" || { echo "DEX GUARD FAILED: Rows.clearMem missing" >&2; exit 1; }
cd /tmp/apk
java -jar apktool.jar b -f -o out185.apk src 2>&1 | tail -2
rm -f work185.apk
cp out185.apk work185.apk
cd /tmp/jout
zip -X -q /tmp/apk/work185.apk classes2.dex
rm -rf /tmp/chk185 && mkdir -p /tmp/chk185 && cd /tmp/chk185 && unzip -o -q /tmp/apk/work185.apk classes.dex classes2.dex
strings classes2.dex | grep -q "noAnswer" || { echo "APK GUARD FAILED: ChatCache missing from classes2.dex in apk" >&2; exit 1; }
strings classes.dex | grep -q "receiptWrite" || { echo "APK GUARD FAILED: receiptWrite missing from classes.dex" >&2; exit 1; }
bt=/tmp/apk/bt/android-14
$bt/zipalign -f -p 4 /tmp/apk/work185.apk /tmp/apk/aligned185.apk
$bt/apksigner sign --ks /downloads/CloverChat-signing-25d3b6bc.keystore --ks-pass pass:android \
  --key-pass pass:android --ks-key-alias androiddebugkey --out /tmp/apk/CloverChat-v185.apk /tmp/apk/aligned185.apk
$bt/apksigner verify --print-certs /tmp/apk/CloverChat-v185.apk | head -3
$bt/aapt2 dump badging /tmp/apk/CloverChat-v185.apk 2>/dev/null | head -1
md5sum /tmp/apk/CloverChat-v185.apk
ls -la /tmp/apk/CloverChat-v185.apk

# ---- v185 post-build verification on the decoded apk ----
rm -rf /tmp/v185chk && mkdir -p /tmp/v185chk && cd /tmp/v185chk
unzip -o -q /tmp/apk/CloverChat-v185.apk classes.dex classes2.dex
strings classes2.dex | grep -q 'afterCancel' || { echo 'POSTBUILD FAILED: afterCancel not in classes2.dex' >&2; exit 1; }
strings classes2.dex | grep -q 'navDot' || { echo 'POSTBUILD FAILED: the dot is not in classes2.dex' >&2; exit 1; }
cd /tmp && rm -rf /tmp/v185d && java -jar /tmp/apk/apktool.jar d -f -o /tmp/v185d /tmp/apk/CloverChat-v185.apk >/dev/null 2>&1
python3 - <<'PYG3'
txt=open('/tmp/v185d/smali/com/alamchat/app/ChatsActivity.smali',encoding='utf-8').read()
i=txt.index('.method private final specialRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLkotlin/jvm/functions/Function0;)Landroid/view/View;')
j=txt.index('.end method', i)
body=txt[i:j]
k=body.index('invoke-virtual {p3}, Ljava/lang/String;->length()I')
before=body[:k].rstrip().splitlines()[-3:]
assert any('if-eqz p3' in line for line in before), 'POSTBUILD FAILED: String.length() on the tag with no null test in the shipped dex'
print('launch-path null check ok in the shipped dex')
PYG3
python3 - <<'PYG2'
import re,glob
ids=set()
for f in ('activity_chats.xml','row_chat.xml'):
    ids |= set(re.findall(r'@id/([A-Za-z0-9_]+)', open('/tmp/apk/src/res/layout/'+f,encoding='utf-8').read()))
need=set()
for f in glob.glob('/tmp/apk/src/smali/com/alamchat/app/ChatsActivity*.smali'):
    need |= set(re.findall(r'R\$id;->([A-Za-z0-9_]+)', open(f,encoding='utf-8').read()))
missing=sorted(n for n in need if n not in ids)
assert not missing, 'POSTBUILD FAILED: ChatsActivity looks up ids missing from its layouts: %s' % missing
print('chats id parity ok')
PYG2
echo "POSTBUILD OK"
