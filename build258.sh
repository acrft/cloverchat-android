#!/bin/bash
set -e

# ---- v258: الهيدر بيسأل Marks في المسار الخاص بس، والمسار العادي زي v242 بالحرف ----
grep -q 'public static void applyHeader(ImageView v)' /tmp/jsrc/Marks.java || { echo 'HEAD GUARD FAILED: no header entry point' >&2; exit 1; }
grep -q '"ai".equals(mode)' /tmp/jsrc/Marks.java || { echo 'HEAD GUARD FAILED: the ai mode is not checked' >&2; exit 1; }
grep -q '"global".equals(mode)' /tmp/jsrc/Marks.java || { echo 'HEAD GUARD FAILED: the global mode is not checked' >&2; exit 1; }
! grep -q 'applyHeaderAi\|applyHeaderOther' /tmp/jsrc/Marks.java || { echo 'HEAD GUARD FAILED: the two old header entry points are still there' >&2; exit 1; }
grep -q 'drawPath(path, p)' /tmp/jsrc/BackBtn.java || { echo 'BACK GUARD FAILED: the chevron is not drawn' >&2; exit 1; }
python3 - <<'PYM'
c=open('/tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali',encoding='utf-8').read()
i=c.index('.method protected onCreate('); j=c.index('.end method', i)
oc=c[i:j]
assert oc.count('Marks;->applyHeader')==1, 'HEAD GUARD FAILED: not exactly one header call'
assert oc.count('BackBtn;->apply')==1, 'BACK GUARD FAILED: not exactly one back-helper call'
# المسار العادي (dm) لازم يفضل Avatars.load بالحرف زي v242
assert 'Avatars;->load(Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;)V' in oc, 'HEAD GUARD FAILED: the normal peer avatar path is gone'
assert 'Avatars;->loadOr' not in oc, 'HEAD GUARD FAILED: the header still loads the logo itself'
k=open('/tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali',encoding='utf-8').read()
m=k.index('.method private final specialRow('); n=k.index('.end method',m)
assert k[m:n].count('Marks;->apply')==1, 'ROW GUARD FAILED: the row no longer asks Marks once'
print('HEAD GUARD OK: special path asks Marks, normal path is the untouched v242 peer avatar, row asks Marks once')
PYM
# ---- v258: تأكيد قبل تسجيل الخروج، ونفس صيغة تأكيد إلغاء الربط ----
grep -q 'private void confirmSignOut()' /tmp/jsrc/SettingsActivity.java || { echo 'SIGNOUT GUARD FAILED: no confirmation method' >&2; exit 1; }
[ "$(grep -c 'confirmSignOut();' /tmp/jsrc/SettingsActivity.java)" -eq 1 ] || { echo 'SIGNOUT GUARD FAILED: the logout button does not go through the confirmation' >&2; exit 1; }
grep -q 'Dlg.show(b);' /tmp/jsrc/SettingsActivity.java || { echo 'SIGNOUT GUARD FAILED: the dialog does not get the app font' >&2; exit 1; }
grep -q 'setNegativeButton' /tmp/jsrc/SettingsActivity.java || { echo 'SIGNOUT GUARD FAILED: no cancel button' >&2; exit 1; }
python3 - <<'PYS'
s=open('/tmp/jsrc/SettingsActivity.java',encoding='utf-8').read()
i=s.index('private void confirmSignOut()')
j=s.index('private void signOut()')
d=s[i:j]
assert 'setPositiveButton' in d and 'signOut();' in d, 'SIGNOUT GUARD FAILED: confirm does not sign out'
assert '\\u062e\\u0631\\u0648\\u062c' in d, 'SIGNOUT GUARD FAILED: the confirm button is not the app wording'
assert '\\u0625\\u0644\\u063a\\u0627\\u0621' in d, 'SIGNOUT GUARD FAILED: no cancel wording'
b=s[j:]
for need in ['Logout.clean(this, s)','s.clear()','Rows.clearMem()','Flow.INSTANCE.toLogin(this)','finish();']:
    assert need in b, 'SIGNOUT GUARD FAILED: the sign-out body changed: ' + need
print('SIGNOUT GUARD OK: settings asks first, two buttons, sign-out body untouched')
PYS
strings /tmp/jout/classes2.dex | grep -q 'confirmSignOut' || { echo 'SIGNOUT GUARD FAILED: the confirmation is not in the dex' >&2; exit 1; }
python3 - <<'PYE'
d=open('/tmp/jout/classes2.dex','rb').read()
assert d.count('\u0645\u0641\u064a\u0634 \u0646\u062a. \u0627\u0644\u0645\u0632\u0627\u0645\u0646\u0629 \u0645\u0627 \u062a\u0645\u062a\u0634'.encode()) == 1, 'ENCODING GUARD FAILED: the Arabic strings are not in the dex as UTF-8'
assert d.count(b'\xef\xbf\xbd') == 0, 'ENCODING GUARD FAILED: the dex carries replacement characters, ecj was not run with -encoding UTF-8'
print('ENCODING GUARD OK: every Arabic string in classes2.dex is real UTF-8, no replacement characters')
PYE
# ---- v258: 252 بالحرف، وتغيير واحد: الصورة 118 ----
python3 - <<'PYQ'
import re
L=open('/tmp/apk/src/res/layout/activity_profile.xml',encoding='utf-8').read()
d=open('/tmp/apk/src/res/values/dimens.xml',encoding='utf-8').read()
def dimen(n):
    m=re.search(r'name="%s">([0-9.]+)dip'%n, d); assert m, 'PROFILE GUARD FAILED: %s missing'%n; return float(m.group(1))
want={'profile_pad_top':14,'profile_pad_bottom':22,'profile_avatar':118,'profile_avatar_inner':104,
      'profile_avatar_badge':36,'profile_avatar_mt':6,'profile_avatar_mb':12,'profile_label_mt':8,
      'profile_label_mb':3,'profile_bio':88}
for k,v in want.items():
    assert dimen(k)==v, 'PROFILE GUARD FAILED: %s is %.0f, 252 had %d' % (k, dimen(k), v)
