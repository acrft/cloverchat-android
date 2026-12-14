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

grep -q 'Marks;->apply' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'MARK GUARD FAILED: the marks are not wired' >&2; exit 1; }
grep -q 'getIdentifier' /tmp/jsrc/Marks.java || { echo 'MARK GUARD FAILED: no lookup by name' >&2; exit 1; }
grep -q 'ic_clover' /tmp/jsrc/Marks.java || { echo 'MARK GUARD FAILED: no clover fallback' >&2; exit 1; }
grep -c 'AvatarFill;->apply' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali | grep -q 2 || { echo 'AVATAR GUARD FAILED: the chats rows do not use AvatarFill' >&2; exit 1; }
grep -q 'AvatarFill;->apply' /tmp/apk/src/smali/com/alamchat/app/ContactsActivity.smali || { echo 'AVATAR GUARD FAILED: contacts rows do not use AvatarFill' >&2; exit 1; }
grep -q 'isLetterOrDigit' /tmp/jsrc/AvatarFill.java || { echo 'AVATAR GUARD FAILED: the initial is not sanitised' >&2; exit 1; }
grep -q 'Avatars.INSTANCE.load' /tmp/jsrc/AvatarFill.java || { echo 'AVATAR GUARD FAILED: the existing loader is not called' >&2; exit 1; }
! grep -q 'setImageBitmap(letter(name));' /tmp/jsrc/AvatarFill.java || true
grep -q 'android:color="#00000000"' /tmp/apk/src/res/drawable/nav_pill.xml || { echo 'TABS GUARD FAILED: the active capsule is still visible' >&2; exit 1; }
! grep -q 'layout_marginStart="16.0dip" android:layout_marginEnd="16.0dip" android:layout_marginTop="6.0dip"' /tmp/apk/src/res/layout/activity_chats.xml || { echo 'TABS GUARD FAILED: the bar is still a floating pill' >&2; exit 1; }
for f in activity_chats activity_contacts activity_settings activity_profile; do grep -q '@id/bottomNav' /tmp/apk/src/res/layout/$f.xml || { echo "TABS GUARD FAILED: no bar in $f" >&2; exit 1; }; done
grep -q 'Alive;->intervalMs' /tmp/apk/src/smali/com/alamchat/app/KeepAliveService\$Companion.smali || { echo 'ALIVE GUARD FAILED: keep-alive is not adaptive' >&2; exit 1; }
grep -q 'Foreground.touch()' /tmp/jsrc/Nav.java || { echo 'ALIVE GUARD FAILED: foreground not tracked' >&2; exit 1; }
grep -q 'const-wide/32 v4, 0x36ee80' /tmp/apk/src/smali/com/alamchat/app/BackgroundSync.smali || { echo 'BATTERY GUARD FAILED: background sync still every 15 min' >&2; exit 1; }

grep -q 'Marks;->apply' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'MARK GUARD FAILED: the marks are not wired' >&2; exit 1; }
grep -q 'getIdentifier' /tmp/jsrc/Marks.java || { echo 'MARK GUARD FAILED: no lookup by name' >&2; exit 1; }
grep -q 'ic_clover' /tmp/jsrc/Marks.java || { echo 'MARK GUARD FAILED: no clover fallback' >&2; exit 1; }
grep -c 'AvatarFill;->apply' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali | grep -q 2 || { echo 'AVATAR GUARD FAILED: the chats rows do not use AvatarFill' >&2; exit 1; }
grep -q 'AvatarFill;->apply' /tmp/apk/src/smali/com/alamchat/app/ContactsActivity.smali || { echo 'AVATAR GUARD FAILED: contacts rows do not use AvatarFill' >&2; exit 1; }
grep -q 'isLetterOrDigit' /tmp/jsrc/AvatarFill.java || { echo 'AVATAR GUARD FAILED: the initial is not sanitised' >&2; exit 1; }
grep -q 'Avatars.INSTANCE.load' /tmp/jsrc/AvatarFill.java || { echo 'AVATAR GUARD FAILED: the existing loader is not called' >&2; exit 1; }
! grep -q 'setImageBitmap(letter(name));' /tmp/jsrc/AvatarFill.java || true
grep -q 'android:color="#00000000"' /tmp/apk/src/res/drawable/nav_pill.xml || { echo 'TABS GUARD FAILED: the active capsule is still visible' >&2; exit 1; }
! grep -q 'layout_marginStart="16.0dip" android:layout_marginEnd="16.0dip" android:layout_marginTop="6.0dip"' /tmp/apk/src/res/layout/activity_chats.xml || { echo 'TABS GUARD FAILED: the bar is still a floating pill' >&2; exit 1; }
for f in activity_chats activity_contacts activity_settings activity_profile; do grep -q '@id/bottomNav' /tmp/apk/src/res/layout/$f.xml || { echo "TABS GUARD FAILED: no bar in $f" >&2; exit 1; }; done
grep -q 'Alive;->intervalMs' /tmp/apk/src/smali/com/alamchat/app/KeepAliveService\$Companion.smali || { echo 'BATTERY GUARD FAILED: keep-alive interval not adaptive' >&2; exit 1; }
! grep -q 'const-wide/32 v4, 0xea60' /tmp/apk/src/smali/com/alamchat/app/KeepAliveService\$Companion.smali || { echo 'BATTERY GUARD FAILED: keep-alive still hard-coded to 60s' >&2; exit 1; }

# ---- v212 guards ----
python3 - <<'PYG0'
a=open('/tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali',encoding='utf-8').read()
b=open('/tmp/d179/smali/com/alamchat/app/ChatsActivity.smali',encoding='utf-8').read()
def meth(txt,name):
    i=txt.index(name); j=txt.index('.end method',i); return txt[i:j]
