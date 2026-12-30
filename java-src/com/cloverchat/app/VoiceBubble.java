package com.cloverchat.app;

import android.app.Activity;
import android.graphics.Color;
import android.media.MediaPlayer;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;

import org.json.JSONObject;

import java.io.File;

/**
 * The player inside a voice bubble: play/pause, a seek bar, and the duration.
 *
 * The audio comes either from the message itself (voice.data, a data: URI) or from
 * chats/{chatId}/voice/{voiceId} - the same two places the website looks.
 */
public final class VoiceBubble {

    private static final String TAG = "CloverChat";
    private static final String TAG_PLAYER = "ccVoicePlayer";
    private static MediaPlayer current;

    private VoiceBubble() {
    }

    /** Called at the end of ChatActivity.addBubble for every message. Never throws.
     *  The row that was just added is the last child of the messages list. */
    public static void onBubble(Activity act, String chatId, JSONObject msg) {
        if (act == null || msg == null) return;
        try {
            JSONObject v = msg.optJSONObject("voice");
            if (v == null) return;
            View list = act.findViewById(Voice.id(act, "msgs"));
            if (!(list instanceof ViewGroup)) return;
            ViewGroup msgs = (ViewGroup) list;
            if (msgs.getChildCount() == 0) return;
            View row = msgs.getChildAt(msgs.getChildCount() - 1);
            if (!(row instanceof ViewGroup)) return;
            ViewGroup bubble = findBubble((ViewGroup) row);
            if (bubble == null) return;
            if (findTagged(bubble) != null) return;
            bubble.addView(player(act, v, chatId));
        } catch (Throwable t) {
            Log.w(TAG, "voice bubble failed: " + t);
        }
    }

