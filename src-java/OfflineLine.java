package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.graphics.Color;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * سطر صغير فوق قائمة الشاتس بيقول إن النت راح، وبيختفي لوحده أول ما الشبكة ترجع تشتغل.
 * مش ديجالوج ومش شريط أحمر: سطر هادي بلون النص الثانوي.
 */
public final class OfflineLine {

    /* لغاية ما نثبت إن البعت بيكمل بعد إغلاق التطبيق: السطر بيقول مفيش نت بس، ومش بيوعد */
    private static final String TEXT = "مفيش نت دلوقتي";
    private static final String URL = "https://firestore.googleapis.com/v1/projects/alamchat1/databases/(default)/documents";

    private static TextView bar;
    private static Handler handler;
    private static Runnable tick;
    private static long born;
    private static volatile int probeSeq = 0;
    private static volatile boolean probeDone = false;
    private static volatile int fails = 0;

    private OfflineLine() {
    }

    private static int dp(View v, float d) {
        return Math.round(d * v.getResources().getDisplayMetrics().density);
    }

    public static void install(final Activity a) {
        try {
            if (a == null) {
                return;
            }
            final View anchor = a.findViewById(android.R.id.content);
            if (anchor == null) {
                return;
            }
            anchor.post(new Runnable() {
                public void run() {
                    try {
                        attach(a);
                    } catch (Throwable t) {
                        Log.w("OfflineLine", "attach failed", t);
                    }
                }
            });
        } catch (Throwable t) {
        }
    }

    private static void attach(final Activity a) {
        try {
            ViewGroup content = (ViewGroup) a.findViewById(android.R.id.content);
            if (content == null || content.getChildCount() == 0) {
                return;
            }
            View first = content.getChildAt(0);
            ViewGroup root = first instanceof ViewGroup ? (ViewGroup) first : content;

            if (bar != null && bar.getParent() == root) {
                show(a, offline(a));
                if (tick == null) {
                    start(a);
                }
                return;
            }

            born = SystemClock.uptimeMillis();

            TextView t = new TextView(a);
            t.setText(TEXT);
            t.setTextSize(12f);
            t.setTypeface(Faces.face(a, false));
            t.setTextColor(0xFF9FB2AE);
            t.setGravity(Gravity.CENTER);
            t.setBackgroundColor(0xFF16241F);
            t.setPadding(dp(t, 12), dp(t, 6), dp(t, 12), dp(t, 6));
            t.setVisibility(View.GONE);

            int at = root.getChildCount() > 0 ? 1 : 0;
            if (root instanceof LinearLayout) {
                root.addView(t, at, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            } else {
                root.addView(t, new ViewGroup.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            }
            bar = t;
            show(a, offline(a));
            start(a);
            Log.i("OfflineLine", "bar added, children=" + root.getChildCount());
        } catch (Throwable t) {
            Log.w("OfflineLine", "bar not added", t);
        }
    }

    private static void start(final Activity a) {
        try {
            if (handler != null && tick != null) {
                handler.removeCallbacks(tick);
            }
            handler = new Handler(Looper.getMainLooper());
            tick = new Runnable() {
                public void run() {
                    try {
                        if (bar == null || !bar.isAttachedToWindow()) {
                            /* الشاشة اتقفلت: السؤال يتوقف خلاص ومش بيعيد نفسه */
                            stop();
                            return;
                        }
                        boolean sysOff = offline(a);
                        if (sysOff) {
                            show(a, true);
                        } else {
                            probe(a);
                        }
                        Log.i("OfflineLine", "tick sysOff=" + sysOff + " attached=" + bar.isAttachedToWindow()
                                + " vis=" + bar.getVisibility());
                        handler.postDelayed(this, 15000);
                    } catch (Throwable t) {
                    }
                }
            };
            handler.postDelayed(tick, 2500);
        } catch (Throwable t) {
        }
    }

    /** بيتنده من أي مكان عنده معلومة أكيد إن الطلب فشل. */
    public static void set(final Activity a, final boolean off) {
        try {
            new Handler(Looper.getMainLooper()).post(new Runnable() {
                public void run() {
                    show(a, off);
                }
            });
        } catch (Throwable t) {
        }
    }

    /** بيتنده من onDestroy: مفيش سؤال تاني بعد ما الشاشة تروح. */
    public static void stop() {
        try {
            if (handler != null && tick != null) {
                handler.removeCallbacks(tick);
            }
            tick = null;
        } catch (Throwable t) {
        }
    }

    private static void show(Activity a, boolean off) {
        try {
            if (bar == null) {
                return;
            }
            if (bar.getParent() == null) {
                install(a);
                return;
            }
            if (off && SystemClock.uptimeMillis() - born < 2000) {
                /* أول ثانيتين بعد ما الشاشة تفتح: مفيش سطر، عشان ميرمشش ويختفي */
                bar.setVisibility(View.GONE);
                return;
            }
            bar.setVisibility(off ? View.VISIBLE : View.GONE);
        } catch (Throwable t) {
        }
    }

    /**
     * الاختبار الحقيقي: الشبكة موجودة بس السيرفر مش بيرد. أي رد (حتى 401) معناه إن فيه اتصال،
     * وأي استثناء معناه إن مفيش. ده اللي بيمسك الواي فاي المتصل بلا نت.
     */
    private static void probe(final Activity a) {
        try {
            final int seq = ++probeSeq;
            probeDone = false;
            final long start = SystemClock.uptimeMillis();
            /* ميعاد نهائي: لو مفيش رد خلال 6 ثواني يبقى مفيش اتصال، حتى لو الاسم لسه بيتحل */
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                public void run() {
                    try {
                        if (seq == probeSeq && !probeDone) {
                            fails++;
                            Log.i("OfflineLine", "probe timeout, fails=" + fails);
                            if (fails >= 2) {
                                show(a, true);
                            }
                        }
                    } catch (Throwable t) {
                    }
                }
            }, 6000);
            new Thread(new Runnable() {
                public void run() {
                    final boolean ok = answers();
                    try {
                        new Handler(Looper.getMainLooper()).post(new Runnable() {
                            public void run() {
                                try {
                                    if (seq != probeSeq) {
                                        return;
                                    }
                                    probeDone = true;
                                    if (ok) {
                                        fails = 0;
                                    } else {
                                        fails++;
                                    }
                                    Log.i("OfflineLine", "probe answered=" + ok + " fails=" + fails
                                            + " in " + (SystemClock.uptimeMillis() - start) + "ms");
                                    /* سطر واحد غلط بيبان كدبة: لازم فشلتين ورا بعض */
                                    if (ok) {
                                        show(a, false);
                                    } else if (fails >= 2) {
                                        show(a, true);
                                    }
                                } catch (Throwable t) {
                                }
                            }
                        });
                    } catch (Throwable t) {
                    }
                }
            }).start();
        } catch (Throwable t) {
        }
    }

