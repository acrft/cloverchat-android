## v321 (6.01) - 21 Dec 2026 - offline is quiet
- Cause of the English box over the list: Flow.task's failure callback (Flow$task$1$1) toasted the raw exception message, and UiKt.bg's failure callback (UiKt$bg$1$2) did the same. Neither is a dialog; guarding Fail.showDialog changed nothing because the box is a toast from these two.
- Fix: both callbacks now return silently for resolve-host, failed-to-connect, timeout and unreachable messages, and still show the Arabic fallback for anything else. The "مفيش نت دلوقتي" banner is the only thing that shows offline.
- Verified: offline cold start on the harness with chats.json seeded with his 9 real chat rows - the list paints them, no English box anywhere in the capture, header 6.01.
- What I did NOT verify: names for peers whose profile is not in the people store (the seeded run shows "مستخدم" because no profiles were seeded); his own device.

## v320 (6.00) - 21 Dec 2026 - the list is stored, the installer works, the maps are locked
- Installer: Install.smali only starts the install intent when queryIntentActivities returns an installer, and the manifest's <queries> block never declared the package-archive intent, so on Android 11+ package visibility hid it, the list came back empty and startActivity was never called - tapping تثبيت did nothing. Fixed by declaring the VIEW/package-archive intent and the three installer packages in <queries>.
- List store: BackgroundSync called Cache.saveChats with an empty node and overwrote a good chats.json with "{}" (seen on device: a 1274-byte file replaced by 2 bytes). Cache.saveChats now refuses to write an empty node. The list writes what it renders (renderList -> persistChats) and hydrates from chats.json on open.
- ConcurrentModificationException from his phone: the message map was mutated from the poller thread in onMessageEvent without its monitor while the renderer and persistThread iterate it under that monitor. Every mutation now goes through ccClearMessages/ccPutMessage/ccRemoveMessage, which hold the map's monitor.
- time field: chat docs store "time" as a string ("1797406219266"); three sites read it with optLong and got 0. They now use FsKt.messageTime, which handles a string or a number.
- Crash handler: CrashReport now appends the stack to files/crash.txt and logs it under CCCRASH.
- Verified on the harness (seeded reader session, no DMs of his own): chats.json seeded with his 9 real chat rows (same shape as Firestore) survives a cold start, is not overwritten, and the list paints those rows with wifi and data off. Header shows 6.00.
- What I did NOT verify: his crash is fixed - I could not reproduce a CME on the harness, so the fix is by inspection of the two paths that iterate those maps; his own DMs and names on his account; the installer end to end on a real device (no installer flow on the emulator image).

## v319 (5.99) - 21 Dec 2026 - the room opens from the device, offline
- Cause: ChatActivity.persistThread (which writes files/cache/<uid>/threads/<chatId>.json) was only called from the activity's flush, and flush runs on open and resume - at both moments the messages map is still empty, and nothing called it again when messages arrived. So the thread file was never written: the device store held people/ and nothing else, and an offline cold start painted an empty room. Second half: FsPoller's full pass emitted an empty snapshot when its query came back empty (which is what happens with no network), and the activity treats that as "replace the whole thread", so it cleared whatever had just been hydrated.
- Fix: persistThread is called at the end of addBubble, throttled to at most one write every 3 seconds, so the thread file follows the messages as they arrive; and fullPass returns without emitting anything when the pass came back empty, so an offline pass can never empty the store's view.
- Verified on the harness with wifi and mobile data off, after a normal online session, the app force-stopped and reopened: the public room paints its messages from the device store (thread file read back with 100 messages) - bubbles, names, times, the ٩ أبريل and ١٠ ابريل separators. No spinner.
- Verified on the built APK: versionCode 319 / versionName 5.99, app_version 5.99, signed with the app key (SHA-1 4D:53:F9:...).
- What I did NOT verify: the chat list's own store - offline it is still painted from Firestore's cache, and files/cache/<uid>/chats.json is still empty, so the list is not yet "stored like WhatsApp"; one-to-one threads; his device.

## v318 (5.98) - 21 Dec 2026 - the older rows stay in the list
- Cause, named exactly: FsPoller.fullPass deleted every stored message it did not see in the pass it was running. Only the first pass of each chat asks for the whole thread; every later pass asks only for messages newer than the newest already seen, so every message already stored looked missing, and the code removed it from the messages map and from the view (the date pills stayed because they carry no key). The viewport ended up holding pills only.
- Fix, one change in FsPoller: incremental passes only add and update; they no longer emit deletes. The periodic full pass still replaces the whole snapshot, so a message that is really deleted still disappears. No change to the queries, the bubbles, the layout, the styles or the chat list screen.
- Verified on the real room in the emulator harness, signed in as a normal user: the room draws real bubbles (name, text, reply quote, photo, time) instead of bare date pills; scrolled to the top it shows the first messages of the room (٩ أبريل ٢٠٢٦ pill, Mysticlad "احلا مسا", ١٠ ابريل messages, then the ٨ مايو ٢٠٢٦ pill); the chat list opens with its rows and no spinner.
- Verified on the built APK: versionCode 318 / versionName 5.98, signed with the app key (SHA-1 4D:53:F9:...), md5 recorded with the release.
- What I did NOT verify: a device run on Alam's phone; airplane-mode start with an empty store; ordinary one-to-one threads deeper than their newest 100 messages (still the later build).

## v317 (5.97) - 20 Dec 2026 - a chat loads back to its first message
- Cause of the truncation, named exactly: ChatActivity.connectStream builds the thread poller with limit 100 (0x64), and FsPoller's first pass asks Firestore for the newest `limit` messages (orderBy time DESCENDING, limit 100). Nothing ever asked for anything older, so the room stopped at its 100th newest message. In the public room that 100th message is 2026-07-04 09:09 UTC, which is the 3-4 July wall he saw. The room itself holds 124 messages and starts on 9 April.
- Fix: FsPoller.loadHistory (new, static). It walks the collection forward from time 0 in pages of `limit` (Fs.query with since + ASCENDING, the same call the poller already makes), appends every page, and stops when a page comes back shorter than `limit` or empty. Bounded at 100 pages so a bad response can never spin. The first pass now calls loadHistory and hands the whole list to fullPass, so the existing renderer draws the complete thread in one pass; the incremental poll, the 3-round full pass, receipts and the cache are untouched.
- Second half of the same symptom: messages with no uid are skipped when a batch is ingested, which is what the site does (renderChatMessage returns early when m.uid is missing). The room's five legacy April documents carry no uid, so the first message both surfaces show is the same one: 2026-05-08 22:52 "احلا مسا" (Mohamed Mohamed).
- Verified live against the room, signed in as a normal user (not admin), running the exact query sequence loadHistory runs: 2 pages, 124 documents, oldest 2026-04-09, first document with a uid 2026-05-08 22:52 — the same first message the site shows.
- Verified on the built APK: versionCode 317 / versionName 5.97, signed with the app key (SHA-1 4D:53:F9:...), loadHistory present in the dex and called from the first pass, and the uid guard present in onMessageEvent's batch ingest.
- What I did NOT verify: a device run on Alam's phone. The capture is the emulator harness with a real signed-in session, not his device.

## v316 (5.96) - 20 Dec 2026 - the ask card actually renders
- Root cause of the v315 miss: the granted() test in LocalName.banner was inverted. It branched to the end when granted() returned 0, so it returned exactly when the permission was NOT granted, before it built anything. That is why the screen showed no card and logcat stopped after "ContactsNames: B": that log sits after the add, so it was never reached, and nothing was thrown, so the catchall was not hiding an exception.
- banner now returns only when granted() is 1, and when it is granted it takes an on-screen card down (static card field plus a new hide()).
- The silent catchall logs the throwable now (Log.e, tag ContactsNames, "banner failed"), and the add logs "B card added". The granted/denied branch logs "A granted, nothing to ask" / "A denied, building the card".
- ask() now uses the contacts request code 0x7d1 that ContactsActivity.onRequestPermissionsResult already handles, and that handler calls banner again: granting from the card starts the sync and the card goes away, a deny leaves the card in place.
- Placement and styling are unchanged from v315: @drawable/contact_card, 15dp radius, sentence in @color/muted 13sp with 4dp line spacing, button a TextView on @drawable/btn_soft_green with @color/accent_soft, 13sp bold, 46dp, centred, Fonts.walk over the card, inserted at index 3 of the contacts column (under the sync button, above the hairline).
- Caught on the first harness run and fixed before publishing: the first build of the catchall logged the throwable with move-exception reachable by normal flow, and the whole LocalName class failed verification, so the contacts screen crashed with a VerifyError. The handler now sits behind a goto so it is only reachable on the exception edge.
- Verified on the built APK: versionCode 316 / versionName 5.96, signed with the app key (SHA-1 4D:53:F9:...), the dex carries hide(), the catchall log and the "B card added" log.
- What I did NOT verify: a device run on Alam's phone.