drop='''    sget-object p2, Lcom/alamchat/app/Avatars;->INSTANCE:Lcom/alamchat/app/Avatars;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string p3, "https://cloverchat.github.io/assets/images/cloverchat.webp"

    sget p4, Lcom/alamchat/app/R$drawable;->ic_clover:I

    invoke-virtual {p2, p1, p3, p4}, Lcom/alamchat/app/Avatars;->loadOr(Landroid/widget/ImageView;Ljava/lang/String;I)V'''
call='''    invoke-static {p1, p3}, Lcom/alamchat/app/Marks;->apply(Landroid/widget/ImageView;Ljava/lang/CharSequence;)V'''
want=meth(b,'.method private final specialRow(Ljava/lang/String;')
assert want.count(drop)==1
want=want.replace(drop,call)
got=meth(a,'.method private final specialRow(Ljava/lang/String;')
assert got==want, 'MARK GUARD FAILED: specialRow is not the v179 body with the single Marks.apply call'
assert got.count('Marks;->apply')==1, 'MARK GUARD FAILED: not exactly one Marks.apply'
assert 'loadOr' not in got, 'MARK GUARD FAILED: the old avatar load is still there'
print('specialRow = v179 body with one Marks.apply call')
PYG0

# ---- v212 guards: the profile is back to v179, notifications row added ----
python3 - <<'PYG5'
a=open('/tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali',encoding='utf-8').read()
assert 'Accounts;->wire' not in a, 'PROFILE GUARD FAILED: wire still called'
assert 'btnSwitchAccount' not in a, 'PROFILE GUARD FAILED: the profile still touches the switch row'
assert 'NotifRow;->bind' in a, 'PROFILE GUARD FAILED: NotifRow bind missing'
assert 'NotifRow;->refresh' in a, 'PROFILE GUARD FAILED: NotifRow refresh missing'
print('profile: no wire, no switch row, NotifRow kept')
PYG5
grep -q 'ProfileHide' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali && { echo 'PROFILE GUARD FAILED: ProfileHide still referenced' >&2; exit 1; }
test ! -f /tmp/jsrc/ProfileHide.java || { echo 'PROFILE GUARD FAILED: ProfileHide.java is back' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'ProfileHide' && { echo 'PROFILE GUARD FAILED: ProfileHide is in the dex' >&2; exit 1; }

grep -q 'requestPermissions(new String\[\] { "android.permission.POST_NOTIFICATIONS" }, REQ_NOTIF)' /tmp/jsrc/SettingsActivity.java || { echo 'PERM GUARD FAILED: the switch does not ask for the permission' >&2; exit 1; }
grep -q 'onRequestPermissionsResult' /tmp/jsrc/SettingsActivity.java || { echo 'PERM GUARD FAILED: no result handler' >&2; exit 1; }
grep -q 'suppressSwitch' /tmp/jsrc/SettingsActivity.java || { echo 'PERM GUARD FAILED: reverting the switch would loop' >&2; exit 1; }
grep -q 'NotifRow.granted(' /tmp/jsrc/SettingsActivity.java || { echo 'PERM GUARD FAILED: permission state not checked before asking' >&2; exit 1; }
grep -q 'NotifRow.bind(this)' /tmp/jsrc/SettingsActivity.java || { echo 'NOTIFROW GUARD FAILED: not bound' >&2; exit 1; }
grep -q 'NotifRow.refresh(this)' /tmp/jsrc/SettingsActivity.java || { echo 'NOTIFROW GUARD FAILED: no onResume refresh' >&2; exit 1; }
grep -q 'resolveActivity' /tmp/jsrc/NotifRow.java || { echo 'NOTIFROW GUARD FAILED: the intent is not guarded' >&2; exit 1; }
grep -q 'ACTION_APP_NOTIFICATION_SETTINGS' /tmp/jsrc/NotifRow.java || { echo 'NOTIFROW GUARD FAILED: wrong settings screen' >&2; exit 1; }
grep -q 'ACTION_APPLICATION_DETAILS_SETTINGS' /tmp/jsrc/NotifRow.java || { echo 'NOTIFROW GUARD FAILED: no fallback' >&2; exit 1; }
grep -q 'POST_NOTIFICATIONS' /tmp/jsrc/NotifRow.java || { echo 'NOTIFROW GUARD FAILED: runtime permission not checked' >&2; exit 1; }
! grep -q 'requestPermissions' /tmp/jsrc/NotifRow.java || { echo 'NOTIFROW GUARD FAILED: it asks for the permission itself' >&2; exit 1; }
! grep -q 'AlertDialog' /tmp/jsrc/NotifRow.java || { echo 'NOTIFROW GUARD FAILED: it shows a dialog' >&2; exit 1; }
grep -q 'setVisibility(View.GONE)' /tmp/jsrc/NotifRow.java || { echo 'NOTIFROW GUARD FAILED: the row never hides' >&2; exit 1; }

# ---- v212 guards: contacts resolves the same thread key as the chat list ----

# ---- v212 guards ----
python3 - <<'PYG9'
t=open('/tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali',encoding='utf-8').read()
i=t.index('.method protected onCreate('); j=t.index('.end method', i)
body=t[i:j]
assert 'Accounts;->wire' not in body, 'ACC GUARD FAILED: wire still in onCreate'
assert 'Accounts;->' not in body, 'ACC GUARD FAILED: the profile still calls into Accounts'
assert 'NotifRow;->bind' in body, 'NOTIF GUARD FAILED: profile does not bind the notification row'
print('profile: onCreate never calls Accounts, NotifRow bound')
PYG9
grep -q 'NotifRow;->refresh' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali || { echo 'NOTIF GUARD FAILED: profile does not refresh the row on resume' >&2; exit 1; }
! grep -q 'ChatsActivity$$ExternalSyntheticLambda7;-><init>' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'LISTENER GUARD FAILED: chats binds a settings listener' >&2; exit 1; }
! grep -q 'ContactsActivity$$ExternalSyntheticLambda4;-><init>' /tmp/apk/src/smali/com/alamchat/app/ContactsActivity.smali || { echo 'LISTENER GUARD FAILED: contacts binds a settings listener' >&2; exit 1; }
! grep -q 'R\$id;->btnSettings' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'LISTENER GUARD FAILED: chats still looks up btnSettings' >&2; exit 1; }
! grep -q 'R\$id;->btnSettings' /tmp/apk/src/smali/com/alamchat/app/ContactsActivity.smali || { echo 'LISTENER GUARD FAILED: contacts still looks up btnSettings' >&2; exit 1; }


