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

    private static final String MANIFEST = "https://cloverchat-dl.eldinalam91.workers.dev/update.json";
    private static final String MANIFEST_ALT = "https://cloverchat.github.io/update.json";
    private static final String PREFS = "cloverchat_ui";
    private static final String KEY_OK = "upd_ok_at";

    static volatile String manifestUrl = MANIFEST;

    /* ── صف التحديث: حالة واحدة بس، ومفيش نص بيفضل من محاولة قديمة ── */

    static final int S_IDLE = 0;
    static final int S_CHECKING = 1;
    static final int S_AVAILABLE = 2;
    static final int S_DOWNLOADING = 3;
    static final int S_READY = 4;
    static final int S_FAILED = 5;

    private static volatile String pending = null;
    private static volatile String pendingUrl = "";
    private static volatile String pendingAlt = "";
    private static volatile String pendingMd5 = "";
    private static volatile String pendingName = "";
    private static volatile int pendingCode = 0;

    private static volatile int state = S_IDLE;
    private static volatile String reason = "";
    private static volatile int asked = 0;
    private static volatile long askedAt = 0L;

    static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, 0);
    }

    static String stamp(long ms) {
        try {
            java.text.SimpleDateFormat f = new java.text.SimpleDateFormat("d/M HH:mm", java.util.Locale.US);
            return f.format(new java.util.Date(ms));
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

    /** "CloverChat v209 (4.89)" -> "4.89": الزرار بيعرض الإجراء والرقم بس */
    static String niceVersion(String raw, int code) {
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
        return "4." + code;
    }

    static int versionCode(Activity a) {
        try {
            return a.getPackageManager().getPackageInfo(a.getPackageName(), 0).versionCode;
        } catch (Throwable t) {
            return 0;
        }
    }

    /** كل اللي الصف بيقوله بيتحسب من الحالة الحالية، مفيش نص قديم بيفضل */
    static void draw(final Activity a, final TextView status, final TextView last,
                     final TextView btn, final ProgressBar bar, final TextView pct) {
        try {
            if (last != null) {
                last.setText("");
                last.setVisibility(View.GONE);
            }
            final int st = state;
            final boolean busy = st == S_DOWNLOADING;
            if (bar != null) {
                bar.setVisibility(busy ? View.VISIBLE : View.GONE);
            }
            if (pct != null) {
                pct.setVisibility(busy ? View.VISIBLE : View.GONE);
            }
            if (status != null) {
                if (st == S_IDLE) {
                    status.setText("");
                } else if (st == S_CHECKING) {
                    status.setText("بيدوّر على تحديث…");
                } else if (st == S_AVAILABLE) {
                    status.setText("");
                } else if (st == S_DOWNLOADING) {
                    String line = Prefetch.progressLine();
                    status.setText(line.length() > 0 ? line : "بيتحمّل…");
                } else if (st == S_READY) {
                    status.setText("التحديث اتنزّل — دوس تثبيت");
                } else {
                    status.setText(reason);
                }
            }
            if (btn != null) {
                if (st == S_IDLE || st == S_CHECKING) {
                    btn.setVisibility(View.GONE);
                    btn.setEnabled(false);
                } else {
                    btn.setVisibility(View.VISIBLE);
                    btn.setEnabled(true);
                    if (st == S_DOWNLOADING) {
                        btn.setText("إلغاء");
                    } else if (st == S_READY) {
                        btn.setText("تثبيت " + pendingName);
                    } else if (st == S_FAILED) {
                        btn.setText(pending == null ? "تحقق تاني" : "تحديث إلى " + pendingName);
                    } else {
                        btn.setText("تحديث إلى " + pendingName);
                    }
                }
            }
            if (busy && bar != null) {
                int p = Prefetch.progressPct();
                if (Install.isRunning()) {
                    bar.setIndeterminate(false);
                } else if (p >= 0) {
                    bar.setIndeterminate(false);
                    bar.setProgress(p);
                } else {
                    bar.setIndeterminate(true);
                }
            }
            if (busy && pct != null) {
                String d = Prefetch.progressDetail();
                pct.setText(d.length() > 0 ? d : "");
            }
        } catch (Throwable t) {
        }
    }

    /** الزرار الوحيد في الصف، وسلوكه بيتحدد من الحالة */
    private static void wire(final Activity a, final TextView status, final TextView last,
                             final TextView btn, final ProgressBar bar, final TextView pct) {
        try {
            btn.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    try {
                        if (state == S_DOWNLOADING) {
                            Install.cancel();
                            return;
                        }
                        /* مش بنثق في اللي في دماغنا: بنقرا المانيفست دلوقتي ونتصرف على اللي رجع */
                        tap(a, status, last, btn, bar, pct);
                    } catch (Throwable t) {
                    }
                }
            });
        } catch (Throwable t) {
        }
    }

    /** بيقيس الحقيقة كل نص ثانية: تنزيل خلص، ولا تثبيت مانفعش */
    private static void ticker(final Activity a, final TextView status, final TextView last,
                               final TextView btn, final ProgressBar bar, final TextView pct) {
        try {
            btn.postDelayed(new Runnable() {
                public void run() {
                    try {
                        if (a.isFinishing()) {
                            return;
                        }
                        if (state == S_AVAILABLE && (Prefetch.isRunning() || Install.isRunning())) {
                            state = S_DOWNLOADING;
                        } else if (state == S_DOWNLOADING && !Prefetch.isRunning() && !Install.isRunning()) {
                            if (pendingMd5 != null && Prefetch.readyFor(a, pendingMd5)) {
                                state = S_READY;
                                reason = "";
                            } else if (reason.length() > 0) {
                                state = S_FAILED;
                            } else {
                                state = S_FAILED;
                                reason = "التنزيل وقف — جرّب تاني";
                            }
                        } else if (state == S_READY && asked > 0 && versionCode(a) < asked
                                && System.currentTimeMillis() - askedAt > 8000L) {
                            state = S_FAILED;
                            reason = Install.canInstall(a)
                                    ? "التثبيت ماتمّ — جرّب تاني"
                                    : "الجهاز مش سامح للتطبيق يثبّت — دوس وهنفتحلك السماح";
                            Ladder.showRecovery(a);
                        }
                        Ladder.afterPermission(a);
                        draw(a, status, last, btn, bar, pct);
                    } catch (Throwable t) {
                    }
                    try {
                        btn.postDelayed(this, 600L);
                    } catch (Throwable t) {
                    }
                }
            }, 600L);
        } catch (Throwable t) {
        }
    }

    /** الصف في شاشة الملف الشخصي: سطر النسخة، وبعده نفس الزرار لو الشاشة فيها الصف كامل */
    public static void bind(final Activity a) {
        try {
            TextView ver = (TextView) a.findViewById(R.id.updVer);
            TextView status = (TextView) a.findViewById(R.id.updStatus);
            TextView last = (TextView) a.findViewById(R.id.updLast);
            TextView btn = (TextView) a.findViewById(R.id.updCheck);
            ProgressBar bar = (ProgressBar) a.findViewById(
                    a.getResources().getIdentifier("updBar", "id", a.getPackageName()));
            TextView pct = (TextView) a.findViewById(
                    a.getResources().getIdentifier("updPct", "id", a.getPackageName()));
            if (ver != null) {
                ver.setText("الإصدار " + versionName(a) + " (" + versionCode(a) + ")");
            }
            if (status != null && btn != null) {
                wire(a, status, last, btn, bar, pct);
                draw(a, status, last, btn, bar, pct);
            }
        } catch (Throwable t) {
        }
    }

    static void arm(final Activity a, final TextView status, final TextView last, final TextView btn) {
        arm(a, status, last, btn, null, null);
    }

    static void arm(final Activity a, final TextView status, final TextView last, final TextView btn,
                    final ProgressBar bar, final TextView pct) {
        wire(a, status, last, btn, bar, pct);
        draw(a, status, last, btn, bar, pct);
    }

    /** مرة واحدة في كل تشغيل: الشاشة بتترسم الأول، وبعدها الفحص في الخلفية لوحده */
    private static volatile boolean autoChecked = false;

    static void auto(final Activity a, final TextView status, final TextView last, final TextView btn) {
        auto(a, status, last, btn, null, null);
    }

    static void auto(final Activity a, final TextView status, final TextView last, final TextView btn,
                     final ProgressBar bar, final TextView pct) {
        arm(a, status, last, btn, bar, pct);
        ticker(a, status, last, btn, bar, pct);
        if (autoChecked) {
            return;
        }
        autoChecked = true;
        try {
            new android.os.Handler(android.os.Looper.getMainLooper()).postDelayed(new Runnable() {
                public void run() {
                    try {
                        if (a.isFinishing()) {
                            return;
                        }
                        check(a, status, last, btn, bar, pct);
                    } catch (Throwable t) {
                    }
                }
            }, 400L);
        } catch (Throwable t) {
        }
    }

    /** الفحص: مفيش نص "ناجح"، ومفيش نسخة بتتعرض غير لو اتأكد إنها أحدث من اللي على الجهاز */
    static void check(final Activity a, final TextView status, final TextView last,
                      final TextView btn, final ProgressBar bar, final TextView pct) {
        final int installed = versionCode(a);
        state = S_CHECKING;
        reason = "";
        draw(a, status, last, btn, bar, pct);
        new Thread(new Runnable() {
            public void run() {
                Result r;
                try {
                    r = fetch(installed);
                } catch (Throwable t) {
                    r = null;
                }
                final Result f = r;
                a.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            if (f == null) {
                                state = S_FAILED;
                                reason = "مش قادر أتأكد من التحديث دلوقتي";
                            } else if (f.state == 1 && f.version > installed) {
                                pending = f.tag;
                                pendingUrl = f.apk;
                                pendingAlt = f.apkAlt;
                                pendingMd5 = f.md5;
                                pendingName = niceVersion(f.versionName, f.version);
                                pendingCode = f.version;
                                reason = "";
                                if (Prefetch.readyFor(a, pendingMd5)) {
                                    state = S_READY;
                                } else {
                                    state = S_AVAILABLE;
                                    Prefetch.start(a, f.apk, f.apkAlt, f.md5);
                                }
                                SharedPreferences.Editor e = prefs(a).edit();
                                e.putLong(KEY_OK, System.currentTimeMillis());
                                e.putBoolean("upd_new", true);
                                e.putString("upd_tag", f.tag);
                                e.apply();
                            } else if (f.state == 0 || (f.state == 1 && f.version <= installed)) {
                                pending = null;
                                pendingUrl = "";
                                pendingMd5 = "";
                                state = S_IDLE;
                                reason = "";
                                SharedPreferences.Editor e = prefs(a).edit();
                                e.putLong(KEY_OK, System.currentTimeMillis());
                                e.putBoolean("upd_new", false);
                                e.remove("upd_tag");
                                e.apply();
                            } else if (f.state == 5) {
                                state = S_FAILED;
                                reason = "فيه إصدار أحدث بس مفيهوش رابط تحميل";
                            } else if (f.state == 2) {
                                state = S_FAILED;
                                reason = "مفيش نت — مش قادر أتأكد من التحديث";
                            } else {
                                state = S_FAILED;
                                reason = "مش قادر أتأكد من التحديث دلوقتي";
                            }
                            Nav.refresh(a);
                            draw(a, status, last, btn, bar, pct);
                        } catch (Throwable t) {
                        }
                    }
                });
            }
        }).start();
    }

    /** عند الدوس: قراءة جديدة للمانيفست، وبعدها التنزيل أو التثبيت حسب اللي رجع */
    static void tap(final Activity a, final TextView status, final TextView last,
                    final TextView btn, final ProgressBar bar, final TextView pct) {
        final int installed = versionCode(a);
        state = S_CHECKING;
        reason = "";
        draw(a, status, last, btn, bar, pct);
        new Thread(new Runnable() {
            public void run() {
                Result f;
                try {
                    f = fetch(installed);
                } catch (Throwable t) {
                    f = null;
                }
                final Result r = f;
                a.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            act(a, r, status, last, btn, bar, pct);
                        } catch (Throwable t) {
                        }
                    }
                });
            }
        }).start();
    }

    private static void act(Activity a, Result f, TextView status, TextView last,
                            TextView btn, ProgressBar bar, TextView pct) {
        int installed = versionCode(a);
        boolean haveReady = pendingMd5 != null && pendingMd5.length() > 0 && Prefetch.readyFor(a, pendingMd5);
        if (f == null || f.state == 2 || f.state == 3) {
            /* مفيش نت: لو فيه ملف متحقق عندنا، نثبته بدل ما نقوله استنى */
            if (haveReady) {
                Install.installNow(a);
            } else {
                state = S_FAILED;
                reason = "مفيش نت — مش قادر أجيب آخر إصدار";
            }
            draw(a, status, last, btn, bar, pct);
            return;
        }
        if (f.state != 1 || f.version <= installed) {
            pending = null;
            pendingUrl = "";
            pendingAlt = "";
            pendingMd5 = "";
            state = S_IDLE;
            reason = "";
            draw(a, status, last, btn, bar, pct);
            return;
        }
        boolean same = f.md5 != null && f.md5.equalsIgnoreCase(pendingMd5 == null ? "" : pendingMd5);
        if (!same) {
            /* المانيفست اتحرك: الملف اللي عندنا مش هو المطلوب، فبنسيبه وننزل الجديد */
            Prefetch.dropReady(a);
        }
        pending = f.tag;
        pendingUrl = f.apk;
        pendingAlt = f.apkAlt;
        pendingMd5 = f.md5;
        pendingName = niceVersion(f.versionName, f.version);
        pendingCode = f.version;
        if (Prefetch.readyFor(a, pendingMd5)) {
            state = S_READY;
            reason = "";
            Install.installNow(a);
        } else {
            Install.alt = pendingAlt;
            state = S_DOWNLOADING;
            reason = "";
            Install.start(a, pendingUrl, pendingMd5, status, btn, bar, pct);
        }
        draw(a, status, last, btn, bar, pct);
    }

    static void noteReady(Activity a) {
        state = S_READY;
        reason = "";
    }

    static void noteDownloadFailed(Activity a, String why) {
        state = S_FAILED;
        reason = why == null || why.length() == 0 ? "التنزيل مانفعش" : why;
    }

    static void noteInstallLaunched(Activity a, int version) {
        asked = version;
        askedAt = System.currentTimeMillis();
        state = S_READY;
        reason = "";
    }

    static void noteInstallFailed(Activity a, String why) {
        state = S_FAILED;
        reason = why;
    }

    static void afterCancel(Activity a, TextView status, TextView btn, ProgressBar bar, TextView pct) {
        try {
            state = pending != null ? S_AVAILABLE : S_IDLE;
            reason = "";
            SharedPreferences.Editor e = prefs(a).edit();
            e.putBoolean("upd_new", pending != null);
            e.apply();
            Nav.refresh(a);
            draw(a, status, null, btn, bar, pct);
        } catch (Throwable t) {
        }
    }

    private static volatile long lastKickAt = 0L;

    /** كل ما شاشة رئيسية تتفتح: فحص، لكن مش أكتر من مرة كل دقيقة */
    public static void kick(final Activity a) {
        long now = System.currentTimeMillis();
        if (a == null || now - lastKickAt < 60000L) {
            return;
        }
        lastKickAt = now;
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
                    if (hasNew && r.version > versionCode(a)) {
                        pending = r.tag;
                        pendingUrl = r.apk;
                        pendingAlt = r.apkAlt;
                        pendingMd5 = r.md5;
                        pendingName = niceVersion(r.versionName, r.version);
                        pendingCode = r.version;
                        if (Prefetch.readyFor(a, pendingMd5)) {
                            state = S_READY;
                        } else {
                            state = S_AVAILABLE;
                        }
                    }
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

    /** توافق قديم: أي حد بينادي start بيوصّل للفحص الجديد */
    static void start(final Activity a, final TextView status, final TextView last, final TextView btn) {
        check(a, status, last, btn, null, null);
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
        String detail = "";
    }

    static final String API = "https://api.github.com/repos/acrft/cloverchat-android/releases/latest";

    static volatile int ghCode = 0;

    /** Primary source: the public GitHub release. Null when it cannot be used. */
    static Result fromGithub(int installed) {
        String body;
        try {
            body = get(API);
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
        r.note = o.optString("body", "");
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
            if (body == null && !manifestUrl.equals(MANIFEST_ALT)) {
                body = get(MANIFEST_ALT);
                r.code = lastCode;
            }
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
        String bust = url + (url.indexOf('?') >= 0 ? "&" : "?") + "t=" + System.currentTimeMillis();
        HttpURLConnection c = (HttpURLConnection) new URL(bust).openConnection();
        c.setConnectTimeout(10000);
        c.setReadTimeout(10000);
        c.setInstanceFollowRedirects(true);
        c.setUseCaches(false);
        c.setRequestProperty("Cache-Control", "no-cache, no-store");
        c.setRequestProperty("Pragma", "no-cache");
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