## v315 (5.95) - 20 Dec 2026 - the contacts permission ask, in the app's own style
- The ask was built by LocalName.banner: a hand-made panel with a plain android.widget.Button. On the device that button is the platform's grey one, and the panel was added to android.R.id.content, so it sat on top of the header.
- Now the card is the app's own: background @drawable/contact_card (the same card the contact rows use, 15dp radius), the sentence in @color/muted at 13sp with the app's 4dp line spacing, and the button is a TextView on @drawable/btn_soft_green with @color/accent_soft, 13sp bold, 46dp high, centred - the same soft-green button the sync row above it uses. Fonts.walk runs over the card so it is Tajawal like the rest of the screen.
- It is inserted into the contacts column inside contactsScroll at index 3, i.e. under the "مزامنة جهات الاتصال" button and above the hairline, so the header, the title, the subtitle and the sync button all stay exactly where they are. A "lnb" tag stops it being added twice; if a screen has no contacts column it falls back to the content frame with a 96dp top margin so it still clears the header.
- Wording is unchanged (same two strings, taken from the old method).
- Verified on the built APK: LocalName.banner references R$id.contactsScroll, R$drawable.contact_card, R$drawable.btn_soft_green, R$color.accent_soft, R$color.muted and Fonts.walk, and contains no android.widget.Button and no GradientDrawable. versionCode 315 / versionName 5.95, signed with the app key (SHA-1 4D:53:F9:...).
- What I did NOT verify: a device run; the capture in the report is the emulator harness (real activity_contacts layout, invented rows, READ_CONTACTS revoked), not Alam's phone.
- OPEN after v315 (20 Dec, harness): with READ_CONTACTS denied the card still does not appear. dumpsys in the run shows READ_CONTACTS only under requested permissions (not granted), the real screen renders with header, title, subtitle, sync button and nav bar, and logcat has no "ContactsNames: B" line, so banner() runs and exits inside its try/catch before the add. Resource ids check out in the built table (0x7f04002f contact_card, 0x7f040014 btn_soft_green, 0x7f02001f muted, 0x7f020002 accent_soft, 0x7f050039 contactsScroll), so it is not a NotFoundException from a renumbered id. Next: remove the catchall (or log the throwable) and add markers after the granted() check and after the parent lookup, rebuild as v316, capture again. The harness patch is /tmp/harness_patch.py; the harness APK is the ci-debug asset CloverChat-debug-315.apk.

## v189 (4.69) — 13 Dec 2026
- The accounts row on the profile is hidden again, the safe way: Accounts.wire stays exactly where v179 has it in onCreate, and the very next instructions in the same try block find btnSwitchAccount and set it GONE. No separate class, nothing that can be dropped by a revert, and the whole thing is inside the existing catch.
- The profile's notification off-state is now the same as settings: NotifRow.bind in onCreate and NotifRow.refresh in onResume, so the line is a tappable pill that opens this app's notification settings when notifications are off, and disappears when they are on.
- Dead settings-tab listeners: the listener code was already gone in v188; what was left was the lookup. Removed the leftover findViewById in ChatsActivity and the empty if-block in ContactsActivity, so Nav is the only path and neither file mentions btnSettings.
- Not done on purpose: removing the duplicated rows from the profile layout, which needs the onResume guard patched first.
- Not verified: no device run.
## v188 (4.68) — 13 Dec 2026 — contacts open the same thread as the chat list
- Database read settled the key: chats/<cid>/messages with cid = sorted(uidA,uidB).join("_"), userChats/<uid>/<cid> = {last,time,with:<peerUid>}, and usernames/<handle> = the account uid. usernames/shura_ = T3WsK34..., usernames/manso = PLnGWUJo..., and those uids are exactly the ones in the chat keys.
- So the chat list opens with the peer uid it reads from "with". The contacts row passed the contact record's own uid, which can be empty or stale, and then cid(myUid,"") is a thread nobody wrote to: an empty conversation for every contact.
- PeerOpen.open(Activity, uid, name, profile): uses the record uid when it is there, otherwise reads usernames/<handle> with the signed-in idToken off the main thread and opens with that. If the lookup returns nothing it opens with an empty peerUid, so a person you never messaged still gets a working empty thread and the composer.
- ContactsActivity's row click is now a single invoke to PeerOpen.open; the intent building is gone from the lambda.
- Nothing else changed: no launch-path file touched, no what's-new change.
- Not verified: no device run.
## v187 (4.67) — 13 Dec 2026
- ProfileActivity is the exact v179 file again (Accounts.wire back in onCreate, ProfileHide deleted from the tree and the dex).
- Notifications: the switch asks for POST_NOTIFICATIONS on Android 13+ when it is turned on; a deny puts the switch back off (suppressSwitch stops the loop) and the off-row appears. The off-row is notifyState, styled as a tappable pill, visible only when notifications are actually off, tapping opens this app's notification settings (ACTION_APP_NOTIFICATION_SETTINGS, with ACTION_APPLICATION_DETAILS_SETTINGS as the resolve-checked fallback). Refreshed in onResume.
- Marks: the two marks now come from Marks.apply(ImageView, CharSequence) in Java — lookup by name, ic_clover fallback, everything in try/catch. specialRow differs from v179 by exactly one invoke-static; no register or locals changes, no branches.
- AvatarFill: the existing Avatars.load call is unchanged, so nothing that loads today changes; 900ms later, if the view still has no drawable, it gets the initial-letter circle. The initial is the first letter/digit in the name, so an emoji name cannot produce a glyph.
- Header: meLine stays in the layouts as an empty gone view (it is bound in ChatsActivity.onCreate with checkNotNullExpressionValue, so removing the view would crash), and Nav no longer writes it. The header is the title alone, so the ring centres on the title.
- Tab bar: nav_pill is transparent (no capsule), nav_bar is a flat full-width surface with a 1dp top hairline, bar 56dp with no margins, items 52dp, icons 24dp, labels 10sp, badge a fixed 18dp oval.
- Not done: the contacts-to-chat empty thread. See the report; needs one more piece of evidence.
- Not verified: no device run.
## v186 (4.66) — 13 Dec 2026 — the launch crash, second attempt
- The drawable-id theory is disproven: every R$drawable/R$id field and every raw 0x7f constant in both dexes resolves to an entry that exists in the built resource table (2113 references, 0 missing). ic_mark_ai is 0x7f04007b in the shipped table and that is what R$drawable holds.
- specialRow is now the exact v179 body again (Avatars.loadOr + ic_clover fallback), verified byte-for-byte against the v179 smali, on the tree and again on the decoded v186. The two mark drawables stay in the APK unused.
- New: CrashReport. It installs a default uncaught-exception handler as the first statement of LoginActivity.onCreate and posts a notification with the exception class, message and first six frames. That is the only way to see a stack trace from a device we do not have.
- Kept: cancel + afterCancel row state, the once-per-run update check with the settings dot, meLine from the signed-in account, the single settings-tab listener, the v186 what's-new text.
- ChatsActivity differs from v179 only by the removed settings listener and the what's-new string/threshold.
- Not verified: no device run.
## v181 (4.61) — 13 Dec 2026
- Clover AI and الشات العام rows draw their marks instead of loading an avatar: ic_mark_ai (dark green circle, light green sparkle with the small ring and plus from his reference) and ic_mark_general (same circle, chat bubble). specialRow no longer calls Avatars.loadOr and no longer carries the webp URL, so no stored or cached image can reach those two rows, and the recycled bitmap that was drawing over the AI row's text is gone.
- Verified on the decoded APK: specialRow has zero loadOr calls and zero webp URLs, contains ic_mark_ai and ic_mark_general, both drawables are in the resource table.
- What I did NOT verify: no device run.

## v180 (4.60) — 13 Dec 2026
- The profile no longer shows a switch-accounts row. The label he saw ("تبديل الحسابات", plural) was never the layout row I had hidden ("تبديل الحساب", singular): Accounts.wire(ProfileActivity) found the row, set it VISIBLE over the layout's gone, relabelled it from the account state and attached its click listener. ProfileActivity no longer calls it, so the row stays hidden and nothing relabels it.
- The accounts sheet still opens from الحسابات in settings (SettingsActivity calls Accounts.choose), unchanged.
- Verified on the decoded APK: ProfileActivity has no call to Accounts.wire, the only remaining reference is Accounts$6's annotation metadata, the profile layout's btnSwitchAccount is gone, and settings still reaches Accounts.choose.
- What I did NOT verify: no device run.

## v179 (4.59) — 13 Dec 2026 — battery, part 2
- Keep-alive interval is adaptive now: 60s while the app is in the foreground or was there in the last minute, 15 minutes otherwise. Foreground is tracked by Nav.install touching Foreground on every screen resume, and Alive.intervalMs decides the cadence the alarm uses.
- Background cadence stays at 5 wake-ups/hour; a live session keeps the fast cadence so a missed push is still caught within a minute.
- Not done yet: image compression. Not verified on a device.

## v178 (4.58) — 13 Dec 2026 — battery, part 1
- BackgroundSync 15 min -> 60 min. It was a full list + profile pull every quarter hour whether or not anything changed; push already delivers new messages, so this is only the safety sync.
- KeepAliveService alarm 60 s -> 15 min. It was re-arming itself every minute from onDestroy, onStartCommand and onTaskRemoved.
- Checked and left alone: the chats 15s poll already stops in onPause (removeCallbacksAndMessages plus FsPoller.stop), so it costs nothing with the screen off or the app backgrounded.
- Numbers: background wake-ups 64/hour -> 5/hour; background network requests ~12-16/hour -> ~3-4/hour. Push (FCM) untouched.
- Not done yet: image compression. Not verified on a device.

## v177 (4.57) — 13 Dec 2026 — hotfix
- The profile did not open on v176. Cause: when the profile's own header block was replaced by the shared header, the hidden btnClose view went with it, and ProfileActivity looks that id up on create, so it threw and the screen never opened. btnClose is back in the shared header, hidden, so the id resolves and nothing is drawn.
- New build guard: every id that ProfileActivity looks up must exist in activity_profile.xml, or the build fails. Checked the same parity for settings, chats, chat, contacts and login on the built APK: the only ids not in the activity layouts are row ids that live in row_chat.xml and row_contact.xml, which is correct.
- What I did NOT verify: no device run.

## v176 (4.56) — 13 Dec 2026
- One shared header on chats, contacts, settings and profile: the same 88dp bar, the "CloverChat" wordmark, the "مساحتك للتواصل" subtitle and the clover mark in a 1dp ring on the right (existing ic_clover asset, ring drawn from header_ring.xml). Per-screen titles removed from settings and profile.
- Download bar is striped: app green with lighter-green diagonal bands drawn in code (no bitmap), scrolling while the download runs and stopping when it finishes or fails. The line under it reads "42% · 1.2 من 2.9 م.ب", with the numbers wrapped in LTR isolates so they do not reverse in the Arabic line.
- تبديل الحساب is hidden on the profile (gone, so findViewById still resolves); الحسابات in settings is the only way into the account sheet.
- What I did NOT verify: no device run; the stripe animation was not observed on hardware, only its start/stop wiring and the drawable's geometry.