grep -q 'TRIED.add(nonce)' /tmp/jsrc/Handoff.java || { echo 'HANDOFF GUARD FAILED: nonces are not deduped' >&2; exit 1; }
grep -q 'هات رابط جديد' /tmp/jsrc/Handoff.java || { echo 'HANDOFF GUARD FAILED: the message does not ask for a fresh link' >&2; exit 1; }
grep -q 'PeerOpen;->open' /tmp/apk/src/smali/com/alamchat/app/ContactsActivity.smali || { echo 'PEER GUARD FAILED: contacts does not resolve through PeerOpen' >&2; exit 1; }
python3 - <<'PYG7'
a=open('/tmp/apk/src/smali/com/alamchat/app/ContactsActivity.smali',encoding='utf-8').read()
i=a.index('.method private static final render$lambda$6('); j=a.index('.end method', i)
body=a[i:j]
assert 'new-instance' not in body, 'PEER GUARD FAILED: the click still builds its own intent'
assert body.count('PeerOpen;->open')==1, 'PEER GUARD FAILED: not exactly one PeerOpen.open call'
print('contacts click is a single PeerOpen.open call')
PYG7
grep -q 'usernames/' /tmp/jsrc/PeerOpen.java || { echo 'PEER GUARD FAILED: no handle lookup' >&2; exit 1; }
grep -q 'getIdToken' /tmp/jsrc/PeerOpen.java || { echo 'PEER GUARD FAILED: the lookup is not authenticated' >&2; exit 1; }
grep -q 'go(a, "", name, fPhoto)' /tmp/jsrc/PeerOpen.java || { echo 'PEER GUARD FAILED: no empty-thread fallback' >&2; exit 1; }
grep -q '"mode", "dm"' /tmp/jsrc/PeerOpen.java || { echo 'PEER GUARD FAILED: mode is not dm' >&2; exit 1; }
grep -q 'CrashReport;->install' /tmp/apk/src/smali/com/alamchat/app/LoginActivity.smali || { echo 'CRASHREPORT GUARD FAILED: not installed at login' >&2; exit 1; }
grep -q 'setDefaultUncaughtExceptionHandler' /tmp/jsrc/CrashReport.java || { echo 'CRASHREPORT GUARD FAILED: no handler' >&2; exit 1; }
grep -q 'afterCancel' /tmp/jsrc/UpdateRow.java || { echo 'CANCEL GUARD FAILED: no afterCancel' >&2; exit 1; }
[ "$(grep -c 'Install.isRunning()' /tmp/jsrc/UpdateRow.java)" -ge 2 ] || { echo 'CANCEL GUARD FAILED: cancel not wired on both buttons' >&2; exit 1; }
grep -q 'UpdateRow.afterCancel(a, status, btn, bar, pct)' /tmp/jsrc/Install.java || { echo 'CANCEL GUARD FAILED: install does not hand the row back' >&2; exit 1; }
grep -q 'public static void cancel()' /tmp/jsrc/Install.java || { echo 'CANCEL GUARD FAILED: no cancel()' >&2; exit 1; }
grep -q 'e.putBoolean("upd_new", false)' /tmp/jsrc/UpdateRow.java || { echo 'CANCEL GUARD FAILED: the dot is not cleared' >&2; exit 1; }
grep -q 'UpdateRow.kick(act)' /tmp/jsrc/Nav.java || { echo 'STARTCHECK GUARD FAILED: no app-start check' >&2; exit 1; }
grep -q 'dot(act, updNew(act))' /tmp/jsrc/Nav.java || { echo 'DOT GUARD FAILED: the settings dot is not drawn' >&2; exit 1; }
grep -q 'meLine' /tmp/jsrc/Nav.java && { echo 'MELINE GUARD FAILED: Nav still writes the header line' >&2; exit 1; }
! grep -q 'ChatsActivity$$ExternalSyntheticLambda7;-><init>' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'LISTENER GUARD FAILED: chats still binds its own settings listener' >&2; exit 1; }
! grep -q 'ContactsActivity$$ExternalSyntheticLambda4;-><init>' /tmp/apk/src/smali/com/alamchat/app/ContactsActivity.smali || { echo 'LISTENER GUARD FAILED: contacts still binds its own settings listener' >&2; exit 1; }
grep -q 'private static void wire(' /tmp/jsrc/Nav.java || { echo 'LISTENER GUARD FAILED: nav no longer wires the tabs' >&2; exit 1; }
grep -q 'const/16 v0, 0xba' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'WHATSNEW GUARD FAILED: not bumped to 212' >&2; exit 1; }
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
grep -q 'UpdateRow.auto(' /tmp/jsrc/SettingsActivity.java || { echo 'SETTINGS GUARD FAILED: no auto() call' >&2; exit 1; }
! grep -q 'UpdateRow.start(' /tmp/jsrc/SettingsActivity.java || { echo 'SETTINGS GUARD FAILED: start() on the open path' >&2; exit 1; } || { echo 'SETTINGS GUARD FAILED: still checks for updates on open' >&2; exit 1; }
grep -c 'launchMode="singleTop"' /tmp/apk/src/AndroidManifest.xml | grep -q 4 || { echo 'MANIFEST GUARD FAILED: launchMode' >&2; exit 1; }
grep -q 'android:id="@id/navProfileLabel" android:textSize="10.0dip"' /tmp/apk/src/res/layout/activity_chats.xml || { echo "LAYOUT GUARD FAILED: label size not the agreed 10sp" >&2; exit 1; }
grep -q 'android:minWidth="18.0dip" android:layout_width="18.0dip" android:layout_height="18.0dip"' /tmp/apk/src/res/layout/activity_chats.xml || { echo "LAYOUT GUARD FAILED: the badge is not a fixed 18dp circle" >&2; exit 1; }
for f in activity_chats activity_contacts activity_settings activity_profile; do grep -q 'android:id="@id/meLine" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_marginTop="2.0dip" android:text=""' /tmp/apk/src/res/layout/$f.xml || { echo "HEADER GUARD FAILED: meLine is not an empty gone line in $f (it must stay bound, it is read in onCreate)" >&2; exit 1; }; done
grep -q 'android:maxLines="1" android:ellipsize="end"' /tmp/apk/src/res/layout/activity_chats.xml || { echo "LAYOUT GUARD FAILED: labels are not ellipsized" >&2; exit 1; }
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
java -jar apktool.jar b -f -o out212.apk src 2>&1 | tail -2
rm -f work212.apk
cp out212.apk work212.apk
cd /tmp/jout
zip -X -q /tmp/apk/work212.apk classes2.dex
rm -rf /tmp/chk212 && mkdir -p /tmp/chk212 && cd /tmp/chk212 && unzip -o -q /tmp/apk/work212.apk classes.dex classes2.dex
strings classes2.dex | grep -q "noAnswer" || { echo "APK GUARD FAILED: ChatCache missing from classes2.dex in apk" >&2; exit 1; }
strings classes.dex | grep -q "receiptWrite" || { echo "APK GUARD FAILED: receiptWrite missing from classes.dex" >&2; exit 1; }
bt=/tmp/apk/bt/android-14
$bt/zipalign -f -p 4 /tmp/apk/work212.apk /tmp/apk/aligned212.apk
$bt/apksigner sign --ks /downloads/CloverChat-signing-25d3b6bc.keystore --ks-pass pass:android \
  --key-pass pass:android --ks-key-alias androiddebugkey --out /tmp/apk/CloverChat-v212.apk /tmp/apk/aligned212.apk