    private static View findTagged(ViewGroup g) {
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            if (TAG_PLAYER.equals(c.getTag())) return c;
            if (c instanceof ViewGroup) {
                View r = findTagged((ViewGroup) c);
                if (r != null) return r;
            }
        }
        return null;
    }

    /** The bubble is the child of the row that carries the long-press actions. */
    private static ViewGroup findBubble(ViewGroup row) {
        ViewGroup fallback = null;
        for (int i = 0; i < row.getChildCount(); i++) {
            View c = row.getChildAt(i);
            if (!(c instanceof ViewGroup)) continue;
            if (c.hasOnLongClickListeners()) return (ViewGroup) c;
            if (fallback == null) fallback = (ViewGroup) c;
        }
        return fallback;
    }

    private static View player(final Activity act, final JSONObject v, final String chatId) {
        final int dur = v.optInt("dur", 0);

        final LinearLayout box = new LinearLayout(act);
        box.setTag(TAG_PLAYER);
        box.setOrientation(LinearLayout.HORIZONTAL);
        box.setGravity(Gravity.CENTER_VERTICAL);
        box.setPadding(0, dp(act, 6), 0, 0);

        final ImageView btn = new ImageView(act);
        btn.setImageResource(icon(act, "ic_play"));
        btn.setContentDescription("تشغيل الرسالة الصوتية");
        LinearLayout.LayoutParams bp = new LinearLayout.LayoutParams(dp(act, 34), dp(act, 34));
        box.addView(btn, bp);

        final SeekBar seek = new SeekBar(act);
        seek.setMax(1000);
        seek.setProgress(0);
        LinearLayout.LayoutParams sp = new LinearLayout.LayoutParams(0, dp(act, 34), 1f);
        sp.leftMargin = dp(act, 8);
        sp.rightMargin = dp(act, 8);
        box.addView(seek, sp);

        final TextView time = new TextView(act);
        time.setTextColor(Color.parseColor("#a1b4b6"));
        time.setTextSize(11f);
        time.setText(Voice.mmss(dur));
        box.addView(time, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final Handler h = new Handler(Looper.getMainLooper());
        final MediaPlayer[] mp = new MediaPlayer[1];
        final boolean[] loading = new boolean[1];

        final Runnable progress = new Runnable() {
            public void run() {
                MediaPlayer p = mp[0];
                if (p == null) return;
                try {
                    int pos = p.getCurrentPosition();
                    int total = p.getDuration();
                    if (total > 0) seek.setProgress((int) (1000L * pos / total));
                    time.setText(Voice.mmss(p.isPlaying() ? pos : total));
                    if (p.isPlaying()) h.postDelayed(this, 250);
                } catch (Throwable ignored) { }
            }
        };

        btn.setOnClickListener(new View.OnClickListener() {
            public void onClick(View w) {
                MediaPlayer p = mp[0];
                if (p == null) {
                    if (loading[0]) return;
                    loading[0] = true;
                    load(act, v, chatId, new Ready() {
                        public void ready(File f) {
                            loading[0] = false;
                            try {
                                MediaPlayer np = new MediaPlayer();
                                np.setDataSource(f.getAbsolutePath());
                                np.prepare();
                                mp[0] = np;
                                np.setOnCompletionListener(new MediaPlayer.OnCompletionListener() {
                                    public void onCompletion(MediaPlayer done) {
                                        btn.setImageResource(icon(act, "ic_play"));
                                        seek.setProgress(0);
                                        time.setText(Voice.mmss(dur));
                                    }
                                });
                                play(act, np, btn, h, progress);
                            } catch (Throwable t) {
                                Log.w(TAG, "voice playback failed: " + t);
                                Voice.toast(act, "تعذر تشغيل التسجيل");
                            }
                        }

                        public void failed() {
                            loading[0] = false;
                            Voice.toast(act, "تعذر تحميل التسجيل");
                        }
                    });
                    return;
                }
                try {
                    if (p.isPlaying()) {
                        p.pause();
                        btn.setImageResource(icon(act, "ic_play"));
                        h.removeCallbacks(progress);
                    } else {
                        play(act, p, btn, h, progress);
                    }
                } catch (Throwable t) {
                    Voice.toast(act, "تعذر تشغيل التسجيل");
                }
            }
        });

        seek.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            public void onProgressChanged(SeekBar s, int value, boolean fromUser) {
                if (!fromUser) return;
                MediaPlayer p = mp[0];
                if (p == null) return;
                try {
                    int total = p.getDuration();
                    if (total > 0) p.seekTo((int) ((long) total * value / 1000));
                    time.setText(Voice.mmss(p.getCurrentPosition()));
                } catch (Throwable ignored) { }
            }

            public void onStartTrackingTouch(SeekBar s) { }

            public void onStopTrackingTouch(SeekBar s) { }
        });

        return box;
    }

    private static void play(Activity act, MediaPlayer p, ImageView btn, Handler h, Runnable progress) {
        if (current != null && current != p) {
            try { current.pause(); } catch (Throwable ignored) { }
        }
        current = p;
        p.start();
        btn.setImageResource(icon(act, "ic_pause"));
        h.post(progress);
    }

    private interface Ready {
        void ready(File f);
        void failed();
    }

    private static void load(final Activity act, final JSONObject v, final String chatId, final Ready cb) {
        final String id = v.optString("id", "");
        final String inline = v.optString("data", "");
        String key = id.length() > 0 ? id : Integer.toHexString(inline.hashCode());
        final File cache = new File(act.getCacheDir(), "vmsg-" + key + ".m4a");
        if (cache.exists() && cache.length() > 0) {
            cb.ready(cache);
            return;
        }
        new Thread(new Runnable() {
            public void run() {
                byte[] bytes = null;
                try {
                    if (inline.length() > 0) {
                        bytes = Voice.b64(inline);
                    } else if (id.length() > 0) {
                        Store store = Store.Companion.get(act);
                        JSONObject doc = Fs.INSTANCE.getDoc("chats/" + chatId + "/voice/" + id, store.token());
                        if (doc != null) bytes = Voice.b64(doc.optString("b64", ""));
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "voice download failed: " + t);
                }
                if (bytes == null || bytes.length == 0) {
                    final Ready r = cb;
                    new Handler(Looper.getMainLooper()).post(new Runnable() {
                        public void run() { r.failed(); }
                    });
                    return;
                }
                Voice.write(cache, bytes);
                final Ready r = cb;
                new Handler(Looper.getMainLooper()).post(new Runnable() {
                    public void run() {
                        if (cache.exists() && cache.length() > 0) r.ready(cache);
                        else r.failed();
                    }
                });
            }
        }, "voice-load").start();
    }

    private static int icon(Activity a, String name) {
        return a.getResources().getIdentifier(name, "drawable", a.getPackageName());
    }

    private static int dp(Activity a, int v) {
        return (int) (v * a.getResources().getDisplayMetrics().density + 0.5f);
    }
}
