package com.cloverchat.app;

import android.Manifest;
import android.app.Activity;
import android.content.pm.PackageManager;
import android.media.MediaPlayer;
import android.media.MediaRecorder;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Base64;
import android.util.Log;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;

import org.json.JSONObject;

import java.io.File;

/**
 * The mic button and the two bars above the composer: recording, preview, send.
 *
 * Contract with the website (cloverchat/cloverchat.github.io, voice.js):
 *   audio document  chats/{chatId}/voice/{voiceId} = {b64, mime, dur, size, uid, ts}
 *   message field   voice = {id, mime, dur, size}
 *   when the audio document cannot be written the site falls back to carrying the
 *   audio inside the message: voice = {id:"", mime, dur, size, data:"data:<mime>;base64,..."}
 * This class does the same, so a voice message sent from the app opens on the site
 * and the other way round.
 */
public final class VoiceUi {

    private static final String TAG = "CloverChat";
    private static final int REQ_MIC = 0x0c01;

    private final Activity act;
    private final Handler h = new Handler(Looper.getMainLooper());

    private View mic, recBar, prevBar, dot;
    private TextView recTimer, prevTimer, hint;
    private ImageView prevIcon;

    private MediaRecorder rec;
    private File file;
    private long startedAt;
    private int durMs;
    private MediaPlayer preview;
    private boolean previewing;
    private boolean sending;
    private boolean stopAtLimit;
    private Runnable ticker;

    private VoiceUi(Activity a) {
        this.act = a;
    }

    /** Called from ChatActivity.onCreate. Never throws into the activity. */
    public static void attach(Activity a) {
        if (a == null) return;
        try {
            VoiceUi v = new VoiceUi(a);
            if (!v.bind()) return;
            v.wire();
        } catch (Throwable t) {
            Log.w(TAG, "voice composer not attached: " + t);
        }
    }

    private boolean bind() {
        mic = act.findViewById(Voice.id(act, "btnMic"));
        if (mic == null) return false;
        recBar = act.findViewById(Voice.id(act, "voiceRecBar"));
        prevBar = act.findViewById(Voice.id(act, "voicePrevBar"));
        recTimer = (TextView) act.findViewById(Voice.id(act, "voiceTimer"));
        prevTimer = (TextView) act.findViewById(Voice.id(act, "voicePrevTimer"));
        hint = (TextView) act.findViewById(Voice.id(act, "voiceHint"));
        dot = act.findViewById(Voice.id(act, "voiceDot"));
        prevIcon = (ImageView) act.findViewById(Voice.id(act, "voicePreviewIcon"));
        return true;
    }