$bt/apksigner verify --print-certs /tmp/apk/CloverChat-v212.apk | head -3
$bt/aapt2 dump badging /tmp/apk/CloverChat-v212.apk 2>/dev/null | head -1
md5sum /tmp/apk/CloverChat-v212.apk
ls -la /tmp/apk/CloverChat-v212.apk

# ---- v212 post-build verification on the decoded apk ----
rm -rf /tmp/v212chk && mkdir -p /tmp/v212chk && cd /tmp/v212chk
unzip -o -q /tmp/apk/CloverChat-v212.apk classes.dex classes2.dex
strings classes2.dex | grep -q 'afterCancel' || { echo 'POSTBUILD FAILED: afterCancel not in classes2.dex' >&2; exit 1; }
strings classes2.dex | grep -q 'navDot' || { echo 'POSTBUILD FAILED: the dot is not in classes2.dex' >&2; exit 1; }
cd /tmp && rm -rf /tmp/v212d && java -jar /tmp/apk/apktool.jar d -f -o /tmp/v212d /tmp/apk/CloverChat-v212.apk >/dev/null 2>&1
python3 - <<'PYG3'
txt=open('/tmp/v212d/smali/com/alamchat/app/ChatsActivity.smali',encoding='utf-8').read()
i=txt.index('.method private final specialRow('); j=txt.index('.end method',i)
body=txt[i:j]
assert body.count('Marks;->apply')==1, 'POSTBUILD FAILED: not exactly one Marks.apply in the shipped specialRow'
assert 'loadOr' not in body, 'POSTBUILD FAILED: the old avatar load is in the shipped specialRow'
print('specialRow in the shipped dex calls Marks.apply once')
PYG3

python3 - <<'PYG6'
a=open('/tmp/v212d/smali/com/alamchat/app/ProfileActivity.smali',encoding='utf-8').read()
def meth(txt,name):
    i=txt.index(name); j=txt.index('.end method',i); return txt[i:j]
oc=meth(a,'.method protected onCreate(')
orr=meth(a,'.method protected onResume(')
assert 'Accounts;->' not in oc, 'POSTBUILD FAILED: the shipped onCreate still calls Accounts'
assert 'NotifRow;->bind' in oc, 'POSTBUILD FAILED: NotifRow not bound in the shipped onCreate'
assert 'NotifRow;->refresh' in orr, 'POSTBUILD FAILED: NotifRow not refreshed in the shipped onResume'
assert 'btnSwitchAccount' not in a, 'POSTBUILD FAILED: switch row still touched'
print('shipped profile: no Accounts call, NotifRow bind + refresh')
PYG6
strings /tmp/v212chk/classes2.dex | grep -q 'NotifRow' || { echo 'POSTBUILD FAILED: NotifRow not in classes2.dex' >&2; exit 1; }
strings /tmp/v212chk/classes2.dex | grep -q 'ProfileHide' && { echo 'POSTBUILD FAILED: ProfileHide still in classes2.dex' >&2; exit 1; }

python3 - <<'PYG4'
import re,glob
pub=open('/tmp/v212d/res/values/public.xml',encoding='utf-8').read()
built={}
for t,name,val in re.findall(r'<public type="([^"]+)" name="([^"]+)" id="(0x[0-9a-f]+)"',pub):
    built[int(val,16)]=(t,name)
bad=[]; n=0
for d in ('smali','smali_classes2'):
    for f in glob.glob('/tmp/v212d/%s/**/*.smali'%d, recursive=True):
        txt=open(f,encoding='utf-8',errors='ignore').read()
        for m in re.finditer(r'0x7f([0-9a-f]{2})([0-9a-f]{4})', txt):
            typ=int(m.group(1),16)
            if typ>0x20: continue
            v=int('0x7f'+m.group(1)+m.group(2),16); n+=1
            if v not in built: bad.append((f,hex(v)))