## v175 (4.55) — 13 Dec 2026
- Profile is a normal full screen now: own 88dp header ("ملفك الشخصي" / ACCOUNT SETTINGS), no scrim, no close X (the view stays in the layout, hidden, so the existing findViewById still resolves), the bottom bar at the bottom with الملف الشخصي lit. Every other element keeps its place and design.
- The pill is now written by the screen in front and by nobody else: ChatsActivity also installs the bar in onResume. Before this the chats screen only styled the bar from the list render, so a screen that styled it and then lost the foreground left its pill behind (profile → جهات الاتصال landed on chats with جهات الاتصال lit).
- Settings applies the app's Tajawal font. It never did; every other screen calls Fonts.apply in onCreate, mine did not. Called reflectively because a direct call needs a stub and, when it failed to compile, the build silently dropped SettingsActivity from classes2.dex.
- Update row: while checking, the sentence "جارٍ التحقق…" appears once (row status) instead of twice.
- What I did NOT verify: no device run. The pill sequence and the font are verified from the decoded APK and the code, not by tapping.

## after v174 — audit findings, not built yet
- Update row: while a check is running the same sentence "جارٍ التحقق…" appeared twice, once in the row status and once on the disabled button. The button now just disables and keeps its own label. Goes into the next build.
- Layout audit, 360 and 412: login, chats list, chat (including the Clover AI and public-chat variants), contacts, accounts sheet and the profile all pass; nothing clipped, nothing overlapping, no collapsed rows, RTL sides correct (manifest sets supportsRtl, first child of each row is the start side).
- Still to check visually: the chats search empty state, and the update row's checking / new-version / failed states on a device-sized screen (rendered, inspected, no defect found beyond the duplicate label above).

## v174 (4.54) — 13 Dec 2026
- Nav: each of the four tabs now gets the pill and the tint only from its own screen. Before this, the contacts tab was lit whenever you were not on chats, so settings and profile showed contacts as active and the profile tab could never light up. The badge total is now kept in Nav and reused on the other screens instead of being read only on chats.
- Profile: removed the leftover duplicate heading "الحسابات المرتبطة" that sat directly above "حسابات تسجيل الدخول" with nothing under it.
- Profile: the Telegram number is wrapped in an LTR isolate when the row is built, so "+20 121 776 7147" no longer reads as "7147 776 121 20+".
- Profile: a save that fails on the network no longer reports success. The exception path now calls SaveFail, which hides the spinner, re-enables the save button and says the changes were not saved.
- What I did NOT verify: no device run; the isolate and the save-failure line were checked by decoding the built APK, not on hardware.

## v173 (4.53) — 13 Dec 2026
- Settings now carries the profile's own rows, moved verbatim: the notification row with its switch, the update row with its version/status lines and its 55dp check button, and the logout button with its icon. Byte-identical blocks, no restyle. The profile keeps them as `gone` views so its findViewById still resolves.
- Fixed a v171 defect: the profile hid the label column inside those rows instead of the rows, so a bare switch and a bare check button were still visible on the profile. Whole rows are hidden now.
- Update download shows a real progress bar: percent from bytes read against Content-Length, redrawn at most every 120ms, unknown length falls back to bytes downloaded with no percentage, and the bar disappears on finish or failure.
- The notification state line no longer repeats the row's own subtitle when notifications are on.
- What I did NOT verify: no device run. The progress bar's on-screen behaviour during a real download was not observed on hardware; the numbers come from the code path.

# QA list

Every build gets a self-review pass before it goes out. What was checked, what it proves, and what still needs a phone.

## Harnesses (run on the host, no device)

| Suite | Checks | Covers |
| --- | --- | --- |
| `harness/run.sh` | 15 | notification icon/avatar paths, action buttons survive the post, settings update row present, tag parsing |
| `harness/tags.sh` | 4 | one tag per message, tag carries the chat id, clear scoping, null id |
| `harness/updatetest.sh` | 12 states | `UpdateRow` against a local HTTP server: newer / same / older / no apk / no version / garbage / 404 / dead host, download 200 and 404, md5 compute and mismatch |

## Standing checks before every release

1. Every new class compiled (ecj -> d8 -> classes2.dex), never hand-written smali.
2. Every call into a new class wrapped in `catch (Throwable)` so a class-load failure cannot take a screen down.
3. No smali register shared across branches with different types (v117/v118 lesson).
4. `apksigner verify` passes and the certificate SHA-1 matches the official key.
5. `aapt2 dump badging` reports the expected versionCode/versionName.
6. md5 of the built APK recorded and matched after upload.
7. Arabic strings render right-to-left and are not truncated.

## Still unverified without a device

- Notification action buttons actually firing on Samsung (One UI) after the app is swiped away.
- The 5-second fallback re-post not fighting the system on a device with aggressive battery management.
- In-app update install flow end to end (download -> package installer -> install).

## v130 (4.10) pass

- **Live update check, GitHub path:** ran the shipped `UpdateRow.fetch()` off-device against the real `api.github.com/repos/acrft/cloverchat-android/releases/latest`. From a v129 install: `state=1 tag=v130 name=[4.10] apk=[.../releases/download/v130/CloverChat-v130.apk] md5=[86eb9dfa...]` in 737 ms. From a v130 install: `state=0`.
- **Live update check, site fallback:** ran `UpdateRow.fromSite()` against the live `https://cloverchat.github.io/update.json`: `state=1` with the site APK URL and the same md5.
- **Dex guard:** `build.sh`/the build refuses to package `classes2.dex` unless it contains the new source constant, so a stale dex cannot ship silently (this caught a real stale-dex build during v130).
- **Signature, version, md5:** `apksigner verify` SHA-1 `4d53f9f5...1d7d`, `versionCode 130`, `versionName 4.10`, md5 `86eb9dfa12f851078d5429acda32df35`.
- **Notification regression:** `harness/tags.sh` 4/4 (notification classes unchanged in this build).

## Rules check (before the repo went public)

- Firestore and RTDB rules both require `request.auth != null` on every path; no unauthenticated read or write. Phone data is locked to its owner in both.

## v131 (4.11) pass

- **Tofu root cause found and fixed:** the compiled Java was assembled without `-encoding UTF-8`, so every Arabic character in `classes2.dex` became U+FFFD (the replacement character, which draws as an empty box). Measured: 355 U+FFFD and zero Arabic byte sequences in `UpdateRow$2$1.class` before the fix; after adding `-encoding UTF-8`, 0 U+FFFD and the Arabic strings are present in the dex. This affected every compiled string in the app, not only the update row: the whole row and every installer error message.
- **Guard added:** the build fails unless the packaged `classes2.dex` contains the expected Arabic string, so this cannot ship silently again.
- **One dialog style:** `AppTheme` now points `android:alertDialogTheme` and `android:dialogTheme` at `CloverChatDialog` (dark `@color/surface` card, 20dp corners, hairline stroke, 20dp padding, Tajawal via `res/font`, bold ink title, green positive, muted negative). Verified in the built APK with `aapt2 dump resources`: both AppTheme attributes resolve to the style, and the style is present with 17 items. All six `AlertDialog.Builder` sites inherit it with no code change, and any new dialog inherits it too.
- **Signature, version, md5:** SHA-1 `4d53f9f5...1d7d`, `versionCode 131`, `versionName 4.11`, md5 `a821c68ae00dc655b230f494fdc0c0f0`, 2,910,461 bytes.
- **Update check re-run live:** from a v130 install the row reports `state=0` (up to date) against both GitHub and the site.

### Still unverified without a device

- The framework dialog's own title/message padding on One UI, and whether the message line draws in `textColorPrimary` or `textColorSecondary`.
- Dialog look was previewed from the app's own values (colors, radius, padding, sizes, the APK's Tajawal), not captured from a device.

## Web push, end to end, without a phone or a real account

The site's web push can be proven without touching anyone's real account. This is how, and it is
worth rerunning after any change to `sw.js`, `store.js` or the push worker. No key material
belongs in this file: every step below reads its credentials from the vault at run time.

1. **Two throwaway identities.** Mint a Firebase custom token from the project's service account
   (JWT, `aud` = the Identity Toolkit, `uid` = a random 28-character string, signed RS256 with the
   service account key). Sign in on the site with `firebase.auth().signInWithCustomToken(token)`;
   the site already supports that path. Do this twice: account A is the receiver, account B the
   sender. The project has Email/Password disabled, so a password account is not an option.
2. **Register a web token.** In a real Chrome (`--headless=new` is fine) grant notifications for
   the origin over CDP (`Browser.grantPermissions`, `permissions: ["notifications"]`), sign in as
   A, and click `#notifyToggle`. Success shows `المتصفح متسجّل` in `#notifyState` and writes
   `pushTokens/<A>/web_<key>` with `platform: "web"`. If that write throws
   `store: unknown path pushTokens/...`, the store facade has lost its Realtime Database
   passthrough, which is exactly the bug that made web push look broken for months.
3. **Send from B.** Write the message under `chats/<B>_<A>/messages/<id>`; the message must carry
   `uid`, `name`, `photo`, `time` and `text` (or `image`), or the database validation denies it.
   Put the chat in A's list with `userChats/<A>/<chatId>` = `{with: <B>, time}`. Then POST the
   worker `/notify` with B's idToken and `peer: <A>`. The first call only records state; send a
   second message with a newer `time` and call again to actually push.
4. **Read the notification back.** In the page:
   `navigator.serviceWorker.ready.then(r => r.getNotifications())`. Expect one entry per message
   with the sender's name as the title, the message text as the body, and a tag of
   `<chatId>#<mid>`. That object is the notification the browser draws, so this is the proof.
5. **Clean up, and know what a client cannot delete.** Delete the two auth users, the Firestore
   `users/<A>` and `usernames/<name>` documents, `pushTokens/<A>`, the messages and the
   `reads/<B>` probe key. Two nodes cannot be removed by a client: `userChats/<A>/<chatId>`
   (its rule requires `newData.exists()`, so a delete is denied) and `pushState/<A>` (no rule at
   all, written only with the database secret). Clearing those needs the secret.