    private void wire() {
        mic.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) { onMic(); }
        });
        click("voiceCancel", new View.OnClickListener() {
            public void onClick(View v) { cancelAll(true); }
        });
        click("voiceStop", new View.OnClickListener() {
            public void onClick(View v) { stopRec(); }
        });
        click("voiceDiscard", new View.OnClickListener() {
            public void onClick(View v) { cancelAll(false); }
        });
        click("voicePreviewPlay", new View.OnClickListener() {
            public void onClick(View v) { togglePreview(); }
        });
        click("voiceSend", new View.OnClickListener() {
            public void onClick(View v) { send(); }
        });
    }

    private void click(String name, View.OnClickListener l) {
        View v = act.findViewById(Voice.id(act, name));
        if (v != null) v.setOnClickListener(l);
    }

    /* ---------------- recording ---------------- */

    private boolean mayRecord() {
        if (Build.VERSION.SDK_INT < 23) return true;
        try {
            return act.checkSelfPermission(Manifest.permission.RECORD_AUDIO) == PackageManager.PERMISSION_GRANTED;
        } catch (Throwable t) {
            return true;
        }
    }

    private void onMic() {
        if (sending) return;
        if (!mayRecord()) {
            try {
                act.requestPermissions(new String[]{Manifest.permission.RECORD_AUDIO}, REQ_MIC);
            } catch (Throwable t) {
                Log.w(TAG, "permission request failed: " + t);
            }
            Voice.toast(act, "لازم تسمح للميكروفون عشان تبعت رسالة صوتية — دوس على الميكروفون تاني بعد الموافقة");
            return;
        }
        if (rec != null) {
            stopRec();
            return;
        }
        startRec();
    }

    private void startRec() {
        discardPreview();
        File dir = act.getCacheDir();
        file = new File(dir, "voice-" + System.currentTimeMillis() + ".m4a");
        MediaRecorder r = new MediaRecorder();
        try {
            r.setAudioSource(MediaRecorder.AudioSource.MIC);
            r.setOutputFormat(MediaRecorder.OutputFormat.MPEG_4);
            r.setAudioEncoder(MediaRecorder.AudioEncoder.AAC);
            r.setAudioSamplingRate(16000);
            r.setAudioChannels(1);
            r.setAudioEncodingBitRate(24000);
            r.setOutputFile(file.getAbsolutePath());
            r.prepare();
            r.start();
        } catch (Throwable t) {
            Log.w(TAG, "recorder start failed: " + t);
            try { r.release(); } catch (Throwable ignored) { }
            file = null;
            Voice.toast(act, "تعذر بدء التسجيل: " + shortReason(t));
            return;
        }
        rec = r;
        startedAt = System.currentTimeMillis();
        stopAtLimit = false;
        durMs = 0;
        if (recBar != null) recBar.setVisibility(View.VISIBLE);
        if (prevBar != null) prevBar.setVisibility(View.GONE);
        if (recTimer != null) recTimer.setText("0:00");
        if (hint != null) hint.setText("جارٍ التسجيل…");
        startTicker();
    }

    private void startTicker() {
        stopTicker();
        ticker = new Runnable() {
            public void run() {
                if (rec == null) return;
                int ms = (int) (System.currentTimeMillis() - startedAt);
                if (recTimer != null) recTimer.setText(Voice.mmss(ms));
                if (hint != null) {
                    int left = (Voice.MAX_MS - ms) / 1000;
                    hint.setText(left <= 15 ? ("فاضل " + Math.max(0, left) + " ثانية") : "جارٍ التسجيل…");
                }
                if (ms >= Voice.MAX_MS) {
                    stopAtLimit = true;
                    stopRec();
                    return;
                }
                h.postDelayed(this, 200);
            }
        };
        h.postDelayed(ticker, 200);
    }

    private void stopTicker() {
        if (ticker != null) {
            h.removeCallbacks(ticker);
            ticker = null;
        }
    }

    private void stopRec() {
        if (rec == null) return;
        MediaRecorder r = rec;
        rec = null;
        stopTicker();
        durMs = (int) (System.currentTimeMillis() - startedAt);
        boolean ok = true;
        try {
            r.stop();
        } catch (Throwable t) {
            ok = false;
            Log.w(TAG, "recorder stop failed: " + t);
        }
        try { r.release(); } catch (Throwable ignored) { }

        long len = file == null ? 0 : file.length();
        if (!ok || file == null || len <= 0 || durMs < 800) {
            discardPreview();
            if (recBar != null) recBar.setVisibility(View.GONE);
            Voice.toast(act, "التسجيل قصير جدًا — اضغط مرة تانية وسجّل شوية أطول");
            return;
        }
        if (len > Voice.MAX_BYTES) {
            discardPreview();
            if (recBar != null) recBar.setVisibility(View.GONE);
            Voice.toast(act, "التسجيل طويل أوي — خليه أقل من ٣ دقايق");
            return;
        }
        if (recBar != null) recBar.setVisibility(View.GONE);
        if (prevBar != null) prevBar.setVisibility(View.VISIBLE);
        if (prevTimer != null) prevTimer.setText(Voice.mmss(durMs));
        if (stopAtLimit) Voice.toast(act, "وصلنا الحد الأقصى ٣ دقايق");
    }

    /* ---------------- preview ---------------- */

    private void togglePreview() {
        if (file == null) return;
        if (preview == null) {
            try {
                MediaPlayer p = new MediaPlayer();
                p.setDataSource(file.getAbsolutePath());
                p.prepare();
                preview = p;
                p.setOnCompletionListener(new MediaPlayer.OnCompletionListener() {
                    public void onCompletion(MediaPlayer mp) {
                        previewing = false;
                        paintPreview();
                        if (prevTimer != null) prevTimer.setText(Voice.mmss(durMs));
                    }
                });
            } catch (Throwable t) {
                Voice.toast(act, "تعذر تشغيل التسجيل");
                return;
            }
        }
        try {
            if (preview.isPlaying()) {
                preview.pause();
                previewing = false;
            } else {
                preview.start();
                previewing = true;
                startPreviewTicker();
            }
        } catch (Throwable t) {
            Voice.toast(act, "تعذر تشغيل التسجيل");
            previewing = false;
        }
        paintPreview();
    }

    private void startPreviewTicker() {
        h.post(new Runnable() {
            public void run() {
                if (preview == null || !previewing) return;
                try {
                    if (prevTimer != null) prevTimer.setText(Voice.mmss(preview.getCurrentPosition()));
                } catch (Throwable ignored) { }
                h.postDelayed(this, 200);
            }
        });
    }

    private void paintPreview() {
        if (prevIcon == null) return;
        int play = act.getResources().getIdentifier("ic_play", "drawable", act.getPackageName());
        int pause = act.getResources().getIdentifier("ic_pause", "drawable", act.getPackageName());
        prevIcon.setImageResource(previewing ? pause : play);
    }

    private void discardPreview() {
        if (preview != null) {
            try { preview.stop(); } catch (Throwable ignored) { }
            try { preview.release(); } catch (Throwable ignored) { }
            preview = null;
        }
        previewing = false;
        if (file != null) {
            try { file.delete(); } catch (Throwable ignored) { }
            file = null;
        }
        durMs = 0;
        if (prevBar != null) prevBar.setVisibility(View.GONE);
        if (prevTimer != null) prevTimer.setText("0:00");
    }

    private void cancelAll(boolean fromRecordBar) {
        if (rec != null) {
            MediaRecorder r = rec;
            rec = null;
            stopTicker();
            try { r.stop(); } catch (Throwable ignored) { }
            try { r.release(); } catch (Throwable ignored) { }
        }
        if (recBar != null) recBar.setVisibility(View.GONE);
        discardPreview();
        if (!fromRecordBar) Voice.toast(act, "اتلغى التسجيل");
    }

    /* ---------------- send ---------------- */

    private void send() {
        if (sending || file == null || durMs <= 0) return;
        final File f = file;
        final int dur = durMs;
        sending = true;
        if (prevBar != null) prevBar.setAlpha(0.5f);
        new Thread(new Runnable() {
            public void run() {
                try {
                    upload(f, dur);
                } catch (Throwable t) {
                    Log.w(TAG, "voice send failed: " + t);
                    Voice.toast(act, "تعذر إرسال الرسالة الصوتية — جرّب تاني");
                    h.post(new Runnable() {
                        public void run() {
                            sending = false;
                            if (prevBar != null) prevBar.setAlpha(1f);
                        }
                    });
                }
            }
        }, "voice-send").start();
    }

    private void upload(File f, int dur) throws Exception {
        byte[] bytes = Voice.read(f);
        if (bytes == null || bytes.length == 0) {
            Voice.toast(act, "تعذر قراءة التسجيل — جرّب تاني");
            sending = false;
            h.post(new Runnable() { public void run() { if (prevBar != null) prevBar.setAlpha(1f); } });
            return;
        }
        String b64 = Base64.encodeToString(bytes, Base64.NO_WRAP);
        String chatId = ChatActivity.access$getChatId$p((ChatActivity) act);
        Store store = Store.Companion.get(act);
        String uid = store.getUid();
        String token = store.token();
        String vid = Fs.INSTANCE.newId();

        JSONObject voice = new JSONObject();
        voice.put("id", vid);
        voice.put("mime", Voice.MIME);
        voice.put("dur", dur);
        voice.put("size", bytes.length);

        boolean stored = false;
        if (chatId != null && chatId.length() > 0 && token != null && token.length() > 0) {
            try {
                JSONObject doc = new JSONObject();
                doc.put("b64", b64);
                doc.put("mime", Voice.MIME);
                doc.put("dur", dur);
                doc.put("size", bytes.length);
                doc.put("uid", uid == null ? "" : uid);
                doc.put("ts", System.currentTimeMillis());
                Fs.INSTANCE.set("chats/" + chatId + "/voice/" + vid, token, doc);
                stored = true;
            } catch (Throwable t) {
                Log.w(TAG, "voice document refused, carrying the audio in the message: " + t);
            }
        }
        if (!stored) {
            if (bytes.length > Voice.MAX_INLINE) {
                Voice.toast(act, "تعذر رفع التسجيل والملف كبير إنه يتبعت جوه الرسالة — جرّب تسجيل أقصر");
                sending = false;
                h.post(new Runnable() { public void run() { if (prevBar != null) prevBar.setAlpha(1f); } });
                return;
            }
            voice.put("id", "");
            voice.put("data", "data:" + Voice.MIME + ";base64," + b64);
        }

        final JSONObject msg = new JSONObject();
        msg.put("text", "");
        msg.put("voice", voice);

        h.post(new Runnable() {
            public void run() {
                try {
                    ChatActivity.access$sendMessage((ChatActivity) act, msg);
                    sending = false;
                    if (prevBar != null) prevBar.setAlpha(1f);
                    discardPreview();
                } catch (Throwable t) {
                    Log.w(TAG, "send message failed: " + t);
                    sending = false;
                    if (prevBar != null) prevBar.setAlpha(1f);
                    Voice.toast(act, "تعذر إرسال الرسالة الصوتية — جرّب تاني");
                }
            }
        });
    }

    private static String shortReason(Throwable t) {
        String m = t == null ? "" : String.valueOf(t.getMessage());
        if (m.length() > 80) m = m.substring(0, 80);
        return m;
    }
}