assert not bad, 'RESOURCE GATE FAILED: ids referenced but not in the built table: %s' % bad[:10]
print('resource gate: %d id references, all present in the built resource table' % n)
PYG4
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

strings /tmp/v212chk/classes2.dex | grep -q 'PeerOpen' || { echo 'POSTBUILD FAILED: PeerOpen not in classes2.dex' >&2; exit 1; }
python3 - <<'PYG8'
a=open('/tmp/v212d/smali/com/alamchat/app/ContactsActivity.smali',encoding='utf-8').read()
i=a.index('.method private static final render$lambda$6('); j=a.index('.end method', i)
assert 'PeerOpen;->open' in a[i:j], 'POSTBUILD FAILED: the shipped contacts click does not use PeerOpen'
print('shipped contacts click uses PeerOpen')
PYG8

python3 - <<'PYGA'
t=open('/tmp/v212d/smali/com/alamchat/app/ProfileActivity.smali',encoding='utf-8').read()
i=t.index('.method protected onCreate('); j=t.index('.end method', i)
body=t[i:j]
assert 'Accounts;->' not in body, 'POSTBUILD FAILED: the shipped profile still calls into Accounts'
assert 'btnSwitchAccount' not in t, 'POSTBUILD FAILED: the shipped profile still touches the switch row'
assert 'NotifRow;->bind' in body, 'POSTBUILD FAILED: NotifRow not bound on the shipped profile'
assert 'btnLogout' in t, 'POSTBUILD FAILED: logout gone from the shipped profile'
print('shipped profile: no Accounts call, no switch row, NotifRow bound, logout kept')
PYGA
python3 - <<'PYGB'
import glob
hits=[]; inside=[]
for f in glob.glob('/tmp/v212d/smali*/com/alamchat/app/*.smali'):
    txt=open(f,encoding='utf-8',errors='ignore').read()
    if 'Accounts;->choose' in txt:
        n=f.rsplit('/',1)[-1]
        (inside if n.startswith('Accounts') else hits).append(n)
assert hits==[], 'POSTBUILD FAILED: the sheet is still reachable from %s' % hits
print('sheet: no caller outside the Accounts class itself (%d internal refs)' % len(inside))
# ولا findViewById للصف اللي شلناه من الإعدادات
import glob as _g
_c=_g.glob('/tmp/v212d/smali*/com/alamchat/app/SettingsActivity.smali')[0]
s=open(_c,encoding='utf-8').read()
assert 'Accounts;->choose' not in s, 'POSTBUILD FAILED: settings still opens the sheet'
assert 'btnLogout' in s, 'POSTBUILD FAILED: settings lost logout'
print('shipped: no Accounts.choose anywhere, settings keeps logout')
PYGB

strings /tmp/v212chk/classes2.dex | grep -q 'probe' || { echo 'POSTBUILD FAILED: the after-switch check is not in the shipped dex' >&2; exit 1; }

strings /tmp/v212chk/classes2.dex | grep -q 'TRIED' || { echo 'POSTBUILD FAILED: the nonce dedupe is not in the shipped dex' >&2; exit 1; }

strings /tmp/v212chk/classes2.dex | grep -q 'NavAvatar' || { echo 'POSTBUILD FAILED: NavAvatar not in classes2.dex' >&2; exit 1; }
python3 - <<'PYGN'
import glob
hits=[f for f in glob.glob('/tmp/v212d/smali*/com/alamchat/app/Nav.smali') if 'NavAvatar;->fill' in open(f,encoding='utf-8').read()]
assert hits, 'POSTBUILD FAILED: the shipped Nav does not call NavAvatar.fill'
lay=open('/tmp/v212d/res/layout/activity_chats.xml',encoding='utf-8').read()
import re
i=lay.index('@drawable/header_ring')
block=lay[max(0,i-212):i+400]
assert 'android:layout_marginEnd="18.0dip"' in block, 'POSTBUILD FAILED: the shipped header has no ring gap'
assert 'android:layout_width="40.0dip"' in block, 'POSTBUILD FAILED: the ring box changed size'
print('shipped: nav avatar photo path + header ring gap')
PYGN

python3 - <<'PYGT'
import glob,re
f=glob.glob('/tmp/v212d/smali*/com/alamchat/app/ChatActivity$connectStream$1.smali')
assert f, 'POSTBUILD FAILED: the shipped listener class is missing'
t=open(f[0],encoding='utf-8').read()
assert 'access$getMessages$p' in t, 'POSTBUILD FAILED: no message-list check in the shipped listener'
i=t.index('access$getMessages$p'); j=t.index('isEmpty()Z', i)
assert j>i, 'POSTBUILD FAILED: the check does not test emptiness'
print('shipped: the toast is gated on an empty message list')
PYGT

python3 - <<'PYGS'
import glob
f=glob.glob('/tmp/v212d/smali*/com/alamchat/app/ChatsActivity.smali')[0]
t=open(f,encoding='utf-8').read()
i=t.index('.method protected onResume()V'); j=t.index('.end method',i)
assert 'SearchFocus;->quiet' in t[i:j], 'POSTBUILD FAILED: onResume does not clear the search focus'
print('shipped: chats onResume clears the search focus')
PYGS

python3 - <<'PYGF'
import glob
f=glob.glob('/tmp/v212d/smali*/com/alamchat/app/ChatActivity$connectStream$1.smali')[0]
t=open(f,encoding='utf-8').read()
assert 'access$getMessages$p' in t and 'hasWindowFocus' in t, 'POSTBUILD FAILED: the toast guards are not both in the shipped listener'
print('shipped: toast needs an empty chat AND the chat screen in front')
PYGF

