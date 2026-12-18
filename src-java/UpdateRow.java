package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.view.View;
import android.widget.ProgressBar;
import android.widget.TextView;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import org.json.JSONObject;

public final class UpdateRow {

    private static final String MANIFEST = "https://cloverchat.github.io/update.json";
    private static final String PREFS = "cloverchat_ui";
    private static final String KEY_OK = "upd_ok_at";

    static volatile String manifestUrl = MANIFEST;

    private static volatile String pending = null;
    private static volatile String pendingUrl = "";
    private static volatile String pendingAlt = "";
    private static volatile String pendingMd5 = "";
    private static volatile long pendingSize = 0L;
    private static volatile String pendingName = "";

    public static void bind(final Activity a) {
        try {
            TextView ver = (TextView) a.findViewById(R.id.updVer);
            final TextView status = (TextView) a.findViewById(R.id.updStatus);
            final TextView last = (TextView) a.findViewById(R.id.updLast);
            final TextView btn = (TextView) a.findViewById(R.id.updCheck);
            final ProgressBar bar = (ProgressBar) a.findViewById(
                    a.getResources().getIdentifier("updBar", "id", a.getPackageName()));
            final TextView pct = (TextView) a.findViewById(
                    a.getResources().getIdentifier("updPct", "id", a.getPackageName()));
            if (ver == null || status == null || btn == null) {
                return;
            }
            ver.setText("الإصدار " + versionName(a) + " (" + versionCode(a) + ")");
            if (last != null) {
                long t = prefs(a).getLong(KEY_OK, 0L);
                last.setText(t == 0L ? "" : "آخر تحقق ناجح: " + stamp(t));
            }
            btn.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    if (Install.isRunning()) {
                        Install.cancel();
                        return;
                    }
                    if (dropIfAlreadyInstalled(a)) {
                        status.setText("أنت على أحدث إصدار (" + versionName(a) + ")");
                        btn.setText("تحقق");
                        return;
                    }
                    if (Install.hasVerified(a, pendingMd5)
                            || (pending == null && Install.hasFile(a))) {
                        if (!Install.canInstall(a)) {
                            status.setText("محتاج تسمح لـ\u2066CloverChat\u2069 إنه يثبّت التطبيقات من الشاشة اللي هتفتح، وبعدها اضغط تثبيت تاني.");
                            Install.openInstallSettings(a);
                            setInstallReady(a, btn);
                            return;
                        }
                        String why = Install.installNow(a);
                        setInstallReady(a, btn);
                        status.setText(why == null ? "افتح المثبّت واتبع الخطوات" : why);
                        return;
                    }
                    if (pending != null) {
                        Install.alt = pendingAlt;
                        Install.setExpect(pendingMd5, pendingSize);
                        Install.start(a, pendingUrl, pendingMd5, status, btn, bar, pct);
                        return;
                    }
                    start(a, status, last, btn);
                }
            });
            /* الصف بيتابع التنزيل اللي في الخلفية من غير ما يطلب حاجة: النسبة، وبعدها زرار تثبيت */
            final Runnable tick = new Runnable() {
                public void run() {
                    try {
                        if (a.isFinishing()) {
                            return;
                        }
                        if (!Install.isRunning() && Prefetch.isRunning()) {
                            String line = Prefetch.progressLine();
                            if (line.length() > 0) {
                                status.setText(line);
                            }
                            int p = Prefetch.progressPct();
                            if (bar != null) {
                                bar.setVisibility(View.VISIBLE);
                                if (p >= 0) {
                                    bar.setIndeterminate(false);
                                    bar.setProgress(p);
                                } else {
                                    bar.setIndeterminate(true);
                                }
                            }
                            if (pct != null) {
                                String d = Prefetch.progressDetail();
                                if (d.length() > 0) {
                                    pct.setText(d);
                                    pct.setVisibility(View.VISIBLE);
                                }
                            }
                        }
                    } catch (Throwable t) {
                    }
                    try {
                        btn.postDelayed(this, 800L);
                    } catch (Throwable t) {
                    }
                }
            };
            btn.postDelayed(tick, 800L);
        } catch (Throwable t) {
        }
    }

    /** "CloverChat v213 (4.93)" -> "4.93": الزرار بياخد رقم الإصدار بس */
    static String niceVersion(String raw, String tag) {
        try {
            if (raw != null) {
                java.util.regex.Matcher m = java.util.regex.Pattern
                        .compile("(\\d+\\.\\d+(?:\\.\\d+)?)").matcher(raw);
                if (m.find()) {
                    return m.group(1);
                }
            }
        } catch (Throwable t) {
        }
        return tag != null ? tag.replace("v", "") : "";
    }

    /** الزرار بقى تثبيت: الملف نزل واتأكد، ومفيش أي تنزيل تاني */
    static void setInstallReady(Activity a, TextView btn) {
        try {
            if (btn == null) {
                return;
            }
            btn.setText("تثبيت");
            btn.setEnabled(true);
        } catch (Throwable t) {
        }
    }

    /** يرجع الزرار لنصه الثابت بعد أي تنزيل، بدل ما يفضل على إلغاء */
    static void resetButton(Activity a, TextView btn) {
        try {
            if (btn == null) {
                return;
            }
            if (pending != null && Install.hasVerified(a, pendingMd5)) {
                btn.setText("تثبيت");
            } else if (pending != null) {
                btn.setText("تحديث");
            } else {
                btn.setText("تحقق");
            }
            btn.setEnabled(true);
        } catch (Throwable t) {
        }
    }

    static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, 0);
    }

    static String stamp(long ms) {
        try {
            return new SimpleDateFormat("dd/MM HH:mm", Locale.US).format(new Date(ms));
        } catch (Throwable t) {
            return "";
        }
    }

    static String versionName(Activity a) {
        try {
            return a.getPackageManager().getPackageInfo(a.getPackageName(), 0).versionName;
        } catch (Throwable t) {
            return "?";
        }
    }

    static int versionCode(Activity a) {
        try {
            return a.getPackageManager().getPackageInfo(a.getPackageName(), 0).versionCode;
        } catch (Throwable t) {
            return 0;
        }
    }

    /** يوصّل زر التحقق ويحط سطر البداية، من غير أي طلب شبكة على الفتح */
    static void arm(final Activity a, final TextView status, final TextView last, final TextView btn) {
        arm(a, status, last, btn, null, null);
    }

    static void arm(final Activity a, final TextView status, final TextView last, final TextView btn,
                    final ProgressBar bar, final TextView pct) {
        try {
            pending = null;
            /* الحساب في قائمة حسابات الجهاز: بنتأكد منه كل مرة الشاشة تفتح */
            try {
                DeviceAccount.ensure(a);
            } catch (Throwable t) {
            }
            /* ملف قديم لنفس الإصدار المتثبت: يتشال قبل ما الصف يتعرض */
            if (dropIfAlreadyInstalled(a)) {
                status.setText("أنت على أحدث إصدار (" + versionName(a) + ")");
            } else {
                status.setText("لسه ما اتحققناش من التحديث");
            }
            btn.setText("تحقق");
            btn.setEnabled(true);
            btn.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    if (Install.isRunning()) {
                        Install.cancel();
                        return;
                    }
                    if (Install.hasVerified(a, pendingMd5)
                            || (pending == null && Install.hasFile(a))) {
                        if (!Install.canInstall(a)) {
                            status.setText("محتاج تسمح لـ\u2066CloverChat\u2069 إنه يثبّت التطبيقات من الشاشة اللي هتفتح، وبعدها اضغط تثبيت تاني.");
                            Install.openInstallSettings(a);
                            setInstallReady(a, btn);
                            return;
                        }
                        String why = Install.installNow(a);
                        setInstallReady(a, btn);
                        status.setText(why == null ? "افتح المثبّت واتبع الخطوات" : why);
                        return;
                    }
                    if (pending != null) {
                        Install.alt = pendingAlt;
                        Install.setExpect(pendingMd5, pendingSize);
                        Install.start(a, pendingUrl, pendingMd5, status, btn, bar, pct);
                        return;
                    }
                    start(a, status, last, btn);
                }
            });
        } catch (Throwable t) {
        }
    }

    /**
     * لو الملف اللي على الجهاز بتاع نفس الإصدار اللي متثبت (أو أقدم)، يبقى مفيش تحديث:
     * بنمسح الملف عشان الصف ميعرضش "تثبيت" لإصدار هو أصلاً شغال عليه.
     */
    static boolean dropIfAlreadyInstalled(Activity a) {
        try {
            java.io.File f = Prefetch.ready(a);
            if (f == null || !f.exists() || f.length() <= 0L) {
                return false;
            }
            android.content.pm.PackageInfo pi = a.getPackageManager()
                    .getPackageArchiveInfo(f.getAbsolutePath(), 0);
            if (pi == null) {
                return false;
            }
            int have = versionCode(a);
            if (have >= pi.versionCode) {
                Install.wipe(f);
                return true;
            }
        } catch (Throwable t) {
        }
        return false;
    }

    /** مرة واحدة في كل تشغيل: الشاشة بتترسم الأول، وبعدها الفحص في الخلفية لوحده */
    private static volatile boolean autoChecked = false;
    private static volatile long autoAt = 0L;

    private static final int UPD_NOTIF_ID = 0x5550;

    /** إشعار واحد بس للتحديث: كل نسخة أحدث بتستبدل اللي قبلها، ومش بيتكرر لنفس النسخة */

    /**
     * فحص تحديث تلقائي: أول ما التطبيق يفتح، وكل 3 ساعات على الأكثر.
     * مش بينزّل حاجة — لو في نسخة أحدث بيطلع إشعار، والتنزيل لما هو يقبل.
     */
    public static void autoCheck(final android.app.Activity a) {
        if (a == null) {
            return;
        }
        try {
            long last = prefs(a).getLong("upd_auto_at", 0L);
            long now = System.currentTimeMillis();
            if (now - last < 3L * 3600L * 1000L) {
                return;
            }
            prefs(a).edit().putLong("upd_auto_at", now).apply();
            final int installed = versionCode(a);
            new Thread(new Runnable() {
                public void run() {
                    try {
                        Result f = fetch(installed);
                        if (f != null && f.state == 1) {
                            notifyNew(a, f.tag);
                        }
                    } catch (Throwable t) {
                    }
                }
            }).start();
        } catch (Throwable t) {
        }
    }

    static void notifyNew(Context c, String tag) {
        if (c == null || tag == null || tag.length() == 0) {
            return;
        }
        try {
            SharedPreferences p = prefs(c);
            if (tag.equals(p.getString("upd_notified", ""))) {
                return;
            }
            if (android.os.Build.VERSION.SDK_INT >= 33
                    && c.checkSelfPermission("android.permission.POST_NOTIFICATIONS")
                    != android.content.pm.PackageManager.PERMISSION_GRANTED) {
                return;
            }
            android.app.NotificationManager nm = (android.app.NotificationManager)
                    c.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm == null) {
                return;
            }
            String ch = "updates";
            if (android.os.Build.VERSION.SDK_INT >= 26) {
                android.app.NotificationChannel nch = new android.app.NotificationChannel(
                        ch, "تحديثات التطبيق", android.app.NotificationManager.IMPORTANCE_DEFAULT);
                nch.setShowBadge(true);
                nm.createNotificationChannel(nch);
            }
            android.content.Intent open = new android.content.Intent(c, SettingsActivity.class);
            open.setFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK
                    | android.content.Intent.FLAG_ACTIVITY_CLEAR_TOP);
            int flags = android.os.Build.VERSION.SDK_INT >= 23
                    ? android.app.PendingIntent.FLAG_UPDATE_CURRENT | android.app.PendingIntent.FLAG_IMMUTABLE
                    : android.app.PendingIntent.FLAG_UPDATE_CURRENT;
            android.app.PendingIntent pi = android.app.PendingIntent.getActivity(c, 0, open, flags);
            int icon = 0;
            try {
                icon = c.getResources().getIdentifier("ic_clover", "drawable", c.getPackageName());
            } catch (Throwable t) {
            }
            if (icon == 0) {
                icon = android.R.drawable.stat_notify_sync;
            }
            android.app.Notification.Builder b;
            if (android.os.Build.VERSION.SDK_INT >= 26) {
                b = new android.app.Notification.Builder(c, ch);
            } else {
                b = new android.app.Notification.Builder(c);
                b.setPriority(android.app.Notification.PRIORITY_DEFAULT);
            }
            b.setSmallIcon(icon)
                    .setContentTitle("فيه نسخة جديدة من CloverChat")
                    .setContentText("الإصدار " + tag + " جاهز — دوس للتحديث")
                    .setAutoCancel(true)
                    .setContentIntent(pi);
            nm.notify(UPD_NOTIF_ID, b.build());
            p.edit().putString("upd_notified", tag).apply();
        } catch (Throwable t) {
        }
    }

    static void auto(final Activity a, final TextView status, final TextView last, final TextView btn) {
        auto(a, status, last, btn, null, null);
    }

    static void auto(final Activity a, final TextView status, final TextView last, final TextView btn,
                     final ProgressBar bar, final TextView pct) {
        arm(a, status, last, btn, bar, pct);
        long since = System.currentTimeMillis() - autoAt;
        if (autoChecked && since < 20000L) {
            return;
        }
        autoChecked = true;
        autoAt = System.currentTimeMillis();
        try {
            new android.os.Handler(android.os.Looper.getMainLooper()).postDelayed(new Runnable() {
                public void run() {
                    try {
                        if (a.isFinishing()) {
                            return;
                        }
                        start(a, status, last, btn);
                    } catch (Throwable t) {
                    }
                }
            }, 600L);
        } catch (Throwable t) {
        }
    }

    /**
     * بعد إلغاء التنزيل: مفيش تنزيل شغال، التحديث لسه متاح، والصف بيعرض "تحقق" من جديد.
     * النقطة على تاب الإعدادات تنطفي، والسطر مايجيش فيه "يوجد إصدار أحدث" من الفحص القديم.
     */
    static void afterCancel(Activity a, TextView status, TextView btn, ProgressBar bar, TextView pct) {
        try {
            pending = null;
            pendingUrl = "";
            pendingAlt = "";
            pendingMd5 = "";
            pendingName = "";
            if (bar != null) {
                bar.setProgress(0);
                bar.setVisibility(View.GONE);
            }
            if (pct != null) {
                pct.setVisibility(View.GONE);
            }
            if (status != null) {
                status.setText("مفيش تنزيل شغال — التحديث لسه متاح، اضغط تحقق");
            }
            if (btn != null) {
                btn.setText("تحقق");
                btn.setEnabled(true);
            }
            SharedPreferences.Editor e = prefs(a).edit();
            e.putBoolean("upd_new", false);
            e.apply();
            Nav.refresh(a);
        } catch (Throwable t) {
        }
    }

    /** فحص التحديث مرة واحدة في كل تشغيل، من غير أي نافذة ولا إشعار: النتيجة نقطة على تاب الإعدادات */
    private static volatile boolean kicked = false;

    public static void kick(final Activity a) {
        if (a == null || kicked) {
            return;
        }
        kicked = true;
        try {
            new Thread(new Runnable() {
                public void run() {
                    Result r = null;
                    try {
                        r = fetch(versionCode(a));
                    } catch (Throwable t) {
                        r = null;
                    }
                    final boolean hasNew = r != null && r.state == 1;
                    if (hasNew) {
                        /* التطبيق اتفتح وفيه نسخة أحدث: ننزّلها في الخلفية بهدوء */
                        try {
                            Prefetch.start(a, r.apk, r.apkAlt, r.md5);
                        } catch (Throwable t) {
                        }
                    }
                    try {
                        SharedPreferences.Editor e = prefs(a).edit();
                        e.putBoolean("upd_new", hasNew);
                        if (hasNew) {
                            notifyNew(a, r.tag);
                            e.putString("upd_tag", r.tag);
                            e.putString("upd_body", r.note);
                            e.putLong(KEY_OK, System.currentTimeMillis());
                        }
                        e.apply();
                    } catch (Throwable t) {
                    }
                    try {
                        a.runOnUiThread(new Runnable() {
                            public void run() {
                                Nav.refresh(a);
                            }
                        });
                    } catch (Throwable t) {
                    }
                }
            }).start();
        } catch (Throwable t) {
        }
    }

    static void start(final Activity a, final TextView status, final TextView last, final TextView btn) {
        pending = null;
        try {
            btn.setEnabled(false);
        } catch (Throwable t) {
        }
        /* سطر واحد بس بيقول جارٍ التحقق: حالة الصف. الزرار بيتقفل وبس، من غير ما يكرر نفس الكلمة */
        status.setText("جارٍ التحقق…");
        final int installed = versionCode(a);
        new Thread(new Runnable() {
            public void run() {
                Result r;
                try {
                    r = fetch(installed);
                } catch (Throwable t) {
                    r = new Result();
                    r.state = 4;
                }
                final Result f = r;
                a.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            btn.setEnabled(true);
                            if (f.state == 0) {
                                long now = System.currentTimeMillis();
                                pending = null;
                                pendingUrl = "";
                                pendingMd5 = "";
                                pendingName = "";
                                status.setText("أنت على أحدث إصدار (" + versionName(a) + ")");
                                btn.setText("تحقق");
                                SharedPreferences.Editor e = prefs(a).edit();
                                e.putLong(KEY_OK, now);
                                e.putBoolean("upd_new", false);
                                e.apply();
                                if (last != null) {
                                    last.setText("آخر تحقق ناجح: " + stamp(now));
                                }
                                Nav.refresh(a);
                            } else if (f.state == 1) {
                                pending = f.tag;
                                pendingUrl = f.apk;
                                pendingAlt = f.apkAlt;
                                pendingMd5 = f.md5;
                                pendingSize = f.size;
                                /* الاسم كان بيتصفر ومحدش بيحطه، فالسطر كان بيطلع "إصدار جديد:  (v257)" */
                                pendingName = f.versionName == null ? "" : f.versionName.trim();
                                String sizeBit = f.size > 0 ? " · " + Install.bytesText(f.size) : "";
                                status.setText((pendingName.length() == 0
                                        ? "إصدار جديد (" + f.tag + ")"
                                        : "إصدار جديد: " + pendingName + " (" + f.tag + ")") + sizeBit);
                                Install.setExpect(f.md5, f.size);
                                boolean hot = Install.hasVerified(a, f.md5);
                                if (hot) {
                                    btn.setText("تثبيت");
                                } else {
                                    btn.setText("تحديث");
                                }
                                if (!hot) {
                                    Prefetch.start(a, f.apk, f.apkAlt, f.md5);
                                }
                                SharedPreferences.Editor e = prefs(a).edit();
                                e.putLong(KEY_OK, System.currentTimeMillis());
                                e.putBoolean("upd_new", true);
                                notifyNew(a, f.tag);
                                e.putString("upd_tag", f.tag);
                                e.putString("upd_body", f.note);
                                e.apply();
                                if (last != null) {
                                    last.setText("آخر تحقق ناجح: " + stamp(System.currentTimeMillis()));
                                }
                                Nav.refresh(a);
                            } else if (f.state == 5) {
                                pending = null;
                                status.setText("فيه إصدار أحدث " + f.tag + " بس مفيهوش رابط APK");
                                btn.setText("تحقق");
                            } else if (f.state == 2) {
                                pending = null;
                                status.setText("مش قادر أتأكد من التحديث دلوقتي — مفيش نت");
                                btn.setText("تحقق");
                            } else if (f.state == 3) {
                                pending = null;
                                status.setText("مش قادر أتأكد من التحديث دلوقتي، جرّب تاني");
                                btn.setText("تحقق");
                            } else {
                                pending = null;
                                status.setText("مش قادر أتأكد من التحديث دلوقتي، جرّب تاني");
                                btn.setText("تحقق");
                            }
                        } catch (Throwable t) {
                        }
                    }
                });
            }
        }).start();
    }

    static final class Result {
        int state;
        int code;
        int version;
        String versionName = "";
        String tag = "";
        String apk = "";
        String apkAlt = "";
        String note = "";
        String md5 = "";
        long size = 0L;
        String detail = "";
    }

    static final String API = "https://api.github.com/repos/acrft/cloverchat-android/releases/latest";

    /** نفس العنوان، بس قابل للتوجيه في الاختبار عشان مايخرجش على الشبكة */
    static String apiUrl = API;

    static volatile int ghCode = 0;

    /** Primary source: the public GitHub release. Null when it cannot be used. */
    static Result fromGithub(int installed) {
        String body;
        try {
            body = get(apiUrl);
        } catch (Throwable t) {
            return null;
        }
        ghCode = lastCode;
        if (body == null) {
            return null;
        }
        JSONObject o;
        try {
            o = new JSONObject(body);
        } catch (Throwable t) {
            return null;
        }
        String tag = o.optString("tag_name", "");
        int v = tagVersion(tag);
        if (v <= 0) {
            return null;
        }
        Result r = new Result();
        r.version = v;
        r.tag = "v" + v;
        r.versionName = o.optString("name", "");
        /* ملاحظة الريليز على GitHub بالإنجليزي: بنسيبها فاضية والنص بييجي من ملاحظة الموقع العربي */
        r.note = "";
        String url = "";
        org.json.JSONArray arr = o.optJSONArray("assets");
        if (arr != null) {
            for (int i = 0; i < arr.length(); i++) {
                JSONObject a = arr.optJSONObject(i);
                if (a == null) {
                    continue;
                }
                if (a.optString("name", "").toLowerCase(Locale.US).endsWith(".apk")) {
                    url = a.optString("browser_download_url", "");
                    break;
                }
            }
        }
        r.apk = url;
        if (v <= installed) {
            r.state = 0;
            return r;
        }
        if (url.length() == 0) {
            r.state = 5;
            return r;
        }
        try {
            Result s = fromSite(installed);
            if (s != null && s.version == v) {
                if (s.note != null && s.note.length() > 0) {
                    r.note = s.note;
                }
                if (s.md5.length() > 0) {
                    r.md5 = s.md5;
                }
                if (s.versionName.length() > 0) {
                    r.versionName = s.versionName;
                }
            }
        } catch (Throwable t) {
        }
        r.state = 1;
        return r;
    }

    /** Fallback source: the site manifest, which also carries the md5. */
    static Result fromSite(int installed) {
        Result r = new Result();
        try {
            String body = get(manifestUrl);
            r.code = lastCode;
            if (body == null) {
                r.state = 3;
                return r;
            }
            JSONObject o = new JSONObject(body);
            r.version = o.optInt("version", 0);
            r.versionName = o.optString("versionName", "");
            r.apk = o.optString("apk", "");
            r.apkAlt = o.optString("apkAlt", "");
            r.note = o.optString("note", "");
            r.md5 = o.optString("md5", "");
            r.size = o.optLong("size", 0L);
            if (r.version <= 0) {
                r.state = 4;
                return r;
            }
            r.tag = "v" + r.version;
            if (r.version <= installed) {
                r.state = 0;
            } else if (r.apk.length() == 0) {
                r.state = 5;
            } else {
                r.state = 1;
            }
            return r;
        } catch (java.net.UnknownHostException e) {
            r.state = 2;
        } catch (java.io.IOException e) {
            r.state = 2;
        } catch (Throwable t) {
            r.state = 4;
        }
        return r;
    }

    static int tagVersion(String tag) {
        try {
            StringBuilder d = new StringBuilder();
            for (int i = 0; i < tag.length(); i++) {
                char c = tag.charAt(i);
                if (c >= '0' && c <= '9') {
                    d.append(c);
                } else if (d.length() > 0) {
                    break;
                }
            }
            if (d.length() == 0) {
                return 0;
            }
            return Integer.parseInt(d.toString());
        } catch (Throwable t) {
            return 0;
        }
    }

    /** الموقع الأول: نسخة الCDN بنفس الmd5، ولو نسخة GitHub أحدث نروح للريليس. */
    static Result fetch(int installed) {
        Result s = null;
        String siteErr = "";
        try {
            s = fromSite(installed);
        } catch (Throwable t) {
            siteErr = shortErr(t);
        }
        boolean siteOk = s != null && s.state <= 1 && s.version > 0;
        Result g = null;
        String ghErr = "";
        try {
            g = fromGithub(installed);
        } catch (Throwable t) {
            ghErr = shortErr(t);
        }
        if (ghErr.length() == 0 && g == null) {
            ghErr = "رد " + ghCode;
        }
        boolean ghOk = g != null && g.state <= 1 && g.version > 0;
        /* نفس النسخة؟ الموقع بيكسب: الCDN أسرع من أصل الريليس */
        if (siteOk && (!ghOk || s.version >= g.version)) {
            return s;
        }
        if (ghOk) {
            if (g.detail.length() == 0 && siteErr.length() > 0) {
                g.detail = "الموقع: " + siteErr;
            }
            return g;
        }
        if (siteOk) {
            return s;
        }
        Result r = new Result();
        r.state = 2;
        String why = siteErr.length() > 0 ? siteErr : (s == null ? "مفيش رد" : "رد " + s.code);
        r.detail = "الموقع: " + why + " / GitHub: " + ghErr;
        return r;
    }

    static String shortErr(Throwable t) {
        if (t instanceof java.net.UnknownHostException) {
            return "مفيش اتصال";
        }
        if (t instanceof java.net.SocketTimeoutException) {
            return "انتهى الوقت";
        }
        return t.getClass().getSimpleName();
    }

    static volatile int lastCode = 0;

    static String get(String url) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(4000);
        c.setReadTimeout(5000);
        c.setInstanceFollowRedirects(true);
        c.setRequestProperty("Cache-Control", "no-cache");
        c.setRequestProperty("User-Agent", "CloverChat");
        int code = c.getResponseCode();
        lastCode = code;
        if (code != 200) {
            c.disconnect();
            return null;
        }
        StringBuilder sb = new StringBuilder();
        BufferedReader r = new BufferedReader(new InputStreamReader(c.getInputStream(), "UTF-8"));
        String line;
        while ((line = r.readLine()) != null) {
            sb.append(line);
            sb.append('\n');
        }
        r.close();
        c.disconnect();
        return sb.toString();
    }
}