assert 'ScrollView' not in L, 'PROFILE GUARD FAILED: a ScrollView is back on the profile screen'
assert 'fillViewport' not in L, 'PROFILE GUARD FAILED: fillViewport is back'
assert 'android:layout_weight="1.0" />' not in L, 'PROFILE GUARD FAILED: the weighted spacer is back'
assert 'paddingBottom="110.0dip"' not in L, 'PROFILE GUARD FAILED: the 110dip nav reserve is back'
LABEL=19.0
total=(dimen('profile_pad_top')+(dimen('profile_avatar_mt')+dimen('profile_avatar')+dimen('profile_avatar_mb'))
       +3*(dimen('profile_label_mt')+LABEL+dimen('profile_label_mb'))+2*47.0+dimen('profile_bio')
       +(6.0+55.0+6.0)+dimen('profile_pad_bottom'))
assert total<=718, 'PROFILE GUARD FAILED: the column needs %.0f dip in 718 at 411x890' % total
assert 'paddingTop="14.0dip" android:paddingBottom="22.0dip"' in open('/tmp/apk/src/res/layout/activity_settings.xml',encoding='utf-8').read(), 'PROFILE GUARD FAILED: the settings screen changed its own padding'
print('PROFILE GUARD OK: %.0f dip in 718, no scroll, %.0f left under the save button' % (total, 718-total))
PYQ
# ---- v258: فشل نافذة التأكيد مايعملش خروج ----
python3 - <<'PYH'
s=open('/tmp/jsrc/SettingsActivity.java',encoding='utf-8').read()
i=s.index('private void confirmSignOut()')
j=s.index('private void signOut()')
d=s[i:j]
k=d.index('} catch (Throwable t) {')
catch=d[k:]
assert 'signOut()' not in catch, 'FALLBACK GUARD FAILED: the catch still signs out'
assert 'catch (Throwable t) {' in d, 'FALLBACK GUARD FAILED: no catch'
pos=d[:k]
assert 'setPositiveButton' in pos and 'signOut();' in pos, 'FALLBACK GUARD FAILED: the confirm button no longer signs out'
print('FALLBACK GUARD OK: a dialog failure does nothing, the confirm button still signs out')
PYH
# ---- v258: قراءة موازية، وتوكن بيعرف إذا كان منتهي ----
grep -q 'installNow' /tmp/jsrc/Install.java || { echo 'INSTALL GUARD FAILED: no installNow' >&2; exit 1; }
grep -q 'hasVerified' /tmp/jsrc/Install.java || { echo 'INSTALL GUARD FAILED: no hasVerified' >&2; exit 1; }
grep -q 'setInstallReady' /tmp/jsrc/UpdateRow.java || { echo 'INSTALL GUARD FAILED: the row never shows تثبيت' >&2; exit 1; }
grep -q 'setConnectTimeout(4000)' /tmp/jsrc/UpdateRow.java || { echo 'TIMEOUT GUARD FAILED: the check still waits 10s per source' >&2; exit 1; }
grep -q 'pendingName = f.versionName' /tmp/jsrc/UpdateRow.java || { echo 'UPDATE GUARD FAILED: the version name is still never set' >&2; exit 1; }
grep -q 's.token()' /tmp/jsrc/LinkedRows.java || { echo 'SPEED GUARD FAILED: the expiry-aware token is not used' >&2; exit 1; }
grep -q 'AtomicInteger(3)' /tmp/jsrc/LinkedRows.java || { echo 'SPEED GUARD FAILED: the three reads are not counted' >&2; exit 1; }
grep -q 'accounts:lookup?key=' /tmp/jsrc/LinkedRows.java || { echo 'AUTH GUARD FAILED: no accounts:lookup' >&2; exit 1; }
grep -q 'providerUserInfo' /tmp/jsrc/LinkedRows.java || { echo 'AUTH GUARD FAILED: providerUserInfo not read' >&2; exit 1; }
grep -q '"google.com"' /tmp/jsrc/LinkedRows.java || { echo 'AUTH GUARD FAILED: google provider not checked' >&2; exit 1; }
grep -q '"github.com"' /tmp/jsrc/LinkedRows.java || { echo 'AUTH GUARD FAILED: github provider not checked' >&2; exit 1; }
grep -q 'screenName' /tmp/jsrc/LinkedRows.java || { echo 'AUTH GUARD FAILED: github screenName fallback missing' >&2; exit 1; }
grep -q 'Worker.INSTANCE.post("/phone/me"' /tmp/jsrc/LinkedRows.java || { echo 'PHONE GUARD FAILED: phone not read from the backend' >&2; exit 1; }
grep -q 'authKnown ? googleLinked' /tmp/jsrc/LinkedRows.java || { echo 'AUTH GUARD FAILED: the rows do not use the link state' >&2; exit 1; }
python3 - <<'PYM'
t=open('/tmp/jsrc/LinkedRows.java',encoding='utf-8').read()
i=t.index('private static void sync('); j=t.index('private static void refillUi(', i)
b=t[i:j]
# التلات قراءات بتبدأ مع بعض: تلات threads جوه sync
assert b.count('new Thread(new Runnable()') == 4, 'SPEED GUARD FAILED: expected a starter thread plus three readers'
# التليجرام أول واحد بيبدأ
assert b.index('/phone/me') < b.index('authLookup(act, s, tok)'), 'SPEED GUARD FAILED: telegram does not start first'
# الفشل مش بيمسح: مفيش truth من غير نجاح قراءة
assert b.count('anyOk.set(true)') == 3, 'SPEED GUARD FAILED: the success flags are missing'
assert 'getIdToken()' not in b, 'SPEED GUARD FAILED: sync still reads the raw pref token'
assert 'phoneTruth(act, ph)' in b and b.index('if (r != null)') < b.index('phoneTruth(act, ph)'), 'SPEED GUARD FAILED: phone applied outside the success branch'
# المستند مبياخدش قرار الربط
assert 'googleLinked = gl;' in b and 'githubLinked = gh;' in b, 'SPEED GUARD FAILED: link flags not set from Auth'
print('SPEED GUARD OK: expiry-aware token, three parallel reads, telegram first, clears only on a successful read')
PYM
# ---- v258 verifier guards: every injected call must pass a register of the right type ----
# ---- v258: the value comes from the stored record first, and is remembered on the device ----
grep -q 'Fs.INSTANCE.profile' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: the record is not read from Fs' >&2; exit 1; }
grep -q 'stored(c, "email")' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: the stored value is not read first' >&2; exit 1; }
grep -q 'remember(c, "email"' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: the value is not remembered on the device' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'cloverchat_linked' || { echo 'ROW GUARD FAILED: the prefs store is not in the dex' >&2; exit 1; }
grep -q '" (\\u2066"' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: the parentheses around the value are gone' >&2; exit 1; }
# ---- v258: identity written on sign-in, device store per account ----
! grep -q 'Ident.save' /tmp/jsrc/Handoff.java || { echo 'IDENT GUARD FAILED: sign-in writes an identity it cannot prove' >&2; exit 1; }
grep -q 'keyOf(c, key)' /tmp/jsrc/LinkedRows.java || { echo 'STORE GUARD FAILED: the device store is not keyed by account' >&2; exit 1; }
! grep -q 'Ident.email(c)' /tmp/jsrc/LinkedRows.java || { echo 'IDENT GUARD FAILED: the session token is used as a value source again' >&2; exit 1; }
# ---- v258: nothing of one account survives into another ----
grep -q 'public static void forget' /tmp/jsrc/LinkedRows.java || { echo 'ACCOUNT GUARD FAILED: no per-account clear' >&2; exit 1; }
grep -q 'LinkedRows.forget(c)' /tmp/jsrc/Logout.java || { echo 'ACCOUNT GUARD FAILED: sign-out does not clear the linked values' >&2; exit 1; }
grep -q 'public static void reset' /tmp/jsrc/LinkedRows.java || { echo 'ACCOUNT GUARD FAILED: no in-memory reset on account switch' >&2; exit 1; }
grep -q 'uidNow.equals(lastUid)' /tmp/jsrc/LinkedRows.java || { echo 'ACCOUNT GUARD FAILED: a changed account does not reset the row values' >&2; exit 1; }
# ---- v258: the version under the app name, on every screen with the header ----
for f in activity_chats activity_contacts activity_settings activity_profile; do
  grep -q 'id="@+id/verLine"' /tmp/apk/src/res/layout/$f.xml || { echo "VER GUARD FAILED: $f has no version line" >&2; exit 1; }
