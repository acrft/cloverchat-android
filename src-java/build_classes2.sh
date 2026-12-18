#!/bin/bash
set -e
S=/tmp/jsrc/stub/com/alamchat/app
mkdir -p "$S"
cat > "$S/KeepAliveService.java" <<'EOF'
package com.alamchat.app;
public class KeepAliveService extends android.app.Service {
    public static final Companion Companion = new Companion();
    public android.os.IBinder onBind(android.content.Intent i) { return null; }
    public void repost() { }
    public static final class Companion {
        public void start(android.content.Context c) { }
        public void stop(android.content.Context c) { }
        public void schedule(android.content.Context c) { }
    }
}
EOF
cat > "$S/ServiceStat.java" <<'EOF'
package com.alamchat.app;
public final class ServiceStat {
    public static final ServiceStat INSTANCE = null;
    public boolean getRunning() { return true; }
    public void setRunning(boolean r) { }
}
EOF
D8=/tmp/apk/bt/android-14/lib/d8.jar
AJAR=/tmp/apk/p34/android-34/android.jar
cd /tmp/jsrc
rm -rf /tmp/jout/stub /tmp/jout/cls /tmp/jout/dex
mkdir -p /tmp/jout/stub /tmp/jout/cls /tmp/jout/dex
echo "--- stubs ---"
java -jar /tmp/ecj.jar -source 1.8 -target 1.8 -nowarn -encoding UTF-8 -cp "$AJAR" -d /tmp/jout/stub \
  "$S/R.java" "$S/Notifier.java" "$S/ContactsActivity.java" "$S/Updater.java" "$S/ImgCache.java" "$S/Avatars.java" "$S/Users.java" \
  "$S/Cache.java" "$S/Worker.java" "$S/Store.java" "$S/Rtdb.java" "$S/Fb.java" "$S/Fs.java" "$S/Flow.java" "$S/UiKt.java" "$S/ChatsActivity.java" "$S/ChatActivity.java" "$S/ProfileActivity.java" "$S/KeepAliveService.java" "$S/ServiceStat.java" "$S/PollStat.java" "$S/FsPoller.java" stub/android/widget/photopicker/*.java stub/androidx/lifecycle/*.java stub/com/google/common/util/concurrent/ListenableFuture.java /tmp/jsrc/stub/com/google/firebase/messaging/FirebaseMessaging.java /tmp/jsrc/stub/com/google/android/gms/tasks/Task.java /tmp/jsrc/stub/com/google/android/gms/tasks/OnCompleteListener.java /tmp/jsrc/stub/androidx/core/content/FileProvider.java 2>&1 | tee /tmp/jout/ecj-stub.log | tail -5
[ "${PIPESTATUS[0]}" -eq 0 ] || { echo "COMPILE FAILED (stubs) — see /tmp/jout/ecj-stub.log" >&2; tail -40 /tmp/jout/ecj-stub.log >&2; exit 1; }
echo "--- real ---"
java -jar /tmp/ecj.jar -source 1.8 -target 1.8 -nowarn -encoding UTF-8 -cp "$AJAR:/tmp/jout/stub:/tmp/pp/j:/tmp/jout/cx.jar" -d /tmp/jout/cls \
  Faces.java LinkedRows.java UpdateRow.java AvatarGuard.java AccountTapGuard.java Switching.java NotifIcon.java NotifyTags.java NotifyKeeper.java NotifyReturn.java Install.java Logout.java Handoff.java Delivered.java Stamp.java ChatCache.java Render.java Sessions.java Rows.java EmptyState.java ListState.java Accounts.java Nav.java NavAvatar.java SearchFocus.java BioLine.java SessionGuard.java WhatsNew.java WakeOnUpdate.java SessionVerdict.java SettingsActivity.java Fail.java SaveFail.java BackBtn.java Bidi.java CrashReport.java Dlg.java NotifRow.java Marks.java AvatarFill.java PeerOpen.java Stripes.java StripeAnim.java Foreground.java Alive.java Pace.java Prefetch.java AttachSheet.java ProfilePhoto.java FullPhoto.java BadgeMenu.java OfflineLine.java ProfileFace.java LocalName.java DeviceAccount.java AuthActivity.java DownNotif.java GridSink.java EmbeddedGrid.java stub/androidx/core/util/Consumer.java cxr/androidx/camera/view/R.java Live.java Background.java ServiceToggle.java $EXTRA_SRC 2>&1 | tee /tmp/jout/ecj-real.log | tail -10
[ "${PIPESTATUS[0]}" -eq 0 ] || { echo "COMPILE FAILED (real sources) — see /tmp/jout/ecj-real.log" >&2; tail -30 /tmp/jout/ecj-real.log >&2; exit 1; }
[ "${PIPESTATUS[0]}" -eq 0 ] || { echo "COMPILE FAILED (real) — see /tmp/jout/ecj-real.log" >&2; tail -40 /tmp/jout/ecj-real.log >&2; exit 1; }
ls /tmp/jout/cls/com/alamchat/app/ | head -3
echo "--- class presence ---"
for c in BackBtn Pace Prefetch Live Background ServiceToggle SettingsActivity UpdateRow Install Nav Fail SaveFail Bidi Stripes StripeAnim ListState Rows EmptyState Accounts Sessions ChatCache Render CrashReport NotifRow Marks AvatarFill PeerOpen; do
  [ -f "/tmp/jout/cls/com/alamchat/app/$c.class" ] || { echo "COMPILE CHECK FAILED: $c.class missing from the build" >&2; exit 1; }
done
echo "--- d8 ---"
java -cp "$D8" com.android.tools.r8.D8 --min-api 21 --release --lib "$AJAR" --classpath /tmp/jout/stub \
  --output /tmp/jout/dex $(find /tmp/jout/cls -name "*.class") /tmp/jout/pp.jar /tmp/jout/cx.jar 2>&1 | tee /tmp/jout/ecj-stub.log | tail -5
[ "${PIPESTATUS[0]}" -eq 0 ] || { echo "COMPILE FAILED (stubs) — see /tmp/jout/ecj-stub.log" >&2; tail -40 /tmp/jout/ecj-stub.log >&2; exit 1; }
cp /tmp/jout/dex/classes.dex /tmp/jout/classes2.dex
ls -la /tmp/jout/classes2.dex