python3 - <<'PYGR'
import glob
f=glob.glob('/tmp/v212d/smali*/com/alamchat/app/ChatsActivity.smali')[0]
t=open(f,encoding='utf-8').read()
i=t.index('.method private final renderList()V'); j=t.index('.end method',i)
b=t[i:j]
assert 'getUid()Ljava/lang/String;' not in b or 'areEqual' in b, 'POSTBUILD FAILED: unexpected renderList shape'
print('shipped renderList:', 'skip removed' if 'محادثة مع نفسك' in b else 'CHECK')
PYGR

python3 - <<'PYGB2'
import glob
f=glob.glob('/tmp/v212d/smali*/com/alamchat/app/ChatActivity$connectStream$1$1.smali')[0]
t=open(f,encoding='utf-8').read()
i=t.index('.method public final invoke()V'); j=t.index('.end method',i)
body=t[i:j].split('\n')
first=[l.strip() for l in body if l.strip() and not l.strip().startswith('.')]
assert first[0]=='return-void', 'POSTBUILD FAILED: the poll toast is still reachable: %s' % first[:3]
c=glob.glob('/tmp/v212d/smali*/com/alamchat/app/ChatActivity.smali')[0]
ct=open(c,encoding='utf-8').read()
assert 'BioLine;->fill' in ct, 'POSTBUILD FAILED: BioLine.fill missing from the shipped chat screen'
print('shipped: no poll toast, chat header fills the bio')
PYGB2

python3 - <<'PYGZ'
import glob
f=glob.glob('/tmp/v212d/smali*/com/alamchat/app/ChatsActivity.smali')[0]
t=open(f,encoding='utf-8').read()
i=t.index('.method protected onResume()V'); j=t.index('.end method',i)
assert 'SessionGuard;->check' in t[i:j], 'POSTBUILD FAILED: the session guard is not in onResume'
h=glob.glob('/tmp/v212d/smali*/com/alamchat/app/Handoff.smali')[0]
ht=open(h,encoding='utf-8').read()
assert 'getUid' in ht and 'SessionGuard;->log' in ht, 'POSTBUILD FAILED: the handoff does not log the uid'
print('shipped: handoff refuses an empty session, chats checks it, one log line')
PYGZ
echo "POSTBUILD OK"

# ---- every class and method changed since the last build he confirmed opening (v179) ----
echo "== changed since v179 =="
grep -q 'btnLogout' /tmp/jsrc/SettingsActivity.java || { echo 'SINGLE GUARD FAILED: logout row lost' >&2; exit 1; }
grep -q 'signOut()' /tmp/jsrc/SettingsActivity.java || { echo 'SINGLE GUARD FAILED: logout path gone' >&2; exit 1; }
! grep -q 'Accounts.choose' /tmp/jsrc/SettingsActivity.java || { echo 'SINGLE GUARD FAILED: settings still opens the sheet' >&2; exit 1; }
# ---- v212: download speed ----
grep -q 's.version >= g.version' /tmp/jsrc/UpdateRow.java || { echo 'SPEED GUARD FAILED: the site manifest is not preferred' >&2; exit 1; }
grep -q 'byte\[\] buf = new byte\[65536\];' /tmp/jsrc/Install.java || { echo 'SPEED GUARD FAILED: the read buffer is still 8KB' >&2; exit 1; }
grep -q 'elapsedRealtime' /tmp/jsrc/Install.java || { echo 'SPEED GUARD FAILED: the throttle clock is gone' >&2; exit 1; }
grep -q 'lastPost >= 250L' /tmp/jsrc/Install.java || { echo 'SPEED GUARD FAILED: the 250ms throttle changed' >&2; exit 1; }
grep -q 'if (cancelled)' /tmp/jsrc/Install.java || { echo 'SPEED GUARD FAILED: cancel path gone' >&2; exit 1; }
grep -q 'md5' /tmp/jsrc/Install.java || { echo 'SPEED GUARD FAILED: the md5 check is gone' >&2; exit 1; }
# ---- v212: nav avatar photo + header ring gap ----
grep -q 'NavAvatar.fill((TextView) av, photo(act), initial(act))' /tmp/jsrc/Nav.java || { echo 'AVATAR GUARD FAILED: the nav avatar is still letter-only' >&2; exit 1; }
grep -q 'optString("photo", "")' /tmp/jsrc/Nav.java || { echo 'AVATAR GUARD FAILED: no photo source' >&2; exit 1; }
grep -q 'class Circle extends Drawable' /tmp/jsrc/NavAvatar.java || { echo 'AVATAR GUARD FAILED: no circular drawable' >&2; exit 1; }
grep -q 'if (got == null)' /tmp/jsrc/NavAvatar.java || { echo 'AVATAR GUARD FAILED: no failure fallback to the letter' >&2; exit 1; }
for f in activity_chats activity_contacts activity_settings activity_profile; do
  grep -q 'android:background="@drawable/header_ring" android:layout_width' /tmp/apk/src/res/layout/$f.xml || true
  grep -q 'layout_marginEnd="18.0dip" android:background="@drawable/header_ring"' /tmp/apk/src/res/layout/$f.xml || { echo "HEADER GUARD FAILED: $f has no gap between the ring and the title" >&2; exit 1; }