    private static boolean answers() {
        java.net.HttpURLConnection c = null;
        try {
            java.net.URL u = new java.net.URL(URL);
            c = (java.net.HttpURLConnection) u.openConnection();
            c.setConnectTimeout(4000);
            c.setReadTimeout(4000);
            c.setRequestMethod("GET");
            c.setRequestProperty("Accept", "application/json");
            int code = c.getResponseCode();
            /* الرد لازم يبقى من السيرفر نفسه: كود متوقع وجسم JSON. صفحة بروكسي أو كابتيف مش دليل نت */
            String head = "";
            try {
                java.io.InputStream in = code >= 400 ? c.getErrorStream() : c.getInputStream();
                if (in != null) {
                    byte[] buf = new byte[64];
                    int n = in.read(buf);
                    if (n > 0) {
                        head = new String(buf, 0, n, "UTF-8").trim();
                    }
                    in.close();
                }
            } catch (Throwable t) {
            }
            /* أي رد من السيرفر نفسه (2xx أو 4xx) معناه إن فيه اتصال؛ الشكل مش مهم */
            boolean real = code >= 200 && code < 500;
            String flat = head.replace('\n', ' ').replace('\r', ' ').replace('\t', ' ');
            if (flat.length() > 40) {
                flat = flat.substring(0, 40);
            }
            Log.i("OfflineLine", "probe code=" + code + " head=[" + flat + "] real=" + real);
            return real;
        } catch (Throwable t) {
            return false;
        } finally {
            try {
                if (c != null) {
                    c.disconnect();
                }
            } catch (Throwable t) {
            }
        }
    }

    /** شبكة موجودة بس مش بتوصل لحاجة = أوفلاين. */
    private static boolean offline(Activity a) {
        try {
            ConnectivityManager cm = (ConnectivityManager) a.getSystemService(Context.CONNECTIVITY_SERVICE);
            if (cm == null) {
                return false;
            }
            Network n = cm.getActiveNetwork();
            if (n == null) {
                return true;
            }
            NetworkCapabilities c = cm.getNetworkCapabilities(n);
            if (c == null) {
                return false;
            }
            if (!c.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)) {
                return true;
            }
            return !c.hasCapability(NetworkCapabilities.NET_CAPABILITY_VALIDATED);
        } catch (Throwable t) {
            return false;
        }
    }

    static int color(int c) {
        return Color.argb(255, Color.red(c), Color.green(c), Color.blue(c));
    }
}