done
grep -q '<string name="app_version">5.38</string>' /tmp/apk/src/res/values/strings.xml || { echo 'VER GUARD FAILED: the version string does not match 5.38' >&2; exit 1; }
# ---- v258: the pinned block is gone from the conversation ----
! grep -q 'pinBlock' /tmp/apk/src/res/layout/activity_chat.xml || { echo 'PIN GUARD FAILED: the pinned container is back' >&2; exit 1; }
! grep -q 'Pin;->add' /tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali || { echo 'PIN GUARD FAILED: something still builds the pinned block' >&2; exit 1; }
grep -q '@id/msgsScroll' /tmp/apk/src/res/layout/activity_chat.xml || { echo 'PIN GUARD FAILED: the message list is gone' >&2; exit 1; }
grep -q 'peerName' /tmp/apk/src/res/layout/activity_chat.xml || { echo 'PIN GUARD FAILED: the peer header is gone' >&2; exit 1; }
grep -q 'setContentView(I)V' /tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali || { echo 'PIN GUARD FAILED: the conversation layout call is gone' >&2; exit 1; }
# ---- v258: only the chip unlinks, and Telegram asks like the others ----
grep -q 'if (linked) {' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: linked rows can be tapped again' >&2; exit 1; }
grep -q 'unlinkPhone(tgAct' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: the Telegram row does not run the named confirm' >&2; exit 1; }
grep -q 'متأكد إنك عايز تلغي ربط Telegram؟' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: the Telegram confirm is not the Google shape' >&2; exit 1; }
! grep -q 'Telegram (" + phone' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: the phone number is back in the sentence' >&2; exit 1; }
grep -q '/phone/unlink' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: the phone unlink call is gone' >&2; exit 1; }
# ---- v258: the linked block lives in settings now ----
grep -q 'linkedBoxSet' /tmp/apk/src/res/layout/activity_settings.xml || { echo 'LINKED GUARD FAILED: settings has no block' >&2; exit 1; }
grep -q 'LinkedRows.fill(this' /tmp/jsrc/SettingsActivity.java || { echo 'LINKED GUARD FAILED: settings never builds the rows' >&2; exit 1; }
grep -q 'id="@id/linkedBox" android:visibility="gone"' /tmp/apk/src/res/layout/activity_profile.xml || { echo 'LINKED GUARD FAILED: the profile block is still visible' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'fill' || { echo 'LINKED GUARD FAILED: LinkedRows.fill is not in the dex' >&2; exit 1; }
# ---- v258: the profile shows no account rows and clears the nav ----
grep -q 'renderLinked()V' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali || { echo 'PROFILE GUARD FAILED: renderLinked is gone' >&2; exit 1; }
awk '/\.method private final renderLinked\(\)V/{f=1} f&&/return-void/{print "ok"; exit}' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali | grep -q ok || { echo 'PROFILE GUARD FAILED: renderLinked still builds rows' >&2; exit 1; }
# ---- v258: linked accounts sit between app update and sign out ----
python3 - <<'PY2'
import re
s=open('/tmp/apk/src/res/layout/activity_settings.xml',encoding='utf-8').read()
u=s.index('@id/updBar'); l=s.index('linkedBoxSet'); o=s.index('@id/btnLogout')
assert u < l < o, 'LINKED GUARD FAILED: the block is not between the update row and sign out'
PY2
# ---- v258: the value line exists only for a linked account ----
grep -q 'if (linked) {' /tmp/jsrc/LinkedRows.java || { echo 'GITHUB GUARD FAILED: the value line is not gated on linked' >&2; exit 1; }
awk '/String raw = "";/{f=1} f&&/if \(linked\)/{print "ok"; exit}' /tmp/jsrc/LinkedRows.java | grep -q ok || { echo 'GITHUB GUARD FAILED: an unlinked row can still show a login' >&2; exit 1; }
# ---- v258 rows guards: visible unlink chip, long press kept, values never silently dropped ----
grep -q 'u2705' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: the check emoji is gone' >&2; exit 1; }
grep -q 'box.setOnClickListener' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: the row is not the button' >&2; exit 1; }
! grep -q 'addView(makeChip' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: a chip is still added to a row' >&2; exit 1; }
grep -q 'fetching = false' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: a failed fetch still blocks every retry' >&2; exit 1; }
grep -q 'postDelayed' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: no retry when the value is missing' >&2; exit 1; }
grep -q 'e.length() > 0' /tmp/jsrc/LinkedRows.java || { echo 'ROW GUARD FAILED: an empty value can overwrite a good one' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'unlink' || { echo 'ROW GUARD FAILED: LinkedRows.unlink not in the dex' >&2; exit 1; }
# ---- v258 switch guards ----
for f in sw_track sw_thumb; do [ -f /tmp/apk/src/res/drawable/$f.xml ] || { echo "SWITCH GUARD FAILED: $f missing" >&2; exit 1; }; done
grep -c 'android:track="@drawable/sw_track"' /tmp/apk/src/res/layout/activity_settings.xml | grep -qx 2 || { echo 'SWITCH GUARD FAILED: not both switches are styled' >&2; exit 1; }
grep -q 'android:switchMinWidth="60.0dip"' /tmp/apk/src/res/layout/activity_settings.xml || { echo 'SWITCH GUARD FAILED: no minimum width on the switch' >&2; exit 1; }
# ---- v258 dialog-font guards: no stock show() left, every dialog gets the app font ----
LEFT=$(grep -rl 'AlertDialog\$Builder;->show()Landroid/app/AlertDialog;' /tmp/apk/src/smali/com/alamchat/app/ 2>/dev/null | wc -l)
[ "$LEFT" = "0" ] || { echo "DIALOG GUARD FAILED: $LEFT file(s) still call the stock show()" >&2; exit 1; }
CALLS=$(grep -rc 'Lcom/alamchat/app/Dlg;->' /tmp/apk/src/smali/com/alamchat/app/ 2>/dev/null | awk -F: '{s+=$2} END {print s+0}')
[ "$CALLS" = "8" ] || { echo "DIALOG GUARD FAILED: expected 8 dialog hook sites, found $CALLS" >&2; exit 1; }
grep -q 'Dlg;->fix(Landroid/app/Dialog;)V' /tmp/apk/src/smali/com/alamchat/app/UserCard.smali || { echo 'DIALOG GUARD FAILED: UserCard not hooked' >&2; exit 1; }
grep -q 'Dlg;->fix(Landroid/app/Dialog;)V' /tmp/apk/src/smali/com/alamchat/app/AccountSheet.smali || { echo 'DIALOG GUARD FAILED: AccountSheet not hooked' >&2; exit 1; }
for f in Accounts Fail LinkedRows Ladder; do grep -q 'Dlg\.\(show\|fix\)' /tmp/jsrc/$f.java || { echo "DIALOG GUARD FAILED: $f does not route its dialog through Dlg" >&2; exit 1; }; done

python3 /tmp/regcheck.py /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali /tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali /tmp/apk/src/smali/com/alamchat/app/MsgBodyKt.smali || { echo 'VERIFY GUARD FAILED: an injected call passes the wrong register type' >&2; exit 1; }
grep -q 'decorate(Landroid/view/View;)V' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali || { echo 'VERIFY GUARD FAILED: ghostRow does not pass a View' >&2; exit 1; }
grep -q 'decorate(Landroid/widget/TextView;)V' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali && { echo 'VERIFY GUARD FAILED: the TextView-typed call is back' >&2; exit 1; }

# ---- v258 accounts-row guards ----
grep -q 'LinkedRows;->decorate' /tmp/apk/src/smali/com/alamchat/app/ProfileActivity.smali || { echo 'ROWS GUARD FAILED: the profile rows are not decorated' >&2; exit 1; }
for f in ic_google ic_github ic_telegram ic_check_green; do [ -f /tmp/apk/src/res/drawable/$f.xml ] || { echo "ROWS GUARD FAILED: $f missing" >&2; exit 1; }; done
grep -q 'android:text="\u062a\u0644\u062c\u0631\u0627\u0645"' /tmp/apk/src/res/layout/activity_profile.xml && { echo 'ROWS GUARD FAILED: the stray telegram heading is still there' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'LinkedRows' || { echo 'ROWS GUARD FAILED: LinkedRows is not in the dex' >&2; exit 1; }

# ---- v258 font guards ----
grep -rq 'setTypeface(null' /tmp/jsrc/*.java && { echo 'FONT GUARD FAILED: a null-typeface call is still in the java' >&2; exit 1; }
grep -q 'name="android:fontFamily">@font/tajawal_regular' /tmp/apk/src/res/values/styles.xml || { echo 'FONT GUARD FAILED: the app theme has no default Tajawal family' >&2; exit 1; }
grep -q 'Faces;->style' /tmp/apk/src/smali/com/alamchat/app/MsgBodyKt.smali || { echo 'FONT GUARD FAILED: MsgBody still resets to the system font' >&2; exit 1; }
grep -q 'Faces;->style' /tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali || { echo 'FONT GUARD FAILED: ChatActivity still resets to the system font' >&2; exit 1; }
grep -q 'Faces.bold' /tmp/jsrc/Accounts.java || { echo 'FONT GUARD FAILED: the accounts rows still reset to the system font' >&2; exit 1; }
strings /tmp/jout/classes2.dex | grep -q 'Faces' || { echo 'FONT GUARD FAILED: Faces is not in the dex' >&2; exit 1; }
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

# ---- v258 guards ----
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

# ---- v258 guards: the profile is back to v179, notifications row added ----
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

# ---- v258 guards: contacts resolves the same thread key as the chat list ----

# ---- v258 guards ----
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
grep -q 'const/16 v0, 0x102' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'WHATSNEW GUARD FAILED: not bumped to 258' >&2; exit 1; }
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
grep -q 'android:id="@id/navProfileLabel" android:textSize="@dimen/nav_label"' /tmp/apk/src/res/layout/activity_chats.xml || { echo "LAYOUT GUARD FAILED: nav label does not use the breakpoint dimen" >&2; exit 1; }
grep -q 'android:minWidth="18.0dip" android:layout_width="18.0dip" android:layout_height="18.0dip"' /tmp/apk/src/res/layout/activity_chats.xml || { echo "LAYOUT GUARD FAILED: the badge is not a fixed 18dp circle" >&2; exit 1; }
for f in activity_chats activity_contacts activity_settings activity_profile; do grep -q 'android:id="@id/meLine" android:visibility="gone" android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_marginTop="2.0dip" android:text=""' /tmp/apk/src/res/layout/$f.xml || { echo "HEADER GUARD FAILED: meLine is not an empty gone line in $f (it must stay bound, it is read in onCreate)" >&2; exit 1; }; done
grep -q 'android:maxLines="2" android:ellipsize="end"' /tmp/apk/src/res/layout/activity_chats.xml || { echo "LAYOUT GUARD FAILED: labels cannot wrap and are not ellipsized" >&2; exit 1; }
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
java -jar apktool.jar b -f -o out258.apk src 2>&1 | tail -2
rm -f work258.apk
cp out258.apk work258.apk
cd /tmp/jout
zip -X -q /tmp/apk/work258.apk classes2.dex
rm -rf /tmp/chk258 && mkdir -p /tmp/chk258 && cd /tmp/chk258 && unzip -o -q /tmp/apk/work258.apk classes.dex classes2.dex
strings classes2.dex | grep -q "noAnswer" || { echo "APK GUARD FAILED: ChatCache missing from classes2.dex in apk" >&2; exit 1; }
strings classes.dex | grep -q "receiptWrite" || { echo "APK GUARD FAILED: receiptWrite missing from classes.dex" >&2; exit 1; }
bt=/tmp/apk/bt/android-14
$bt/zipalign -f -p 4 /tmp/apk/work258.apk /tmp/apk/aligned258.apk
$bt/apksigner sign --ks /downloads/CloverChat-signing-25d3b6bc.keystore --ks-pass pass:android \
  --key-pass pass:android --ks-key-alias androiddebugkey --out /tmp/apk/CloverChat-v258.apk /tmp/apk/aligned258.apk
$bt/apksigner verify --print-certs /tmp/apk/CloverChat-v258.apk | head -3
$bt/aapt2 dump badging /tmp/apk/CloverChat-v258.apk 2>/dev/null | head -1
BADGE=$($bt/aapt2 dump badging /tmp/apk/CloverChat-v258.apk 2>/dev/null | head -1)
echo "$BADGE" | grep -q "versionCode='258'" || { echo "VERSION GUARD FAILED: versionCode is not 258 -> $BADGE" >&2; exit 1; }
echo "$BADGE" | grep -q "versionName='5.38'" || { echo "VERSION GUARD FAILED: versionName is not 5.38 -> $BADGE" >&2; exit 1; }
md5sum /tmp/apk/CloverChat-v258.apk
ls -la /tmp/apk/CloverChat-v258.apk

# ---- v258 post-build verification on the decoded apk ----
rm -rf /tmp/v258chk && mkdir -p /tmp/v258chk && cd /tmp/v258chk
unzip -o -q /tmp/apk/CloverChat-v258.apk classes.dex classes2.dex
strings classes2.dex | grep -q 'afterCancel' || { echo 'POSTBUILD FAILED: afterCancel not in classes2.dex' >&2; exit 1; }
strings classes2.dex | grep -q 'navDot' || { echo 'POSTBUILD FAILED: the dot is not in classes2.dex' >&2; exit 1; }
cd /tmp && rm -rf /tmp/v258d && java -jar /tmp/apk/apktool.jar d -f -o /tmp/v258d /tmp/apk/CloverChat-v258.apk >/dev/null 2>&1
python3 - <<'PYG3'
txt=open('/tmp/v258d/smali/com/alamchat/app/ChatsActivity.smali',encoding='utf-8').read()
i=txt.index('.method private final specialRow('); j=txt.index('.end method',i)
body=txt[i:j]
assert body.count('Marks;->apply')==1, 'POSTBUILD FAILED: not exactly one Marks.apply in the shipped specialRow'
assert 'loadOr' not in body, 'POSTBUILD FAILED: the old avatar load is in the shipped specialRow'
print('specialRow in the shipped dex calls Marks.apply once')
PYG3

python3 - <<'PYG6'
a=open('/tmp/v258d/smali/com/alamchat/app/ProfileActivity.smali',encoding='utf-8').read()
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
strings /tmp/v258chk/classes2.dex | grep -q 'NotifRow' || { echo 'POSTBUILD FAILED: NotifRow not in classes2.dex' >&2; exit 1; }
strings /tmp/v258chk/classes2.dex | grep -q 'ProfileHide' && { echo 'POSTBUILD FAILED: ProfileHide still in classes2.dex' >&2; exit 1; }

python3 - <<'PYG4'
import re,glob
pub=open('/tmp/v258d/res/values/public.xml',encoding='utf-8').read()
built={}
for t,name,val in re.findall(r'<public type="([^"]+)" name="([^"]+)" id="(0x[0-9a-f]+)"',pub):
    built[int(val,16)]=(t,name)
bad=[]; n=0
for d in ('smali','smali_classes2'):
    for f in glob.glob('/tmp/v258d/%s/**/*.smali'%d, recursive=True):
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

strings /tmp/v258chk/classes2.dex | grep -q 'PeerOpen' || { echo 'POSTBUILD FAILED: PeerOpen not in classes2.dex' >&2; exit 1; }
python3 - <<'PYG8'
a=open('/tmp/v258d/smali/com/alamchat/app/ContactsActivity.smali',encoding='utf-8').read()
i=a.index('.method private static final render$lambda$6('); j=a.index('.end method', i)
assert 'PeerOpen;->open' in a[i:j], 'POSTBUILD FAILED: the shipped contacts click does not use PeerOpen'
print('shipped contacts click uses PeerOpen')
PYG8

python3 - <<'PYGA'
t=open('/tmp/v258d/smali/com/alamchat/app/ProfileActivity.smali',encoding='utf-8').read()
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
for f in glob.glob('/tmp/v258d/smali*/com/alamchat/app/*.smali'):
    txt=open(f,encoding='utf-8',errors='ignore').read()
    if 'Accounts;->choose' in txt:
        n=f.rsplit('/',1)[-1]
        (inside if n.startswith('Accounts') else hits).append(n)
assert hits==[], 'POSTBUILD FAILED: the sheet is still reachable from %s' % hits
print('sheet: no caller outside the Accounts class itself (%d internal refs)' % len(inside))
# ولا findViewById للصف اللي شلناه من الإعدادات
import glob as _g
_c=_g.glob('/tmp/v258d/smali*/com/alamchat/app/SettingsActivity.smali')[0]
s=open(_c,encoding='utf-8').read()
assert 'Accounts;->choose' not in s, 'POSTBUILD FAILED: settings still opens the sheet'
assert 'btnLogout' in s, 'POSTBUILD FAILED: settings lost logout'
print('shipped: no Accounts.choose anywhere, settings keeps logout')
PYGB

strings /tmp/v258chk/classes2.dex | grep -q 'probe' || { echo 'POSTBUILD FAILED: the after-switch check is not in the shipped dex' >&2; exit 1; }

strings /tmp/v258chk/classes2.dex | grep -q 'TRIED' || { echo 'POSTBUILD FAILED: the nonce dedupe is not in the shipped dex' >&2; exit 1; }

strings /tmp/v258chk/classes2.dex | grep -q 'NavAvatar' || { echo 'POSTBUILD FAILED: NavAvatar not in classes2.dex' >&2; exit 1; }
python3 - <<'PYGN'
import glob
hits=[f for f in glob.glob('/tmp/v258d/smali*/com/alamchat/app/Nav.smali') if 'NavAvatar;->fill' in open(f,encoding='utf-8').read()]
assert hits, 'POSTBUILD FAILED: the shipped Nav does not call NavAvatar.fill'
lay=open('/tmp/v258d/res/layout/activity_chats.xml',encoding='utf-8').read()
import re
i=lay.index('@drawable/header_ring')
block=lay[max(0,i-249):i+400]
assert 'android:layout_marginEnd="18.0dip"' in block, 'POSTBUILD FAILED: the shipped header has no ring gap'
assert 'android:layout_width="40.0dip"' in block, 'POSTBUILD FAILED: the ring box changed size'
print('shipped: nav avatar photo path + header ring gap')
PYGN

python3 - <<'PYGT'
import glob,re
f=glob.glob('/tmp/v258d/smali*/com/alamchat/app/ChatActivity$connectStream$1.smali')
assert f, 'POSTBUILD FAILED: the shipped listener class is missing'
t=open(f[0],encoding='utf-8').read()
assert 'access$getMessages$p' in t, 'POSTBUILD FAILED: no message-list check in the shipped listener'
i=t.index('access$getMessages$p'); j=t.index('isEmpty()Z', i)
assert j>i, 'POSTBUILD FAILED: the check does not test emptiness'
print('shipped: the toast is gated on an empty message list')
PYGT

python3 - <<'PYGS'
import glob
f=glob.glob('/tmp/v258d/smali*/com/alamchat/app/ChatsActivity.smali')[0]
t=open(f,encoding='utf-8').read()
i=t.index('.method protected onResume()V'); j=t.index('.end method',i)
assert 'SearchFocus;->quiet' in t[i:j], 'POSTBUILD FAILED: onResume does not clear the search focus'
print('shipped: chats onResume clears the search focus')
PYGS

python3 - <<'PYGF'
import glob
f=glob.glob('/tmp/v258d/smali*/com/alamchat/app/ChatActivity$connectStream$1.smali')[0]
t=open(f,encoding='utf-8').read()
assert 'access$getMessages$p' in t and 'hasWindowFocus' in t, 'POSTBUILD FAILED: the toast guards are not both in the shipped listener'
print('shipped: toast needs an empty chat AND the chat screen in front')
PYGF

python3 - <<'PYGR'
import glob
f=glob.glob('/tmp/v258d/smali*/com/alamchat/app/ChatsActivity.smali')[0]
t=open(f,encoding='utf-8').read()
i=t.index('.method private final renderList()V'); j=t.index('.end method',i)
b=t[i:j]
assert 'getUid()Ljava/lang/String;' not in b or 'areEqual' in b, 'POSTBUILD FAILED: unexpected renderList shape'
print('shipped renderList:', 'skip removed' if 'محادثة مع نفسك' in b else 'CHECK')
PYGR

python3 - <<'PYGB2'
import glob
f=glob.glob('/tmp/v258d/smali*/com/alamchat/app/ChatActivity$connectStream$1$1.smali')[0]
t=open(f,encoding='utf-8').read()
i=t.index('.method public final invoke()V'); j=t.index('.end method',i)
body=t[i:j].split('\n')
first=[l.strip() for l in body if l.strip() and not l.strip().startswith('.')]
assert first[0]=='return-void', 'POSTBUILD FAILED: the poll toast is still reachable: %s' % first[:3]
c=glob.glob('/tmp/v258d/smali*/com/alamchat/app/ChatActivity.smali')[0]
ct=open(c,encoding='utf-8').read()
assert 'BioLine;->fill' in ct, 'POSTBUILD FAILED: BioLine.fill missing from the shipped chat screen'
print('shipped: no poll toast, chat header fills the bio')
PYGB2

python3 - <<'PYGZ'
import glob
f=glob.glob('/tmp/v258d/smali*/com/alamchat/app/ChatsActivity.smali')[0]
t=open(f,encoding='utf-8').read()
i=t.index('.method protected onResume()V'); j=t.index('.end method',i)
assert 'SessionGuard;->check' in t[i:j], 'POSTBUILD FAILED: the session guard is not in onResume'
h=glob.glob('/tmp/v258d/smali*/com/alamchat/app/Handoff.smali')[0]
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
# ---- v258: download speed ----
grep -q 's.version >= g.version' /tmp/jsrc/UpdateRow.java || { echo 'SPEED GUARD FAILED: the site manifest is not preferred' >&2; exit 1; }
grep -q 'byte\[\] buf = new byte\[65536\];' /tmp/jsrc/Install.java || { echo 'SPEED GUARD FAILED: the read buffer is still 8KB' >&2; exit 1; }
grep -q 'elapsedRealtime' /tmp/jsrc/Install.java || { echo 'SPEED GUARD FAILED: the throttle clock is gone' >&2; exit 1; }
grep -q 'lastPost >= 250L' /tmp/jsrc/Install.java || { echo 'SPEED GUARD FAILED: the 250ms throttle changed' >&2; exit 1; }
grep -q 'if (cancelled)' /tmp/jsrc/Install.java || { echo 'SPEED GUARD FAILED: cancel path gone' >&2; exit 1; }
grep -q 'md5' /tmp/jsrc/Install.java || { echo 'SPEED GUARD FAILED: the md5 check is gone' >&2; exit 1; }
# ---- v258: nav avatar photo + header ring gap ----
grep -q 'NavAvatar.fill((TextView) av, photo(act), initial(act))' /tmp/jsrc/Nav.java || { echo 'AVATAR GUARD FAILED: the nav avatar is still letter-only' >&2; exit 1; }
grep -q 'optString("photo", "")' /tmp/jsrc/Nav.java || { echo 'AVATAR GUARD FAILED: no photo source' >&2; exit 1; }
grep -q 'class Circle extends Drawable' /tmp/jsrc/NavAvatar.java || { echo 'AVATAR GUARD FAILED: no circular drawable' >&2; exit 1; }
grep -q 'if (got == null)' /tmp/jsrc/NavAvatar.java || { echo 'AVATAR GUARD FAILED: no failure fallback to the letter' >&2; exit 1; }
for f in activity_chats activity_contacts activity_settings activity_profile; do
  grep -q 'android:background="@drawable/header_ring" android:layout_width' /tmp/apk/src/res/layout/$f.xml || true
  grep -q 'layout_marginEnd="18.0dip" android:background="@drawable/header_ring"' /tmp/apk/src/res/layout/$f.xml || { echo "HEADER GUARD FAILED: $f has no gap between the ring and the title" >&2; exit 1; }
done
# ---- v258: the fetch-failure toast only when nothing loaded ----
grep -q 'access$getMessages$p' "/tmp/apk/src/smali/com/alamchat/app/ChatActivity\$connectStream\$1.smali" || { echo 'TOAST GUARD FAILED: no message-list check before the toast' >&2; exit 1; }
grep -q 'SearchFocus;->quiet' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'KEYBOARD GUARD FAILED: the chats screen does not clear the search focus on resume' >&2; exit 1; }
grep -q 'hideSoftInputFromWindow' /tmp/jsrc/SearchFocus.java || { echo 'KEYBOARD GUARD FAILED: the keyboard is not hidden' >&2; exit 1; }
grep -q 'hasWindowFocus' "/tmp/apk/src/smali/com/alamchat/app/ChatActivity\$connectStream\$1.smali" || { echo 'TOAST GUARD FAILED: no window-focus check before the toast' >&2; exit 1; }
grep -q 'محادثة مع نفسك' /tmp/apk/src/smali/com/alamchat/app/ChatsActivity.smali || { echo 'ROW GUARD FAILED: the self-conversation skip is still there' >&2; exit 1; }
grep -q 'BioLine;->fill' /tmp/apk/src/smali/com/alamchat/app/ChatActivity.smali || { echo 'BIO GUARD FAILED: the chat header does not fill the bio' >&2; exit 1; }
grep -q 'return-void' "/tmp/apk/src/smali/com/alamchat/app/ChatActivity\$connectStream\$1\$1.smali" || { echo 'TOAST GUARD FAILED: the toast is not silenced' >&2; exit 1; }
# ---- v258: bottom bar numbers ----
for f in activity_chats activity_contacts activity_settings activity_profile; do
  grep -q 'textSize="@dimen/nav_label"' /tmp/apk/src/res/layout/$f.xml || { echo "TAB GUARD FAILED: $f label does not use the breakpoint dimen" >&2; exit 1; }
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
# ---- v258: no empty session ----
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
grep -q 'مش هيتثبّت' /tmp/jsrc/Install.java && { echo 'REVERT GUARD FAILED: the version pre-check is still there' >&2; exit 1; }
grep -q 'MediaStore' /tmp/jsrc/Install.java /tmp/jsrc/UpdateRow.java && { echo 'REVERT GUARD FAILED: the mediastore path is still wired' >&2; exit 1; }
[ -f /tmp/jout/cls/com/alamchat/app/Ladder.class ] && { echo 'REVERT GUARD FAILED: the ladder is still compiled in' >&2; exit 1; }
grep -q 'a.startActivity(i);' /tmp/jsrc/Install.java || { echo 'REVERT GUARD FAILED: the installer is not opened after the download' >&2; exit 1; }
grep -q 'static void resetButton(Activity a, TextView btn)' /tmp/jsrc/UpdateRow.java || { echo 'REVERT GUARD FAILED: the button can stay on cancel' >&2; exit 1; }
grep -q 'btn.setText("تحديث");' /tmp/jsrc/UpdateRow.java || { echo 'REVERT GUARD FAILED: no single stable label' >&2; exit 1; }
grep -q 'btn.setText("تثبيت ' /tmp/jsrc/UpdateRow.java && { echo 'REVERT GUARD FAILED: the label still flaps to install' >&2; exit 1; }
grep -q ':diag_ok' /tmp/apk/src/smali/com/alamchat/app/FsPoller.smali || { echo 'QUIET GUARD FAILED: a single dropped request still speaks to the user' >&2; exit 1; }
grep -q 'static volatile String lastRaw' /tmp/jsrc/Fail.java || { echo 'QUIET GUARD FAILED: the raw diagnostic is not kept for copying' >&2; exit 1; }
grep -q 'setPositiveButton("جرّب تاني"' /tmp/jsrc/Fail.java || { echo 'QUIET GUARD FAILED: no retry button' >&2; exit 1; }
grep -q 'http.keepAlive' /tmp/jsrc/Nav.java || { echo 'NET GUARD FAILED: stale pooled sockets are reused again' >&2; exit 1; }
grep -q 'versionName' /tmp/apk/src/apktool.yml || { echo 'VERSION GUARD FAILED: no versionName' >&2; exit 1; }
grep -q 'nav_shell' /tmp/apk/src/res/layout/activity_chats.xml || { echo 'NAV GUARD FAILED: no rounded shell on the chats nav' >&2; exit 1; }
for L in activity_chats activity_contacts activity_settings activity_profile; do
  grep -q 'android:layout_height="76.0dip"' /tmp/apk/src/res/layout/$L.xml || { echo "NAV GUARD FAILED: $L nav not taller" >&2; exit 1; }
  grep -q 'android:textSize="11.0sp"' /tmp/apk/src/res/layout/$L.xml || { echo "NAV GUARD FAILED: $L labels not bigger" >&2; exit 1; }
done
grep -q 'nav_capsule' /tmp/jsrc/Nav.java || { echo 'NAV GUARD FAILED: the active tab has no capsule' >&2; exit 1; }
[ -f /tmp/apk/src/res/drawable/nav_shell.xml ] && [ -f /tmp/apk/src/res/drawable/nav_capsule.xml ] || { echo 'NAV GUARD FAILED: drawables missing' >&2; exit 1; }
grep -q '@dimen/nav_label' /tmp/apk/src/res/layout/activity_chats.xml || { echo 'FIT GUARD FAILED: labels do not use the breakpoint dimen' >&2; exit 1; }
grep -q 'name="nav_label">9.5dip' /tmp/apk/src/res/values/dimens.xml || { echo 'FIT GUARD FAILED: no 10dip default' >&2; exit 1; }
grep -q 'name="nav_label">11.0dip' /tmp/apk/src/res/values-sw360dp/dimens.xml || { echo 'FIT GUARD FAILED: no 11dip at 360dp' >&2; exit 1; }
grep -q 'android:maxLines="2"' /tmp/apk/src/res/layout/activity_chats.xml || { echo 'FIT GUARD FAILED: labels cannot wrap' >&2; exit 1; }
grep -q 'Background;->action' /tmp/apk/src/smali/com/alamchat/app/KeepAliveService.smali || { echo 'SVC GUARD FAILED: the notification has no stop action' >&2; exit 1; }
grep -q 'Background;->allowed' '/tmp/apk/src/smali/com/alamchat/app/KeepAliveService$Companion.smali' || { echo 'SVC GUARD FAILED: the service can restart after the user stopped it' >&2; exit 1; }
grep -q 'swBackground' /tmp/apk/src/res/layout/activity_settings.xml || { echo 'SVC GUARD FAILED: no switch in settings' >&2; exit 1; }
grep -q 'ServiceToggle.bind(this)' /tmp/jsrc/SettingsActivity.java || { echo 'SVC GUARD FAILED: the switch is not bound' >&2; exit 1; }
grep -q 'Background\$StopReceiver' /tmp/apk/src/AndroidManifest.xml || { echo 'SVC GUARD FAILED: the stop receiver is not registered' >&2; exit 1; }
grep -q 'name="nav_label">9.5dip' /tmp/apk/src/res/values/dimens.xml || { echo 'FIT GUARD FAILED: nav label is not fixed in dip' >&2; exit 1; }
grep -q 'android:textAlignment="gravity" android:gravity="right"' /tmp/apk/src/res/layout/row_contact.xml || { echo 'RTL GUARD FAILED: the contact row text is not pinned right' >&2; exit 1; }
grep -q 'android:textAlignment="gravity" android:textDirection="rtl" android:gravity="right"' /tmp/apk/src/res/layout/row_chat.xml || { echo 'RTL GUARD FAILED: the chat row text is not pinned right' >&2; exit 1; }

python3 /tmp/changed_since.py /tmp/v215d /tmp/v258d

# ---- v258 post-build: no view can fall back to Roboto ----
python3 - <<'PYF'
import re,glob
pat=re.compile(r'invoke-virtual \{([^}]*)\}, Landroid/widget/TextView;->setTypeface\(Landroid/graphics/Typeface;I\)V')
bad=[]
for f in glob.glob('/tmp/v258d/smali*/com/alamchat/app/*.smali'):
    lines=open(f,encoding='utf-8',errors='ignore').read().split('\n')
    for i,l in enumerate(lines):
        m=pat.search(l)
        if not m: continue
        regs=[r.strip() for r in m.group(1).split(',')]
        ctx='\n'.join(lines[max(0,i-6):i])
        if re.search(r'const/4 %s, 0x0'%re.escape(regs[1]), ctx): bad.append((f,i+1))
assert not bad, 'POSTBUILD FAILED: a shipped view still sets a null typeface: %s' % bad
styles=open('/tmp/v258d/res/values/styles.xml',encoding='utf-8').read()
assert 'name="android:fontFamily">@font/tajawal_regular' in styles, 'POSTBUILD FAILED: the shipped app theme has no Tajawal family'
assert 'CloverChatDialog.Text' in styles, 'POSTBUILD FAILED: the dialog text appearances are not in the shipped build'
print('shipped build: no null typeface anywhere, theme and dialogs use Tajawal')
PYF

# ---- v258 post-build: the shipped app carries the accounts redesign ----
python3 - <<'PYR'
import glob,os
d='/tmp/v258d'
for f in ('ic_google','ic_github','ic_telegram','ic_check_green'):
    assert os.path.exists(d+'/res/drawable/'+f+'.xml'), 'POSTBUILD FAILED: %s missing from the shipped apk' % f
lay=open(d+'/res/layout/activity_profile.xml',encoding='utf-8').read()
assert '\u062a\u0644\u062c\u0631\u0627\u0645' not in lay, 'POSTBUILD FAILED: the stray heading shipped'
prof=open(d+'/smali/com/alamchat/app/ProfileActivity.smali',encoding='utf-8').read()
assert 'LinkedRows;->decorate' in prof, 'POSTBUILD FAILED: the shipped profile does not decorate its rows'
print('shipped build: three brand icons, no stray heading, rows decorated')
PYR

# ---- v258 post-build: the shipped dex passes the same type check and d8 verification ----
rm -rf /tmp/v258chk && mkdir -p /tmp/v258chk && cd /tmp/v258chk && unzip -o -q /tmp/apk/CloverChat-v258.apk classes.dex classes2.dex
mkdir -p /tmp/v258chk/out && java -cp /tmp/apk/bt/android-14/lib/d8.jar com.android.tools.r8.D8 --min-api 21 --release --lib /tmp/apk/p34/android-34/android.jar --output /tmp/v258chk/out /tmp/v258chk/classes2.dex 2>&1 | tee /tmp/v258chk/d8.log | tail -3
grep -qi '^Error\|Verification error' /tmp/v258chk/d8.log && { echo 'POSTBUILD FAILED: d8 rejected the shipped classes2.dex' >&2; cat /tmp/v258chk/d8.log >&2; exit 1; }
python3 /tmp/regcheck.py /tmp/v258d/smali/com/alamchat/app/ProfileActivity.smali /tmp/v258d/smali/com/alamchat/app/ChatActivity.smali /tmp/v258d/smali/com/alamchat/app/MsgBodyKt.smali || { echo 'POSTBUILD FAILED: shipped call sites do not type-check' >&2; exit 1; }
echo 'shipped dex: injected calls type-check and d8 accepts the dex'