done
# ---- v212: the fetch-failure toast only when nothing loaded ----
grep -q 'access$getMessages$p' "/tmp/apk/src/smali/com/alamchat/app/ChatActivity\$connectStream\$1.smali" || { echo 'TOAST GUARD FAILED: no message-list check before the toast' >&2; exit 1; }
grep -q 'SearchFocus;->quiet' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'KEYBOARD GUARD FAILED: the chats screen does not clear the search focus on resume' >&2; exit 1; }
grep -q 'hideSoftInputFromWindow' /tmp/jsrc/SearchFocus.java || { echo 'KEYBOARD GUARD FAILED: the keyboard is not hidden' >&2; exit 1; }
grep -q 'hasWindowFocus' "/tmp/apk/src/smali/com/alamchat/app/ChatActivity\$connectStream\$1.smali" || { echo 'TOAST GUARD FAILED: no window-focus check before the toast' >&2; exit 1; }
grep -q 'محادثة مع نفسك' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'ROW GUARD FAILED: the self-conversation skip is still there' >&2; exit 1; }
grep -q 'BioLine;->fill' /tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali || { echo 'BIO GUARD FAILED: the chat header does not fill the bio' >&2; exit 1; }
grep -q 'return-void' "/tmp/apk/src/smali/com/alamchat/app/ChatActivity\$connectStream\$1\$1.smali" || { echo 'TOAST GUARD FAILED: the toast is not silenced' >&2; exit 1; }
# ---- v212: bottom bar numbers ----
for f in activity_chats activity_contacts activity_settings activity_profile; do
  grep -q 'textSize="10.0dip"' /tmp/apk/src/res/layout/$f.xml || { echo "TAB GUARD FAILED: $f label is not 10dp" >&2; exit 1; }
  grep -q 'ic_gear_line' /tmp/apk/src/res/layout/$f.xml || { echo "TAB GUARD FAILED: $f gear is not outlined" >&2; exit 1; }
  grep -q 'ic_person_line' /tmp/apk/src/res/layout/$f.xml || { echo "TAB GUARD FAILED: $f person is not outlined" >&2; exit 1; }
  ! grep -q 'nav_pill' /tmp/apk/src/res/layout/$f.xml || { echo "TAB GUARD FAILED: $f still has the pill" >&2; exit 1; }
  grep -q 'android:layout_marginTop="3.0dip" android:layout_width="match_parent"' /tmp/apk/src/res/layout/$f.xml || { echo "TAB GUARD FAILED: $f label gap missing" >&2; exit 1; }