### Known leftovers from the Dec 13 2026 web push test

Two nodes are still in the database from that run, on purpose, and they are not corruption:

- `userChats/zioMBaw6Og9DsRh2c27XAaO11kaY/<chatId>`
- `pushState/zioMBaw6Og9DsRh2c27XAaO11kaY`

Both belong to a test uid that was deleted afterwards. `userChats` cannot be deleted by a client
because its rule requires `newData.exists()`, and `pushState` has no rule at all and is only ever
written with the database secret. Nothing reads either one: the app lists `userChats` for the
signed-in uid, and the worker only reads `pushState/<uid>` for a uid that has push tokens. Left in
place deliberately rather than deploying a cleanup branch to the worker that delivers
notifications. If they ever need removing, it takes one authenticated call with the database
secret; nothing else depends on them.

## Sign out (v134)

Signing out now deletes this phone's push token and cancels the notifications in the shade,
before `Store.clear()` wipes the uid it needs.

- `Logout.clean(Context, Store)` reads the uid and idToken, asks FCM for the device token, and
  writes `null` to `pushTokens/<uid>/android_<tail24 of token>`. `nm.cancelAll()` runs first and
  even when there is no token or no store.
- Verified off-device: 9/9 checks on the real `Logout.java` with fakes (`Rtdb.put` receives the
  expected path, cancelAll runs, no token => no put, null store is safe, odd characters are
  stripped from the key). Verified in the built APK: `Lcom/alamchat/app/Logout;` and
  `pushTokens/` are in `classes2.dex`, versionCode 134 / 4.14.
- Not verified without a device: that the shade is empty right after sign-out, and that a message
  sent from another account reaches nothing. The deletion only removes this device's token, so
  any other device still signed in keeps pushing.

## RTDB rules, verified from outside (2026-12-13)

Export of the live rules as the database returned them: `qa/rtdb-rules-2026-12-13.json`.

The pair check is in production and holds. On `chats/$chatId/messages/$id` the write is allowed
only when `auth.uid` is the prefix or the suffix of `$chatId`, and the message's own `uid` must
equal `auth.uid`. `userChats/$uid/$chatId` lets either member of that pair write. `reads/$uid`
is owner-only.

Matrix run with throwaway accounts against the live database, not the emulator:

| Attempt | Result |
| --- | --- |
| A writes a message into `chats/D_F` (F not paired with A) | denied, 401 Permission denied |
| A writes a message into `chats/F_A` | allowed, and correct: that id is A's own chat with F |
| A writes `userChats/D/D_F` (D's list, chat A is not in) | denied |
| A writes a message into `chats/D_A` | allowed |
| A writes `reads/D/D_F` (someone else's receipt) | denied |
| A writes `reads/A/D_A` | allowed |

A chat id is `cid(a, b)`, so a test chat id must be a pair the account is not part of; using
`<peer>_<me>` tests the opposite of what it looks like, because that is the account's own chat.

## The failed-send row: wired, but it cannot fire in normal use (2026-12-13)

`showSendFailure` in `index.js` builds the row under the bubble with "الرسالة ما اتبعتتش",
إعادة المحاولة and حذف. It is reachable only when the RTDB write rejects with a non-auth error.
Today no user action produces one:

- Chat writes are never denied for a real member; the rules allow exactly the two people in the id.
- Offline is not a rejection. The write queues and flushes on reconnect, which is the correct
  behaviour and matches the app's outbox.
- An expired session takes the other branch, the sign-in row.

So the row is not "tested working". It is wired and unobservable. Do not describe it as verified
on a real page until some write actually fails.

## App handoff by one-time code (v135)

The link from the site used to carry `id_token` and `refresh_token` in an `alamchat://` URL. v135 adds
a second shape: `alamchat://auth?n=<36 hex>`, where the code is single use and dies after 60 seconds.

- Worker `cloverchat-handoff` (separate script, own `FIREBASE_SA` secret) mints the code: it verifies
  the caller's idToken, stores uid + a 5-minute custom token + a 60-second expiry in Firestore
  `handoff/<nonce>`, and returns the code. Nothing readable by a client.
- `POST /redeem` deletes the record first, then answers: 200 with the custom token, or 410 when the
  code was used, unknown or expired. A replay can never win because the record is gone before the
  expiry check.
- `Handoff.start(Activity, nonce)` in the app redeems the code on a background thread, signs in with
  `Fb.signInCustomToken`, saves the session, then opens the chats list. Any failure toasts and goes to
  the login screen: it fails closed, never half-signed-in.
- The old `id_token`/`refresh_token` path is untouched and still runs when the link has no `n=`.

Proven against the live worker (not a mock): code → 200 with a custom token, and signing in with it
gives a session whose uid is the right account; replay → 410 "used or unknown"; a code redeemed 66
seconds after it was minted → 410 "expired"; garbage idToken → 401 with no code issued.

Not proven without a device: tapping the `alamchat://auth?n=...` link on the phone and landing in the
chats list. The HTTP shape the app uses was run from a JVM with the same code, so what is left is the
Android intent plumbing, not the protocol.

## Delivered stamp when the message lands (v136)

The delivered tick was written only from the open-chat listener in `ChatActivity`, so a message that
arrived while the app was in the background showed a single ✓ on the sender's side until someone
opened the chat. Delivered means this phone received it, so the write now happens in the push handler.

- `Delivered.mark(Context, chatId, mid)` runs on a background thread from `PushService.onMessageReceived`,
  before the notification is built. It splits `mid` (`<chatId>:<messageKey>`), reads the stored session,
  and PATCHes `dlv` on `chats/<chatId>/messages/<key>` with `updateMask.fieldPaths=dlv`.
- If the PATCH answers 401 or 403 the stored idToken is stale: it refreshes with the stored refresh token,
  saves the session and retries once. If the refresh is not possible it gives up quietly and the tick stays
  single, which is the truth from the sender's side.
- Read (`rd`) is untouched and still happens when the chat is open.
- The site already refreshes a rendered bubble on `child_changed` (`refreshStamp`), so no site change.

Proven at the HTTP level with throwaways: a member PATCH of `dlv` returns 200 and the field changes,
the same write from a non-member returns 403, and the POST + `X-HTTP-Method-Override: PATCH` variant
(the branch the app takes if the stack refuses the verb) also returns 200.
Not proven without a device: the real background push writing the stamp, and the sender's tick moving
to ✓✓ while the recipient never opens the chat.

## Receipts live in the Realtime Database (v137)

Messages are RTDB nodes (`chats/<chatId>/messages/<key>`), so `dlv` and `rd` belong there too. v136
wrote `dlv` to Firestore, which nothing reads; v137 removes that and writes the RTDB child instead.

- `Delivered.mark` now PUTs `chats/<chatId>/messages/<key>/dlv` with the stored idToken, and refreshes
  the session once on 401/403 before giving up.
- The rules now allow it: `dlv` and `rd` are declared children of a message with a number check, the
  message write rule accepts a member update only when every content field is unchanged, and the
  validate accepts an unchanged uid so a recipient can stamp a message they did not write.
  Applied ruleset saved at `qa/rtdb-rules-2026-12-13-applied.json`; the pre-change export is
  `qa/rtdb-rules-2026-12-13.json`.

Matrix against the live database, actual codes: create 200, member sets dlv 200, member sets rd 200,
member changes text 401, uid 401, time 401, non-member sets dlv 401, delete someone else's 401,
delete own 200. The Java request shape was run from a JVM: 200, and the sender reads dlv on the node.

Not proven without a device: the push handler stamping in the background, and the sender's tick.

## Which store is which (read this before touching receipts again)

Cloud Firestore is the store. The Realtime Database is a mirror. In `store.js`, the facade's own words:

  "index.js keeps calling db.ref(path) exactly as before; this file maps each path to a Firestore
   document or collection. Firestore is the store the site reads from; every write is then mirrored
   to the old Realtime Database as a backup."

So the site reads and writes Firestore through `db.ref(...)`, and the RTDB copy is a backup that
nothing reads. The app writes messages and the `dlv`/`rd` receipts with `Fs.patchField`, which is
Firestore REST.

Consequence: a receipt written only to RTDB is invisible to both clients. v137 did that and was
wrong; v138 puts the app's delivered stamp back on Firestore, which is what v136 did.

The RTDB rules change from today (member may stamp only `dlv`/`rd` on a mirrored message) is kept
so the mirror stays writable, but it is not what makes a tick work. The Firestore rule that matters
was already there: `allow update: if member(chatId) && request.resource.data.diff(resource.data).affectedKeys().hasOnly(['dlv','rd'])`.

## Messages already on screen count as read (v139)

`markReceipts` was only called from `ChatActivity$onMessageEvent$1`, so it stamped messages that
arrived while the chat was open and never the ones already on screen when the chat opened. v139 adds
`Stamp.onOpen(activity)` at those same two call sites (no lifecycle hook, no new thread): it hands the
activity's own message map to the existing `markReceipts`, filtered to messages that are not his own
and do not already carry both `dlv` and `rd`, so a render cannot turn into a write storm.

Proven without a device: the exact PATCH the app issues for a message that already exists returns 200
with a real reader token, and the sender reads `dlv` and `rd` back on the document; a repeat PATCH is
also 200. Not proven: the on-device path, i.e. opening a chat and seeing the other side turn blue.

## Two accounts on one install (v140, not published)

Slots. `cloverchat_accounts` (its own prefs file, never the one `Store.clear()` wipes) holds up to two
sessions as JSON: uid, idToken, refreshToken, profile. `Store` stays the active session.

Per-account state. `moveState()` moves `cloverchat_read`, `cloverchat_notify` and `cloverchat_contacts`
into `"<file>@<uid>"` when the active account changes and restores the target's copy, so each account
keeps its own read map, notification state and contacts and nothing leaks between them. The files are
not cleared on switch: clearing would throw away the other account's state every time.

Switch. Refresh the target's token first; a dead refresh token fails closed with "سجّل الدخول تاني"
and does not swap. Then move state, swap the slots, `Store.save`, register the device token under the
new uid, and restart into the chat list so nothing keeps running as the previous account.

Not done yet, and not claimed: the notification tag does not carry the account, the worker does not
send the receiving uid in the payload, and there is no test yet for a removal deleting exactly one
slot's token. The existing dedupe tests (4/4 and 7/7) still pass unchanged.

## v141 self-review
- قرأت مسار الشيل كله مقابل قواعد RTDB الحيّة: `pushTokens/$uid` بيتكتب بـ `auth.uid === $uid`، فالكتابة بتوكن حساب تاني بترجع رفض.
- لقيت عيبين واتصلحوا: التبديل كان بيسجّل بالتوكن المخزّن (بيموت بعد ساعة)، والشيل كان بيمسح بتوكن الحساب التاني (بيترفض بصمت فالتوكن يفضل شغال).
- التاج: الحساب بيوصل من `acct` في البوش، والوسم بيرجع لشكله القديم لو مفيش حساب، فالسلوك الحالي ما اتغيرش.
- الاختبارات: 14/14 سلوتات، 9/9 مسار الشيل، 7/7 تاجات بالحساب، 7/7 و4/4 الديدوب القديمة.
- ناقص: تشغيل الشيل الحيّ بحسابين مؤقتين، ولقطات من نسخة شغالة.

## v142 self-review
- الشيت مبني برمجياً (مفيش XML جديد ولا ids)، فالـpublic.xml ما اتلمسش.
- الأفاتار بيتحمّل على thread منفصل؛ لو الصورة مش في الكاش بيفضل الحرف بدل ما يرمي NetworkOnMainThread.
- ترتيب الصف في RTL: الأفاتار يمين، الاسم والرقم في النص، دايرة الصح على الشمال — الأفاتار والصح بيتضافوا بترتيب يخلي الشكل صح في RTL.
- السلوت القديم: phoneOfSlot بيرجع الـhandle، ولو مفيش حاجة بيرجع فاضي من غير crash (متغطي في AccTest3).
- الاختبارات: 14/14 سلوتات، 9/9 مسار الشيل، 8/8 الرقم والسلوت القديم، 7/7 تاجات بالحساب، 7/7 و4/4 ديدوب.
- ناقص: تشغيل الشيت على جهاز حقيقي (مفيش إيمولاتور هنا)، والرندر بيوضح الشكل مش السلوك.

## v142 bidi fix
- الرقم كان بيتقلب في سياق RTL. اتلف حواليه U+2066/U+2069 واتأكدت من البكسلات في الرندر: +20 12 17767147.

## v143 self-review
- بحثت عن كل نص للمستخدم فيه صلاحية/انتهت: لقيت اتنين بس — توست التبديل في Accounts ورسالة رابط الهاندوف في Handoff. الاتنين اتغيروا من غير الكلمة.
- التعليقات في الكود اللي بتتكلم عن session/token مش بتظهر للمستخدم، فسبتها زي ما هي.
- صف الإضافة بقى مخفي لما o != null (يعني فيه حساب تاني محفوظ)، فمفيش صف معطّل.
- الاختبارات: 14/14، 9/9، 8/8 زي ما هي.

## v144 self-review
- السبب: Avatars.load (اللي bindRow في قايمة الشات بينده) كان بينده ImgCache.get على الـmain thread، وImgCache.get بيعمل File.exists + BitmapFactory.decodeFile + setLastModified لكل صورة مش في الذاكرة. مع قايمة فيها صفوف كتير وكاش بيتقص، ده بيوقف الـUI thread.
- الحل: AvatarGuard.get بيرجّع null على الـmain thread بدل الفكّ، والصورة بتيجي من executor موجود أصلاً في load، وdownload بيسأل الكاش (ImgCache.load) قبل الشبكة، فالملف اللي على القرص مش بيتنزّل تاني.
- نفس النداء في MsgBodyKt (صور الرسايل) اتغطى بنفس الحارس.
- اللي ما اتغيرش: مفيش تغيير في الشكل ولا في التحميل، الصف بيعرض الحرف لحد ما الصورة توصل.
- الاختبارات: 14/14، 9/9، 8/8 زي ما هي.
- ناقص: قياس على جهاز حقيقي (مفيش إيمولاتور هنا)، والتحقق إن القايمة ما بتتجمّدش على جهاز.

## v145 self-review (audit findings 1,2,4,5,6,7)
1. السلوتات: addSecond كان بيحفظ الحساب الشغال في slot0 وبعدها يسجّل خروج، والحساب الجديد ما كانش بيتحط في سلوت. swap كان بياخد from=-1 ويحطه في slot0 (فوق الحساب المحفوظ) وبعدها يمسح slot0. اتصلح بـ ensureLiveSlot (كل حساب داخل بيه له سلوت) و swap بيرفض لو from<0 أو to<0 أو from==to.
2. NotifyTags.clear: كان بيدور على "c<chat>#..." والوسم بقى "a<uid>|c<chat>#...". اتضاف sameChat اللي بيشيل بادئة الحساب، وبيغطي الحساب المحفوظ كمان. الاختبارات: 7/7 في tags.sh بعد 3 اختبارات جديدة.
4. Logout.clean: بقى بينده Accounts.cleanParkedTokens اللي بيجدد توكن الحساب المحفوظ (Fb.refresh) ويمسح pushTokens/<uid>/<key>.
5. الضغط: AccountTapGuard.parked بيقارن حساب الإشعار بالحساب الشغال، وNotifier.post بيفتح ChatsActivity بدل ChatActivity لما يختلفوا.
6. remove: removeTokenSync بيرجّع نجاح/فشل حقيقي (كود HTTP)، والتوست بيقول لو التوكن ممكن يفضل شغال.
7. remove: dropAccountFiles بيمسح cloverchat_read/notify/contacts@<uid>.
ما اتأكدش منه: سلوك الجهاز الحقيقي (مفيش إيمولاتور)، والـprefs (محتاجة Context حقيقي).

## v147 self-review (main-thread network)
- كل نداء بيوصل لـHTTP من مسار UI اتحوّل: swap (Fb.refresh)، remove (Fb.refresh + مسح التوكن)، cleanParkedTokens. الباقي (UpdateRow, Install, Delivered, Handoff, NotifIcon) كان أصلاً على threads.
- removeTokenSync اللي كان بيعمل lock.wait(6000) على الـmain thread اتشال، وبدله removeTokenAsync: التوكن والمسح على thread، والنتيجة بترجع بـcallback.
- الضغط على الحساب الشغال: closeSheet فقط، وswap بيرفض بهدوء لو الهدف هو الحساب الشغال.
- AccountTapGuard كل مساراته catch(Throwable) وبيرجّع false، فنداء الـsmali ما بيرميش.
- ما اتأكدش منه: سلوك الجهاز (مفيش إيمولاتور) وتوقيت الشبكة الحقيقي.

## v148 self-review (audit leftovers)
1. cleanParkedTokens: Fb.refresh بقى جوه thread لكل سلوت، مش على زرار الخروج.
2. Logout.clean: مسح توكن الحساب الشغال بقى على thread عبر Accounts.removeTokenAsync، مش Rtdb.put جوه callback على الـmain.
3. سباق الشيل: remove() بقى يسيب السلوت مشغول لحد ما المسح يخلص وبعدها يمسح السلوت والملفات — فالسلوت ما يتعادش استخدامه والـDELETE المتأخرة ما تقعش على توكن جديد.
ما اتأكدش منه: سلوك الجهاز، والتوقيت الحقيقي للشبكة.

## v149 self-review (audit finding 4)
- Store.token() بيعمل Fb.refresh متزامن لما التوكن يخلص ويرمي ApiError. capture() بقى بياخد getIdToken() المخزّن، وLogout.clean كذلك.
- التجديد بقى جوه worker عبر removeTokenWithRefresh (stored + refresh token) قبل المسح، فمفيش HTTP على الـmain thread من الشيت أو زرار الخروج.
- capture() لو رجّع null والحساب داخل بيه، الرسالة بتقول إن الجلسة ما اتقرأتش مش إن مفيش حساب.
- الاختبارات: 14/14، 9/9، 8/8، 7/7.
- ما اتأكدش منه: سلوك الجهاز، وإن كان getIdToken() بيرمي برضه لو الحقل فاضي (مغطى بـtry/catch).

## v151 self-review (switch flash + row order)
- ترتيب swap: s.save(الجلسة) و ACTIVE قبل moveState، فمفيش قراءة بتتم بالتوكن القديم على مسار الحساب الجديد.
- Switching.start() عند لحظة التبديل، وNetKt.describeError بيرجّع «جارٍ تبديل الحساب…» بدل رسالة الرفض لمدة ١٠ ثواني. الرسالة مش بتتخزن، والرفض الحقيقي بعد النافذة بيتعرض زي ما هو.
- الشيت بيرسم slot0 ثم slot1، والصح على الحساب الشغال. صف الإضافة بيظهر لو فيه سلوت فاضي.
- الموقع بيرسم slots بترتيبها أصلاً، فمفيش تغيير مطلوب هناك.
- ما اتأكدش منه: اختفاء وميض القايمة على جهاز حقيقي.

## v152 self-review (sheet proportions)
- secondaryOfSlot: username (@) الأول، والرقم بديل. السطر ملفوف في isolate LTR فبيتقرا @3lm2 صح في سياق RTL.
- صف 76dp، أفاتار 50dp، اسم 16sp bold، سطر تاني 13sp muted، دايرة صح 26dp، padding أفقي 18dp.
- الترتيب ثابت، الفاصل hairline، وصف الإضافة آخر صف جوه نفس الكونتينر. الألوان ألوان التطبيق (#18cf79).
- ما اتأكدش منه: الشكل على جهاز حقيقي.

## v153 self-review (chat-list cache)
- الكاش كان موجود أصلاً في Cache (ملف لكل uid في filesDir/cache/<uid>): hydrate() بيقراه في onCreate قبل أول renderList، وpersistNow بيكتبه بعد كل رد ناجح، وBackgroundSync كمان. اللي اتضاف مش كاش جديد، ده تثبيت المسار.
- onListEvent: أي root event من غير data (null / "" / "null") بقى بيرجع على طول بدل ما يفضّي الـmap. الفرق بين «السيرفر قال مفيش شاتس» (بييجي "{}") و«مفيش رد» (null). اتختبر ١٠ حالات في CacheGuardTest.
- persistNow$lambda$24: مش بيكتب ملف كاش فاضي، فالقايمة المحفوظة مبتتمسحش بكرة فاضية.
- dropAccountFiles بقى بينده Cache.clearAccount(uid) بعد ما التوكن يتمسح، فكاش الحساب المتمسوح (شاتس/ثريدز/بروفايلات/AI) بيمشي من الجهاز. الحساب الشغال مش بيدخل المسار ده أصلاً (remove() بترفض الـlive uid).
- Store.token على مسار القايمة: اتأكدت إنه أصلاً بره الـUI thread — connect() بيروح Flow.task، والـtokenProvider بيتنده جوه ثريد FsPoller (start$lambda$1). مفيش تغيير مطلوب.
- نص الإشعار: contentText بقى «شغال في الخلفية لأداء أفضل»، والعنوان CloverChat زي ما هو. وصف القناة جملة تانية خالص («إشعار صامت…») فما اتلمسش، وأندرويد مش بيحدّث وصف قناة موجودة بعد إنشائها.
- ما اتأكدش منه: إن أول frame فعلاً بيطلع من الكاش على جهاز حقيقي، وتوقيت أول poll بعد التبديل.

## v154 self-review (foreign rows after a switch)
- السبب اللي اتأكد من الكود: memChats (static) بيتنسخ في كل ChatsActivity جديد عن طريق seedFromMemory في onCreate قبل أول renderList، من غير أي ربط بحساب. والتبديل بيعمل recreate للأكتيفيتي في نفس العملية، فالنسخة الجديدة بتبدأ بصفوف الحساب القديم.
- والأخطر: onPause بينده persistNow، وpersistNow بيكتب بالـuid اللي في الـprefs وقت الكتابة (الحساب الجديد) بينما الـmap لسه صفوف القديم، فملف filesDir/cache/<newUid>/chats.json كان بيتكتب بصفوف حساب تاني.
- الحل: ChatRows فيها جيل بيتزود عند كل تبديل/خروج، والذاكرة الساكنة بتتخزن مع الـuid بتاعها. seedFromMemory مش بتنسخ غير لو الـuid مطابق. persistNow بيرفض يكتب (ذاكرة أو ملف) لو rowsUid/rowsGen مش مطابقين للحساب الشغال. renderList بيرفض يرسم صفوف مش بتاعة الحساب الشغال وبيسيب القايمة على حالة التحميل.
- التبديل بيمسح chats.json للحساب الجديد بس (مش الثريدز ولا البروفايلات) عن طريق ChatRows.dropChatsFile، فملف اتسمم في v153 مش هيظهر.
- ما اتأكدش منه: إن القايمة فعلاً بتفضل على حالة التحميل لحد أول رد على جهاز حقيقي؛ الاختبار هنا وحدة (ChatRowsTest 16/16).

## v155 self-review (the v154 crash on open)
- السبب: في onCreate حقنت قراءة uid في v0. لكن v0 كان شايل الـActivity (move-object v0, p0 ثم check-cast v0, Activity) وبيتستخدم بعد كده في Flow.toLogin(Activity). بعد الحقن بقى v0 من نوع String، فالـverifier بيرفض الكلاس كله، وده كراش عند أول فتح، مش استثناء جوه دالة.
- التصليح: onCreate بقى .locals 5 والحقن بيستخدم v4. v0 فضل Activity، واتأكدت من ده في الـsmali بعد الفك: move-object v0, p0 / check-cast v0, Activity / الحقن على v4 / Flow.toLogin بياخد v0.
- باقي الحقن (seedFromMemory, persistNow, renderList) اتفحصت: كل واحد بيستخدم ريجيستر مش شايل قيمة حية وقت الحقن، والـmap بيتأكد إنه مش بيكتب فوق قيمة مستخدمة بعدها.
- ما اتأكدش منه: إن التطبيق بيفتح على جهاز حقيقي؛ مفيش جهاز هنا. الاختبار الوحيد المتاح هو فحص الريجيسترات في الـsmali المفكوك.
- درس: أي حقن في smali لازم يتأكد من كل ريجيستر شايل قيمة حية، مش بس اللي بيتقرا في السطر اللي بعده. الـverifier بيحكم على الكلاس كله.

## v156 self-review (empty list in 155)
- sameAccount بقى: جيل اتحرك بعد القراءة = رفض؛ uid فاضي أو null (مش معروف) = مش اختلاف، بنستنى؛ اختلاف معروف بين حسابين = رفض.
- maySeed كمان: لو الحساب الشغال مش معروف، بنسمح بالبذر بدل ما نرفض.
- renderList عند الرفض بقى return عادي من غير ما يمسح القايمة أو يغيّر أي view، فمستحيل يحوّل شاشة فيها صفوف لشاشة فاضية.
- ما اتأكدش منه: أي شرط بالظبط كان بيرفض الصفوف في 155. مش معايا log من جهازه، والفحص من الكود بيقول إن الصفوف على فتح بارد المفروض تعدي (rowsUid == liveUid). الاحتمال الأقوى إن الكاش كان متمسوح بعد تبديل (dropChatsFile) وأول poll رجع فاضي، فالقايمة فضلت فاضية دورة كاملة. التغييرين اللي في 156 بيغطوا الحالتين: الشرط بقى ما يرفضش المجهول، والقايمة مش بتتمسح.

## v157 self-review (list not rendering at all)
- ملاحظة مهمة: صف Clover AI والشات العام مش ظاهرين كمان. الاتنين بيتضافوا في أول renderList قبل أي بيانات، يعني الدالة نفسها مش بتوصل لآخرها. الحارس اللي في 155/156 كان بيرجع قبل إضافة أي صف، وده يفسر الشاشة الفاضية بالكامل مع نص "لسه مفيش محادثات" اللي هو افتراضي في الـlayout.
- في 157 شلت الحارس من المسار كله (seedFromMemory, persistNow, renderList) ورجعت سلوك 153، وشلت ChatRows.bump/dropChatsFile من التبديل والخروج.
- فضّلت الحقول rowsUid/rowsGen + قراءتهم في onCreate (مالهمش أي تأثير على السلوك) عشان سطر التشخيص يقول قيمهم الحقيقية.
- سطر التشخيص: Diag.show بيتنده في آخر renderList وبعد renderList في onCreate، بيقرأ الحقول بالـreflection (store, rowsUid, rowsGen, chats, listChats) وبيقرأ PollStat.getListErr للحالة. لو الـrender اتخطى، سطر onCreate بيفضل يوري map/shown.
- ما اتأكدش منه: إن القايمة رجعت على جهازه، وإن سطر التشخيص مقروء في سكرين شوت.

## v158 self-review (list drawn but not painted)
- من سطر التشخيص: uid == rows، map 6، shown 8، load ok. يعني البيانات وصلت والرسم أضاف صفوف فعلاً، واللي ناقص هو إن الشاشة ما اتعرضتش غير لما يروح ويرجع.
- الإصلاح: renderList بقى يتأكد إنه على الـUI thread قبل ما يلمس أي view (لو مش عليه، بيعمل post لـRender ويرجع). وبقى بيصفّر renderQueued عند الدخول، عشان علامة "مستني يرسم" لو علقت تمنع كل رسم بعده.
- وكمان: لو الـmap فيه صفوف وlistChats فاضي، بيتجاهل بصمة lastSignature ويعيد الرسم. البصمة لوحدها مش دليل إن اللي على الشاشة فيه صفوف.
- ما اتأكدش منه: إن الشاشة بقت بترسم على جهازه من أول فتح؛ مفيش جهاز هنا. اللي اتأكدت منه: الكود المفكوك من الـAPK فيه التلاتة (فكرة الـUI thread، تصفير renderQueued، وإسقاط البصمة) والـsmali متوازن الريجيسترات.

## v159 self-review (restore the v153 list path wholesale)
- ChatsActivity.smali في 159 مطابق بايت ببايت للملف اللي اتفك من APK نسخة 153 (اتأكدت بـdiff). يعني مسار العرض والكاش والحارس بتاع noAnswer زي 153 بالظبط.
- classes2.dex مفيهوش ChatRows ولا Diag ولا Render، وفيه ChatCache زي 153. Accounts و Logout رجعوا لنسخة 153.
- اللي فضل من 155/156: إصلاح الكراش (onCreate .locals 5 + v4) — وده موجود في ملف 153 المفكوك نفسه لأنه كان جزء من 155، فالتأكد إن الملف مطابق لـ153 معناه إن الكراش مش راجع.
- ما اتأكدش منه: إن القايمة ظهرت على جهازه؛ ده اللي هيقوله هو.

## v160 self-review (which of the three v158 changes stopped the paint)
- السبب بالظبط: فحص الـthread. كتبته في v158 كـ`if-ne v0, v1, :ui_thread` حيث v0 = myLooper و v1 = getMainLooper، واللي بيتجمع كـ`if-ne ... :cond_0` والـ`:cond_0` هو مسار الرسم. `if-ne` بتقفز لما الاتنين مش متساويين، يعني على الـmain thread (متساويين) مكانش بيقفز: كان بينزل على فرع الـpost ويرجع. والـRunnable بيرجع ينادي renderList على الـmain thread، فيعمل post تاني… لوب post مالوش نهاية والرسم ما بيحصلش أبداً.
- يعني الغلط في اتجاه المقارنة، مش في renderQueued ولا في إسقاط البصمة.
- في v160: شلت فحص الـthread خالص (زي ما اتطلب)، وسبت تصفير renderQueued وإسقاط البصمة لما الـmap فيه صفوف وlistChats فاضي.
- اتأكدت من الـsmali المفكوك من APK 160: مفيش Looper ولا Handler.post في الملف، والـprologue بيصفّر renderQueued وبيسأل Render.force ويسقط البصمة، وبعدها المسار الأصلي زي 153.
- ما اتأكدش منه: إن الشاشة بترسم على جهازه من أول فتح.

## v161 self-review (sheet alignment + one-shot message + inert dual sessions)
- الشيت: صف 62dp، أفاتار 36dp، صح 18dp، فاصل 5% عرض 12dp، كونتينر من غير إطار (20% أسود فوق سطح الشيت)، اتجاه الصف مثبت RTL، النص ملزوق في الأفاتار بفاصل 10dp والفراغ على الشمال. من غير أي تغيير في السلوك.
- صف "إضافة حساب تاني": الشرط roomForMore = slot(0)==null || slot(1)==null، يعني بيتشال لما الحسابين محفوظين. الكود كان صح؛ اللي كان غلط إن الـrender بتاعي كان بيرسم الصف على طول. الـrender اتصلح (اتأكدت بالصورة: حسابين ومفيش صف إضافة) والكود ما اتغيّرش.
- الرسالة: Switching.take() مرة واحدة في النافذة، وNetKt.describeError بيكمّل بوصف الخطأ الحقيقي لما ترجع فاضي. اتأكدت من الـsmali المفكوك إن NetKt بينادي take.
- Sessions: موجودة ومتقفلة (dual_enabled=false)، مفيش أي حد بيقراها. قواعد الترحيل متختبرة 19/19.
- ما اتأكدش منه: الشيت على جهازه، وإن الرسالة بقت تطلع مرة واحدة فعلاً في تبديل حقيقي.

## v162 self-review (permission toast after a switch)
- السبب: بعد التبديل الأكتيفيتي الجديد كان بيبذر القايمة من memChats (ذاكرة ساكنة فيها صفوف الحساب القديم)، وبعدها prefetchThreads يقرا chats/<id>/messages لكل صف بتوكن الحساب الجديد → السيرفر يرفض (403) → "مش مسموح بالوصول للبيانات دي". وبيخلص لما أول poll ناجح يستبدل الـmap (≈ دورة poll).
- الإصلاح: Rows.clearMem() بيتنده في swap قبل s.save(use)، فالذاكرة الساكنة بتتمسح ومفيش بذر لصفوف حساب تاني. + describeError بيرجع فاضي لأي خطأ أثناء نافذة التبديل بعد الرسالة الواحدة (والـtoast بيتجاهل النص الفاضي أصلاً، فيه isBlank check في UiKt).
- اتأكدت من الـsmali المفكوك: describeError بقى take() ثم "لو النافذة شغالة ارجع فاضي" ثم الخطأ الحقيقي، وRows.clearMem موجودة في dex وبتتنادى من Accounts$12$1 (الـrunnable بتاع swap).
- ما اتأكدش منه: إن الفيديو بقى نضيف على جهازه.

## v163 self-review (loading state and instant rows after a switch)
- إجابة السؤال الأول من الكود: الـlayout كان بيعرض emptyState افتراضياً (مفيش visibility attribute)، وrenderList كان بيوريها لما loadedOnce && chats.isEmpty(). وloadedOnce بيتحط في أول hydrate قبل ما أي بيانات توصل، فخلال التبديل الشاشة كانت بتقول "لسه مفيش محادثات" وهي لسه بتحمّل.
- إجابة السؤال التاني: كاش الحساب الجديد كان بيتقرا بعد الـrecreate جوه onCreate (hydrate)، مش قبله، فأول frame مكانش فيه حاجة.
- الإصلاح: Rows.preload(ctx, destUid) بعد s.save(use) وقبل restart، فالأكتيفيتي الجديد يبذر صفوف الحساب الجديد من الكاش فوراً. + emptyState بقى visibility="gone" في الـlayout، وListState.apply بتقرر: صفوف حقيقية / skeleton / "مفيش محادثات" بعد ما PollStat.getListOkAt() > 0 بس.
- الـskeleton: ٦ صفوف بارتفاع ٦٢dp، دايرة ٣٦dp على اليمين، شريطين بألوان أسطح التطبيق، من غير أي مكتبة أنيميشن ومن غير شغل على الـmain thread زيادة عن بناء الـviews (بيتبني مرة واحدة لكل رسم).
- ما اتأكدش منه: الشكل والسرعة على جهازه.

## v164 self-review (bigger account list)
- كل الأرقام بقت أكبر وبس، مفيش أي تغيير سلوك: صف 62→76dp، أفاتار 36→48dp، اسم 16→17sp، يوزر 13→14sp، دايرة الصح 18→20dp، ودايرة علامة + في صف الإضافة 36→48dp.
- اللي ما اتغيّرش بالطلب: الترتيب الثابت، علامة الصح هي اللي بتتنقل، مفيش صف إضافة لما الحسابين محفوظين (شرط roomForMore زي ما هو)، مفيش إطار حوالين الكونتينر، الفاصل 5% عرض 12dp، النص ملزوق في الأفاتار بفاصل 10dp.
- الفراغ الرأسي جاي من ارتفاع الصف نفسه والمحتوى متوسّط رأسيًا، مش من padding مضاف، فالمسافة فوق وتحت النص متساوية.
- الـrender (sheet-compare-v164.png) اتفتح واتشاف: لوحتين 720px، الصفوف أكبر، النص لازق في الأفاتار 48dp، مفيش إطار ومفيش صف إضافة.
- الـdex اللي في الـAPK اللي اتبعت اتأكدت منه: 76/48/20/17/14 موجودين في Accounts، وpreload وskeleton لسه موجودين (يعني حراسات v163 ما اتمسحوش).
- ما اتأكدش منه: الشكل النهائي على شاشته هو، والـrender مرسوم بنفس الأرقام بس مش مأخوذ من الجهاز.

## v165 self-review (bigger skeleton matching his reference + receipts token)
- الـskeleton بقى على شكل المرجع بالظبط: دايرة على اليمين 41dp (نفس أفاتار الصف الحقيقي)، شريطين على اليمين واحد فوق (231dp×14dp) وواحد تحته (201dp×10dp) بفاصل 8dp، وحبة صغيرة 27dp×10dp على الشمال مركزها على الشريط الأول (مسافة 18dp من فوق). مفيش فواصل، واللون رمادي واحد #2c3134 زي المرجع بدل درجات التيل اللي كانت بتدوب في الخلفية.
- عدد الصفوف بقى بيتحسب من ارتفاع القايمة نفسها (ارتفاع/65 + 1) بدل ٦ ثابتة، فالقايمة بتتملي لآخر الشاشة ومفيش فراغ تحتها. ارتفاع الصف 65dp زي الصف الحقيقي (41 أفاتار + 20 padding + 4 margins) عشان مفيش نقلة لما البيانات توصل.
- العرض بيتقاس من عرض الشاشة (231/201/27 من 360dp) وبيكبر معاها لحد 1.35×، فمش بيتقطع على شاشة ضيقة.
- الدفعات (dlv/rd): التوكن بقى بيتقرا على الـthread اللي بيكتب الإيصال، مش على الـmain. التلات ستيتات: getIdToken، وبعدها تجديد واحد، وبعدها محاولة تانية بعد 600ms، وبعدها سكوت.
- اتأكدت من الـAPK المفكوك: receiptWrite موجود في classes.dex وبيتنادى من الاتنين lambdas، markReceipts مفيهوش Store->token، والـlambda classes بتحمل Store، والـskeleton فيه 0x41 (65) و0x29 (41) و0x12 (18) في classes2.dex.
- ما اتأكدش منه: إن الشكل على شاشته هو، ولا إن الإيصال بيوصل فعلاً بعد ساعة من الخمول (محتاج جهاز).

## v166 self-review (empty state showed over rows that were on screen)
- إجابة السؤال من الكود: النص كان بيتقرر من عدد المحادثات في map الـchats بس. صفوف Clover AI والشات العام مش جوه الـmap، دول صفوف ثابتة بتترسم في نفس القايمة، فالـmap كان 0 والصفحة فيها صفين — والنص بيظهر فوقهم والسبينر شغال.
- الإصلاح: الشرط بقى على الصفوف اللي على الشاشة فعلاً. ListState بقى بيعدّ أطفال القايمة ويستثني صفوف الـskeleton (متعلّمة بـtag "skel")، فلو فيه أي صف حقيقي النص بيتخفي مهما كان الـmap.
- ومعاه: النص ما يظهرش طول ما في تحميل أو refresh شغال — إما EmptyState.done() لسه false، أو الـprogress spinner ظاهر. والـskeleton بيتشال أول ما يبقى فيه صفوف أو التحميل يخلص.
- النص بقى يظهر في حالة واحدة بس: التحميل خلص، مفيش spinner، ومفيش ولا صف على الشاشة.
- اتأكدت من الـAPK المفكوك: ListState فيه realRows وtag "skel" وgetVisibility، والـguards القديمة لسه موجودة.
- ما اتأكدش منه: إنه مش بيظهر على جهازه في الحالة دي، ومش متأكد إنه هيظهر أصلاً في أي حالة تانية لأن صفّي Clover AI والشات العام موجودين دايماً — فعملياً النص ده بقى مش بيظهر خالص. ده يستاهل قرار منه: يا إما يتشال خلاص، يا إما يتكتب تحت الصفين لو عايز يشرح إزاي يبدأ محادثة.

## v167 self-review (ذاكرة القايمة القديمة + شريط سفلي + ملاحظة الموقع)
- الذاكرة الساكنة: بقى ليها uid. Rows.put بيتسجل مع كل كتابة من الأكتيفيتي، وRows.forUid بيرجع الذاكرة بس لو الحساب هو نفسه. seedFromMemory بقى بينادي forUid بدل ما يقرا الحقل مباشرة، فأي صفوف لحساب تاني مستحيل تتبذر — سواء الحساب اتضاف، أو خرج ودخل بحساب جديد، أو دخل من لينك الموقع. وكمان clearMem بيتنده في addSecond (Accounts) وفي مسار الخروج (ProfileActivity وFlow).
- الأداء: القراءة العادية لسه زي ما هي — الحقل الساكن بيتقرا في نفس المكان، بس بعد فحص uid نصّي واحد.
- الشريط السفلي: أربع خانات (المحادثات، جهات الاتصال، الإعدادات، الملف الشخصي) بنفس ترتيب صورته من الشمال لليمين، مكان التابات اللي فوق وشريط الفوتر. الهيدر فضل فيه العنوان بس، والبحث زي ما هو. الخانة النشطة عليها البطاقة الزرقا، والعدّاد مجموع unreadCache الحقيقي (مش رقم مكتوب)، وحرف صاحب الحساب من بروفايله.
- الأيديهات القديمة (tabChats, tabContacts, btnSettings) اتحطت على خانات الشريط، فمسارات الفتح القديمة شغالة زي ما هي في الشاشتين، وملف شخصي بقى له listener في Java.
- الـAPK المفكوك اتأكد منه: الشريط في اللوحتين، مفيش tab_active ولا footer_bar، Nav.install بيتنادى من ListState ومن ContactsActivity، seedFromMemory بينادي forUid، وclearMem في Flow وProfileActivity وAccounts.
- ما اتأكدش منه: الشكل على جهازه، وإن العدّاد بيعرض الرقم الصح مع محادثات حقيقية غير مقروءة، وإن خانة الملف الشخصي المفروض تفتح إيه بالظبط (فتحت ProfileActivity زي الإعدادات، لأن التطبيق فيه شاشة واحدة للاتنين).

## v168 self-review (شريط بستايل التطبيق + شاشة إعدادات + كل زرار بيعمل شغله)
- الستايل: الشريط بقى بألوان التطبيق — البطاقة واللون النشط أخضر (accent_soft)، غير النشط رمادي (muted)، خلفية الشريط bg_mid، العدّاد badge_unread، الصورة avatar_circle. مفيش أزرق في أي حاجة.
- الترتيب بقى RTL زي باقي التطبيق: المحادثات على اليمين، وبعدها جهات الاتصال، الإعدادات، والملف الشخصي على الشمال. اتشال الـlayoutDirection=ltr اللي كان بيقلد المرجع.
- كل خانة بتروح مكانها: المحادثات → القايمة (بـCLEAR_TOP فمفيش نسخة تانية)، جهات الاتصال → ContactsActivity، الإعدادات → SettingsActivity الجديدة، الملف الشخصي → ProfileActivity. الضغط على الشاشة اللي انت فيها مابيعملش حاجة.
- SettingsActivity جديدة: الحسابات (بتفتح شيت الحسابات الموجود نفسه، فيه التبديل والإضافة والشيل)، مفتاح الإشعارات (Notifier.setEnabled/enabled/permitted)، تحديث التطبيق (UpdateRow.start نفسه اللي في شاشة البروفايل)، حول التطبيق (النسخة والكود)، وتسجيل الخروج (نفس مسار Logout.clean + clear + Rows.clearMem + toLogin). الشاشة مبنية بالكود في activity_settings.xml + المحتوى في Java، ومسجلة في المانيفست.
- الشريط موجود على التلات شاشات، والبطاقة بتتنقل حسب الشاشة (Nav.style بتعرف الشاشة من كلاسها).
- اتأكدت من الـAPK المفكوك: SettingsActivity في المانيفست وفي classes2.dex، activity_settings.xml موجود وفيه الشريط، activity_chats.xml مفيهوش layoutDirection=ltr ولا أي لون أزرق، وNav بيربط الأربع خانات.
- ما اتأكدش منه: الشكل على جهازه، وإن شيت الحسابات بيفتح من جوه شاشة الإعدادات (الكود بينادي Accounts.choose اللي بتفتح الشيت، بس محتاج جهاز يتأكد)، ومفتاح الإشعارات على جهاز حقيقي.

## v169 self-review (تسمية تلجرام + رسايل فشل مفهومة)
- التسمية: 7 مواضع في التطبيق و11 في الموقع. اتأكدت من الـAPK المفكوك إن مفيش ولا واحدة من الصيغ القديمة (رقم هاتف / الهاتف المرتبط / ربط الهاتف) لسه موجودة، والخمسة الجديدة موجودة.
- رسايل الفشل: كلاس Fail واحد بيصنّف الفشل (نت / جلسة / سيرفر) وبيرجّع السطر المناسب، فالمنطق مش مكرر. اللي بيفشل في worker بيسجّل، والواجهة بتنادي drain فبتطلع الرسالة مرة واحدة (مع منع تكرار نفس السطر لمدة دقيقة).
- متوصل في: البعت (Outbox.send)، الحذف (ChatActivity$confirmDelete$1$1)، قايمة المحادثات (ChatsActivity$connect$2)، مزامنة جهات الاتصال (ContactsActivity$sync$1 + سطر الحالة)، وتحميل المحادثة (السطر القديم اللي كان بيحط نص الخطأ الإنجليزي اتشال).
- تحديث التطبيق: السطور بقت عربية ومفهومة بدل كود الرد.
- ما اتعملش: تسجيل الإشعارات فشل (محتاج مكان يظهر فيه على الشاشة، مش موجود دلوقتي)، ورسايل تسجيل الدخول (شاشة الدخول في التطبيق بتفتح المتصفح ولها تلات رسايل عربية أصلاً، فمضفتش نسخة تانية).
- ما اتأكدش منه: إن الرسايل بتطلع في اللحظة الصح على جهاز حقيقي.

## v170 self-review (نص الشريط السفلي اتقطع)
- السبب: خانة الشريط كانت بعرض 79dp على شاشة 360dp، وجواها padding 6dp من كل ناحية، فالمتاح للنص 67dp. "الملف الشخصي" عند 10sp بيتقاس 69.6dp بخط Noto Sans Arabic Bold، وبيزيد على أجهزة سامسونج، فبيتقطع.
- الإصلاح: النص 10sp → 9sp، والـpadding جوه الخانة 6dp → 0، والـpadding جوه الشريط 6dp → 2، والنص بقى بعرض الخانة كامل (match_parent) مع maxLines=1 و ellipsize=none و includeFontPadding=false. المتاح بقى 81dp على شاشة 360dp مقابل 62.6dp للنص — هامش واسع حتى لو خط الجهاز أعرض 20%.
- القياس: قست عرض الأربع كلمات بخط Noto Sans Arabic Bold على 10 / 9.5 / 9 / 8.5sp، واخترت 9sp على أساس الرقم مش على أساس التخمين.
- الـrender: اتعمل على 360dp و412dp، والأربع كلمات كاملة في الاتنين من غير نقاط.
- ما اتأكدش منه: الخط الفعلي على جهاز سامسونج بتاعه.

## v171 self-review (الإشعارات والتحديث والخروج في مكان واحد)
- البروفايل بقى فيه بيانات البروفايل بس: الصورة، الاسم، اسم المستخدم، النبذة، الحسابات المرتبطة، تلجرام، حفظ التغييرات، وتبديل الحساب.
- اللي اتشال من البروفايل: صف الإشعارات (المفتاح + سطر الحالة)، صف تحديث التطبيق (الإصدار والحالة وآخر تحقق وزر التحقق)، وزر تسجيل الخروج. التلاتة موجودين في الإعدادات من v168.
- الطريقة: visibility="gone" على التلاتة في activity_profile.xml، مش حذف. السبب: كود الشاشة بيدور على الـids دي (swNotify و updVer/updStatus/updLast/updCheck و btnLogout) وبيوصلها listeners، فلو الحذف يبقى findViewById بيرجع null والـKotlin يرمي. الـgone بيخليهم موجودين للكود ومش ظاهرين للمستخدم.
- شاشة البروفايل وتدفق التعديل زي ما هما، وشيت الحسابات بتفتح من نفس الزر (btnSwitchAccount) بنفس الكود.
- اتأكدت من الـAPK المفكوك: التلاتة عندهم gone، وبروفايل لسه فيه pAv/pName/pUserIn/pBio/linkedBox/phoneBox/btnSave/btnSwitchAccount.
- ما اتأكدش منه: إن مفيش فراغ زيادة في البروفايل على جهازه بعد ما التلات صفوف اتشالوا.

## v172 self-review (تنقل الشريط بقى فوري)
- اللي كان بيحصل قبل: كل ضغطة على خانة كانت بتفتح نسخة جديدة من الشاشة (onCreate كامل: inflate + ربط + قراءة)، وشاشة الإعدادات كانت بتعمل طلب شبكة لملف التحديث أول ما تتفتح، وشاشة البروفايل كانت بتضرب طلبين شبكة (loadProviders و refreshPhone) أول ما تتفتح. يعني دورة كاملة على التابات = 3 نسخ جديدة + 3 طلبات شبكة.
- الإصلاح: كل التابات بقت تفتح بـREORDER_TO_FRONT|SINGLE_TOP (0x20020000) مع launchMode="singleTop" على الأربع شاشات، فالشاشة الموجودة بترجع للمقدمة بحالتها ومفيش onCreate تاني.
- الإعدادات مبقتش تتحقق من التحديث قبل ما تترسم: UpdateRow.auto بتربط الزر وتحط سطر البداية فوراً، وبعد 600ms بتشغّل نفس الفحص في الخلفية مرة واحدة في كل تشغيل للتطبيق، والصف بيتحدث لما الإجابة توصل. الفحص التلقائي فضل موجود، بس بره مسار الفتح.
- اللي متغيّرش: حراسة الصفوف القديمة (seedFromMemory لسه بتنادي Rows.forUid) ورسايل الفشل (Fail لسه متوصلة في Outbox والحذف والقايمة وجهات الاتصال).
- اتأكدت من الـAPK المفكوك: launchMode في الأربع، الـflags 0x20020000 في Nav$1، SettingsActivity فيها arm ومفيش start، وforUid وFail لسه موجودين.
- ما اتأكدش منه: الإحساس على جهازه (مفيش قياس ملي ثانية من غير جهاز).