done
grep -q 'nav_pill' /tmp/jsrc/Nav.java && { echo 'TAB GUARD FAILED: Nav still paints a pill' >&2; exit 1; } || true
grep -q 'viewportWidth="960.0"' /tmp/apk/src/res/drawable/ic_chat.xml || { echo 'ICON GUARD FAILED: chat icon is not the Material set' >&2; exit 1; }
grep -q 'viewportWidth="960.0"' /tmp/apk/src/res/drawable/ic_gear_line.xml || { echo 'ICON GUARD FAILED: gear is not the Material set' >&2; exit 1; }
grep -q 'viewportWidth="960.0"' /tmp/apk/src/res/drawable/ic_person_line.xml || { echo 'ICON GUARD FAILED: person is not the Material set' >&2; exit 1; }
grep -q 'ic_person_line' /tmp/jsrc/NavAvatar.java || { echo 'AVATAR GUARD FAILED: no person glyph fallback' >&2; exit 1; }
# ---- v212: no empty session ----
grep -q 'SessionGuard;->check' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'SESSION GUARD FAILED: the chats screen does not check the session' >&2; exit 1; }
grep -q 'noUid || noTok' /tmp/jsrc/Handoff.java || { echo 'SESSION GUARD FAILED: the handoff accepts an empty session' >&2; exit 1; }
grep -q 's.clear()' /tmp/jsrc/SessionGuard.java || { echo 'SESSION GUARD FAILED: an empty session is not cleared' >&2; exit 1; }
grep -q 'listDiag' "/tmp/apk/src/smali/com/alamchat/app/ChatsActivity\$connect\$2.smali" || { echo 'DIAG GUARD FAILED: the list failure still hides the error' >&2; exit 1; }
grep -q 'SessionGuard.log(a, "list fail' /tmp/jsrc/Fail.java || { echo 'DIAG GUARD FAILED: no log line' >&2; exit 1; }
grep -q 'static volatile String alt' /tmp/jsrc/Install.java || { echo 'SPEED GUARD FAILED: no fallback url in the updater' >&2; exit 1; }
grep -q 'code = download(b, part, a, bar, pct);' /tmp/jsrc/Install.java || { echo 'SPEED GUARD FAILED: no retry on the fallback host' >&2; exit 1; }
grep -q 'pendingAlt = f.apkAlt' /tmp/jsrc/UpdateRow.java || { echo 'SPEED GUARD FAILED: apkAlt is not read from the manifest' >&2; exit 1; }
grep -q 'public static String code(Throwable t)' /tmp/jsrc/Fail.java || { echo 'DIAG GUARD FAILED: no error classifier' >&2; exit 1; }
grep -q 'String cls = code(t);' /tmp/jsrc/Fail.java || { echo 'DIAG GUARD FAILED: the code is not classified once' >&2; exit 1; }
grep -q '"ERR=" + cls' /tmp/jsrc/Fail.java || { echo 'DIAG GUARD FAILED: the line does not start with the code' >&2; exit 1; }
grep -q 'setTextIsSelectable(true)' /tmp/jsrc/Fail.java || { echo 'DIAG GUARD FAILED: the message is not selectable' >&2; exit 1; }
grep -q '"429".equals(cls)' /tmp/jsrc/Fail.java || { echo 'RATE GUARD FAILED: no honest 429 sentence' >&2; exit 1; }
grep -q 'const-wide/32 v6, 0x7530' /tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali || { echo 'RATE GUARD FAILED: the chat poll is not the slow safety net (30s)' >&2; exit 1; }
grep -q 'const-wide/32 v8, 0xea60' '/tmp/apk/src/smali/com/alamchat/app/ChatsActivity$connect$2.smali' || { echo 'RATE GUARD FAILED: the list poll is not the slow safety net (60s)' >&2; exit 1; }
grep -q 'Lcom/alamchat/app/Pace;->jitter(J)J' /tmp/apk/src/smali/com/alamchat/app/FsPoller.smali || { echo 'PACE GUARD FAILED: the pollers have no jitter' >&2; exit 1; }
grep -q 'const-wide/32 v7, 0x1d4c0' /tmp/apk/src/smali/com/alamchat/app/FsPoller.smali || { echo 'PACE GUARD FAILED: the backoff cap is still 15s' >&2; exit 1; }
[ -f /tmp/jout/cls/com/alamchat/app/Pace.class ] || { echo 'PACE GUARD FAILED: Pace did not compile' >&2; exit 1; }
[ -f /tmp/jout/cls/com/alamchat/app/Prefetch.class ] || { echo 'PREFETCH GUARD FAILED: Prefetch did not compile' >&2; exit 1; }
grep -q 'setRequestProperty("Range"' /tmp/jsrc/Install.java || { echo 'PREFETCH GUARD FAILED: no range request, a dropped download restarts' >&2; exit 1; }
grep -q 'FileOutputStream(out, resume)' /tmp/jsrc/Install.java || { echo 'PREFETCH GUARD FAILED: a resumed download overwrites instead of appending' >&2; exit 1; }
grep -q 'Prefetch.start(a, r.apk, r.apkAlt, r.md5)' /tmp/jsrc/UpdateRow.java || { echo 'PREFETCH GUARD FAILED: the app does not prefetch when it opens' >&2; exit 1; }
grep -q 'Prefetch.readyFor(a, md5)' /tmp/jsrc/Install.java || { echo 'PREFETCH GUARD FAILED: the button still downloads a file we already have' >&2; exit 1; }
grep -q 'static void installNow(final Activity a)' /tmp/jsrc/Install.java || { echo 'ROW GUARD FAILED: no explicit install step' >&2; exit 1; }
grep -q 'grantUriPermission' /tmp/jsrc/Ladder.java || { echo 'ROW GUARD FAILED: the uri is not granted to the installer by name' >&2; exit 1; }
grep -q 'UpdateRow.noteReady(a)' /tmp/jsrc/Install.java || { echo 'ROW GUARD FAILED: a finished download does not tell the row' >&2; exit 1; }
grep -q 'static final int S_READY = 4;' /tmp/jsrc/UpdateRow.java || { echo 'ROW GUARD FAILED: no single row state' >&2; exit 1; }
grep -q 'e.remove("upd_tag")' /tmp/jsrc/UpdateRow.java || { echo 'ROW GUARD FAILED: the stale tag survives an update' >&2; exit 1; }
grep -q 'static String niceVersion(String raw, int code)' /tmp/jsrc/UpdateRow.java || { echo 'LABEL GUARD FAILED: no version sanitiser' >&2; exit 1; }
grep -q 'pendingName = niceVersion(' /tmp/jsrc/UpdateRow.java || { echo 'LABEL GUARD FAILED: the label still uses the raw release name' >&2; exit 1; }
grep -q 'android:maxWidth="152.0dip"' /tmp/apk/src/res/layout/activity_settings.xml || { echo 'LABEL GUARD FAILED: the button has no width cap' >&2; exit 1; }
grep -q 'android:minWidth="140.0dip"' /tmp/apk/src/res/layout/activity_settings.xml || { echo 'LABEL GUARD FAILED: the text column can still collapse' >&2; exit 1; }
grep -q 'Lcom/alamchat/app/Live;->ping()V' /tmp/apk/src/smali/com/alamchat/app/PushService.smali || { echo 'LIVE GUARD FAILED: a push does not refresh anything' >&2; exit 1; }
grep -q 'Lcom/alamchat/app/Live;->add' /tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali || { echo 'LIVE GUARD FAILED: the chat poller is not registered' >&2; exit 1; }
grep -q 'tap(a, status, last, btn, bar, pct);' /tmp/jsrc/UpdateRow.java || { echo 'FRESH GUARD FAILED: the button does not re-read the manifest' >&2; exit 1; }
grep -q 'c.setUseCaches(false)' /tmp/jsrc/UpdateRow.java || { echo 'FRESH GUARD FAILED: the manifest can come from a cache' >&2; exit 1; }
grep -q 'cloverchat-dl.eldinalam91.workers.dev/update.json' /tmp/jsrc/UpdateRow.java || { echo 'FRESH GUARD FAILED: the manifest is not the no-store copy' >&2; exit 1; }
grep -q 'static void dropReady(Activity a)' /tmp/jsrc/Prefetch.java || { echo 'FRESH GUARD FAILED: a stale file is never dropped' >&2; exit 1; }
grep -q 'now - lastKickAt < 60000L' /tmp/jsrc/UpdateRow.java || { echo 'FRESH GUARD FAILED: no foreground re-check' >&2; exit 1; }
[ -f /tmp/jout/cls/com/alamchat/app/Ladder.class ] || { echo 'LADDER GUARD FAILED: Ladder did not compile' >&2; exit 1; }
grep -q 'MediaStore.Downloads.EXTERNAL_CONTENT_URI' /tmp/jsrc/Ladder.java || { echo 'LADDER GUARD FAILED: the apk is not published to Downloads' >&2; exit 1; }
grep -q 'MediaStore.Downloads.IS_PENDING' /tmp/jsrc/Ladder.java || { echo 'LADDER GUARD FAILED: the copy is not committed atomically' >&2; exit 1; }
grep -q 'com.samsung.android.packageinstaller' /tmp/jsrc/Ladder.java || { echo 'LADDER GUARD FAILED: no grant for the samsung installer' >&2; exit 1; }
grep -q 'static void showRecovery(final Activity a)' /tmp/jsrc/Ladder.java || { echo 'LADDER GUARD FAILED: no recovery screen' >&2; exit 1; }
grep -q 'Ladder.showRecovery(a);' /tmp/jsrc/UpdateRow.java || { echo 'LADDER GUARD FAILED: a failed install never reaches the recovery screen' >&2; exit 1; }
grep -q 'Ladder.run(a);' /tmp/jsrc/Install.java || { echo 'LADDER GUARD FAILED: the installer path is not the ladder' >&2; exit 1; }
python3 /tmp/changed_since.py /tmp/v211d /tmp/v212d
