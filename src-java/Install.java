package com.alamchat.app;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.view.View;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.core.content.FileProvider;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.MessageDigest;

/**
 * Downloads an update from an explicit URL, checks its md5, and hands it to the
 * system installer. Every failure is reported in the settings row, never silent.
 * The percentage comes from bytes actually read against Content-Length, never
 * from a timer, and the row is redrawn at most every 120ms.
 */
public final class Install {

    private static volatile boolean running = false;
    static volatile boolean cancelled = false;

    /** عنوان تاني للملف نفسه: لو الأول فشل بنجرب ده مرة واحدة بدل ما نبدأ من الصفر */
    static volatile String alt = "";
    /**
     * الحجم المتوقع من update.json مربوط بالبصمة بتاعته: لو الملف على القرص مش بالحجم ده
     * يبقى ناقص ومش بنحسب بصمته. مربوط بالبصمة عشان قيمة قديمة من نسخة تانية متأثرش.
     */
    static volatile String expectMd5 = "";
    static volatile long expectSize = 0L;

    static void setExpect(String md5, long size) {
        expectMd5 = md5 == null ? "" : md5;
        expectSize = size;
    }

    static long expectFor(String md5) {
        if (md5 == null || md5.length() == 0 || !md5.equalsIgnoreCase(expectMd5)) {
            return 0L;
        }
        return expectSize;
    }
    private static volatile HttpURLConnection conn = null;

    public static boolean isRunning() {
        return running;
    }

    /** الملف الكامل موجود ومطابق: إما العلامة محفوظة، أو البصمة على القرص بتطابق */
    public static boolean hasVerified(Activity a, String md5) {
        if (a == null) {
            return false;
        }
        try {
            File f = Prefetch.ready(a);
            if (!f.exists() || f.length() <= 0L) {
                return false;
            }
            if (md5 == null || md5.length() == 0) {
                return true;
            }
            if (Prefetch.readyFor(a, md5)) {
                return true;
            }
            String got = md5(f);
            if (got.equalsIgnoreCase(md5)) {
                Prefetch.markDone(a, md5);
                return true;
            }
            return false;
        } catch (Throwable t) {
            return false;
        }
    }

    /** الملف الجاهز على القرص كفاية للتثبيت حتى لو الصف ده اتcreation من غير pending */
    public static boolean hasFile(Activity a) {
        try {
            File f = Prefetch.ready(a);
            return f != null && f.exists() && f.length() > 0L;
        } catch (Throwable t) {
            return false;
        }
    }

    /** بيفتح مثبّت النظام على الملف اللي نزل. بيرجع سبب الفشل بالعربي، أو null لو اتفتح */
    public static String installNow(Activity a) {
        File f = Prefetch.ready(a);
        android.util.Log.i("InstallTap", "tap path=" + f.getAbsolutePath() + " size=" + f.length()
                + " canInstall=" + canInstall(a) + " sdk=" + android.os.Build.VERSION.SDK_INT);
        if (!f.exists() || f.length() <= 0L) {
            android.util.Log.e("InstallTap", "no file at the tap: path=" + f.getAbsolutePath());
            return "مفيش ملف تحديث جاهز على الجهاز، اضغط تحديث تاني";
        }
        try {
            /* على أندرويد 8+ بنستخدم جلسة المثبّت نفسه: مفيش شوّس "افتح بواسطة" */
            if (android.os.Build.VERSION.SDK_INT >= 26) {
                try {
                    android.content.pm.PackageInstaller pi = a.getPackageManager().getPackageInstaller();
                    android.content.pm.PackageInstaller.SessionParams sp =
                            new android.content.pm.PackageInstaller.SessionParams(
                                    android.content.pm.PackageInstaller.SessionParams.MODE_FULL_INSTALL);
                    sp.setAppPackageName(a.getPackageName());
                    int id = pi.createSession(sp);
                    android.content.pm.PackageInstaller.Session session = pi.openSession(id);
                    java.io.InputStream in = new java.io.FileInputStream(f);
                    java.io.OutputStream out = session.openWrite("base.apk", 0, f.length());
                    byte[] buf = new byte[65536];
                    int n;
                    while ((n = in.read(buf)) > 0) {
                        out.write(buf, 0, n);
                    }
                    session.fsync(out);
                    out.close();
                    in.close();
                    android.app.PendingIntent pi2 = android.app.PendingIntent.getBroadcast(a, id,
                            new Intent("com.alamchat.app.INSTALL_RESULT")
                                    .setPackage(a.getPackageName())
                                    .putExtra("session", id),
                            android.app.PendingIntent.FLAG_UPDATE_CURRENT
                                    | android.app.PendingIntent.FLAG_MUTABLE);
                    android.util.Log.i("InstallTap", "session " + id + " committing " + f.length() + " bytes");
                    session.commit(pi2.getIntentSender());
                    session.close();
                    android.util.Log.i("InstallTap", "session " + id + " committed");
                    return null;
                } catch (Throwable t) {
                    android.util.Log.e("InstallTap", "session failed: " + t.getClass().getName() + ": " + t.getMessage(), t);
                }
            }
            Uri uri = FileProvider.getUriForFile(a, "com.alamchat.app.fileprovider", f);
            Intent i = new Intent(Intent.ACTION_VIEW);
            i.setDataAndType(uri, "application/vnd.android.package-archive");
            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            /* بنوجّه للسمة صريح لو موجودة: مفيش شوّس */
            java.util.List<android.content.pm.ResolveInfo> ri = a.getPackageManager()
                    .queryIntentActivities(i, 0);
            for (int k = 0; k < ri.size(); k++) {
                String pkg = ri.get(k).activityInfo.packageName;
                if (pkg.equals("com.google.android.packageinstaller")
                        || pkg.equals("com.android.packageinstaller")
                        || pkg.equals("com.samsung.android.packageinstaller")) {
                    i.setPackage(pkg);
                    break;
                }
            }
            android.util.Log.i("InstallTap", "intent fallback package=" + i.getPackage() + " uri=" + uri);
            a.startActivity(i);
            return null;
        } catch (Throwable t) {
            android.util.Log.e("InstallTap", "intent failed: " + t.getClass().getName() + ": " + t.getMessage(), t);
            String n = t.getClass().getSimpleName();
            if (t.getMessage() != null && t.getMessage().length() > 0) {
                n = n + ": " + t.getMessage();
            }
            return "مش قادر أفتح المثبّت — " + n;
        }
    }

    /** إلغاء التنزيل: يقفل الاتصال، يوقف النسبة، ويمسح الملف الناقص */
    public static void cancel() {
        cancelled = true;
        try {
            HttpURLConnection c = conn;
            if (c != null) {
                c.disconnect();
            }
        } catch (Throwable t) {
        }
    }

    public static void start(final Activity a, final String url, final String md5,
                             final TextView status, final TextView btn) {
        start(a, url, md5, status, btn, null, null);
    }

    public static void start(final Activity a, final String url, final String md5,
                             final TextView status, final TextView btn,
                             final ProgressBar bar, final TextView pct) {
        cancelled = false;
        running = true;
        try {
            btn.setEnabled(true);
            btn.setText("إلغاء");
        } catch (Throwable t) {
        }
        status.setText("جارٍ تنزيل التحديث…");
        if (bar != null) {
            try {
                bar.setIndeterminate(false);
                bar.setProgress(0);
                bar.setVisibility(View.VISIBLE);
            } catch (Throwable t) {
            }
        }
        if (pct != null) {
            try {
                pct.setText(progressLine(0, 0L, 0L));
                pct.setVisibility(View.VISIBLE);
            } catch (Throwable t) {
            }
        }
        try {
            if (bar != null && bar.getProgressDrawable() instanceof Stripes) {
                StripeAnim.start(bar, (Stripes) bar.getProgressDrawable());
            }
        } catch (Throwable t) {
        }
        new Thread(new Runnable() {
            public void run() {
                String err = null;
                try {
                    if (hasVerified(a, md5)) {
                        /* الملف موجود ومطابق: مفيش تنزيل تاني، المثبّت على طول */
                        String why = installNow(a);
                        final String w = why;
                        a.runOnUiThread(new Runnable() {
                            public void run() {
                                running = false;
                                conn = null;
                                btn.setEnabled(true);
                                if (bar != null) bar.setVisibility(View.GONE);
                                if (pct != null) pct.setVisibility(View.GONE);
                                UpdateRow.setInstallReady(a, btn);
                                status.setText(w == null ? "افتح المثبّت واتبع الخطوات" : w);
                            }
                        });
                        return;
                    }
                    if (a.getCacheDir() == null) {
                        err = "مفيش مكان مؤقت في الجهاز";
                    } else {
                        /* تنزيل واحد بس بيكتب الملف: بنوقف اللي في الخلفية وبنستنى اللوك */
                        Prefetch.yieldToInstall();
                        synchronized (Prefetch.LOCK) {
                            Prefetch.resumeBackground();
                            err = fetch(a, url, md5, bar, pct);
                        }
                        if (cancelled) {
                            err = null;
                        } else if (err == null) {
                            String why = installNow(a);
                            if (why != null) {
                                err = why;
                            }
                        }
                    }
                } catch (Throwable t) {
                    err = "فشل التنزيل: " + t.getClass().getSimpleName();
                }
                final String e = err;
                a.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            running = false;
                            conn = null;
                            btn.setEnabled(true);
                            StripeAnim.stop();
                            if (cancelled) {
                                try {
                                    Prefetch.clearPart(a);
                                } catch (Throwable t) {
                                }
                                UpdateRow.afterCancel(a, status, btn, bar, pct);
                                return;
                            }
                            if (bar != null) {
                                bar.setVisibility(View.GONE);
                            }
                            if (pct != null) {
                                pct.setVisibility(View.GONE);
                            }
                            if (e == null) {
                                UpdateRow.setInstallReady(a, btn);
                                status.setText("تم التنزيل — افتح المثبّت واتبع الخطوات");
                            } else {
                                UpdateRow.resetButton(a, btn);
                                status.setText(e);
                            }
                        } catch (Throwable t) {
                        }
                    }
                });
            }
        }).start();
    }

    /**
     * ينزّل الملف ويتحقق منه. محاولتين بالكتير على نفس العنوان: المرة الأولى، ولو
     * الحجم أو البصمة مش مطابقين بيمسح الملف ويجرّب تاني لوحده من غير ما يطلب من حد.
     * البصمة بتتحسب بعد ما الملف يتقفل، وعلى حجم مطابق للي في update.json بس.
     */
    static String fetch(Activity a, String url, String md5, ProgressBar bar, TextView pct) {
        File out = Prefetch.ready(a);
        File part = Prefetch.part(a);
        String last = null;
        /* النص اللي نزل قبل كده بيتحفظ: مسحه في أول كل محاولة كان بيرجّع التنزيل للصفر،
           فالتنزيل اللي بيتقطع بيرجع من الأول والملف اللي حمّله البروفيتش بيتشال.
           بنمسح بس لو الملف بتاع إصدار تاني (البصمة مختلفة). */
        boolean foreign = !Prefetch.partMatches(a, md5);
        for (int attempt = 1; attempt <= 2; attempt++) {
            if (foreign) {
                wipe(part);
                Prefetch.writeMeta(a, md5);
                foreign = false;
            }
            wipe(out);
            if (bar != null) {
                try {
                    bar.setProgress(0);
                } catch (Throwable t) {
                }
            }
            int code = 0;
            try {
                code = download(url, part, a, bar, pct);
                if (code != 200 && code != 416 && !cancelled) {
                    String b = alt;
                    if (b != null && b.length() > 0 && !b.equals(url)) {
                        /* مش بنمسح: الـdownload بيكمّل من اللي موجود بطلب Range */
                        code = download(b, part, a, bar, pct);
                    }
                }
            } catch (Throwable t) {
                code = -1;
            }
            if (cancelled) {
                wipe(part);
                DownNotif.stop(a);
                return null;
            }
            if (code != 200) {
                last = code == -3 ? "التنزيل وقف في النص"
                        : code == -2 ? "الاتصال قطع والملف ناقص"
                        : "الموقع رد " + code;
                /* قطع شبكة أو رد مش 200: بنسيب النص ينكمّل منه في المحاولة الجاية.
                   الملف الغلط بس هو اللي بيتشال. */
                if (code == 416) {
                    wipe(part);
                }
                continue;
            }
            long got = part.length();
            long want = expectFor(md5);
            if (want > 0L && got != want) {
                last = "الملف اللي نزل " + bytesText(got) + " والمفروض " + bytesText(want);
                wipe(part);
                continue;
            }
            if (md5 != null && md5.length() > 0) {
                String h;
                try {
                    h = md5(part);
                } catch (Throwable t) {
                    h = "";
                }
                if (!h.equalsIgnoreCase(md5)) {
                    last = "الملف اللي نزل مش مطابق للبصمة";
                    wipe(part);
                    continue;
                }
            }
            if (!part.renameTo(out)) {
                last = "مش قادر أحفظ الملف";
                wipe(part);
                continue;
            }
            Prefetch.markDone(a, md5);
            DownNotif.done(a);
            return null;
        }
        return "التنزيل فشل مرتين — " + (last == null ? "الملف مش مطابق" : last)
                + ". اتأكد من الاتصال واضغط تحديث تاني.";
    }

    static void wipe(File f) {
        try {
            if (f != null && f.exists()) {
                f.delete();
            }
        } catch (Throwable t) {
        }
    }

    /** عزل اتجاه الأرقام جوه سطر عربي، عشان "2.2 م.ب" ميتقلبش */
    static String iso(String v) {
        return "\u2066" + v + "\u2069";
    }

    /** سطر التقدم كله من مكان واحد: النسبة وكل حجم في ران معزول لوحده، فمفيش قلب */
    static String progressLine(int pct, long read, long all) {
        if (all <= 0L) {
            return iso(pct + "%") + " \u00b7 " + bytesText(read);
        }
        return iso(pct + "%") + " \u00b7 " + bytesText(read) + " من " + bytesText(all);
    }

    /** Bytes on disk so far, phrased for a human, when the server sends no length. */
    static String bytesText(long b) {
        /* العزل جوه الدالة نفسها: أي حد بيستخدمها بياخد الرقم والوحدة في ران واحد */
        if (b >= 1024L * 1024L) {
            return iso(String.format(java.util.Locale.US, "%.1f م.ب", b / 1048576.0));
        }
        return iso((b / 1024L) + " ك.ب");
    }

    public interface Progress {
        void on(long read, long all);
    }

    /** التنزيل مع واجهة: النسبة من البايتات اللي نزلت فعلًا، مش من مؤقت */
    static int download(String url, File out, final Activity a,
                        final ProgressBar bar, final TextView pct) throws Exception {
        final Activity act = a;
        Progress p = new Progress() {
            public void on(final long read, final long all) {
                if (act == null) {
                    return;
                }
                act.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            if (all > 0L) {
                                int v = (int) (read * 100L / all);
                                if (v > 100) {
                                    v = 100;
                                }
                                if (bar != null) {
                                    bar.setIndeterminate(false);
                                    bar.setProgress(v);
                                }
                                if (pct != null) {
                                    pct.setText(progressLine(v, read, all));
                                }
                                DownNotif.progress(act, v, read, all);
                            } else {
                                if (bar != null) {
                                    bar.setIndeterminate(true);
                                }
                                if (pct != null) {
                                    pct.setText(bytesText(read));
                                }
                            }
                        } catch (Throwable t) {
                        }
                    }
                });
            }
        };
        return download(url, out, p, a);
    }

    /**
     * نواة التنزيل. لو الملف موجود بنكمّل من عنده بطلب Range بدل ما نبدأ من الصفر،
     * وبنقبل 206 ونضيف على اللي موجود. 416 معناه الملف كامل أصلاً.
     */
    static int download(String url, File out, Progress p, Activity a) throws Exception {
        long have = (out != null && out.exists()) ? out.length() : 0L;
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(15000);
        c.setReadTimeout(30000);
        c.setInstanceFollowRedirects(true);
        c.setRequestProperty("User-Agent", "CloverChat");
        if (have > 0L) {
            c.setRequestProperty("Range", "bytes=" + have + "-");
        }
        int code = c.getResponseCode();
        if (code == 416) {
            /* الملف اللي عندنا مش نسخة كاملة موثوقة: من البداية، مش بنعتبره ناجح */
            c.disconnect();
            return 416;
        }
        if (code != 200 && code != 206) {
            c.disconnect();
            return code;
        }
        boolean resume = (code == 206) && have > 0L;
        if (!resume) {
            have = 0L;
        }
        long total = -1L;
        try {
            total = c.getContentLengthLong();
        } catch (Throwable t) {
            total = c.getContentLength();
        }
        if (total > 0L) {
            total += have;
        }
        conn = c;
        InputStream in = c.getInputStream();
        FileOutputStream fos = new FileOutputStream(out, resume);
        byte[] buf = new byte[65536];
        int n;
        long read = have;
        int lastPct = -1;
        long lastPost = 0L;
        if (p != null) {
            p.on(read, total);
        }
        while ((n = in.read(buf)) > 0) {
            if (cancelled) {
                break;
            }
            if (Prefetch.yielding()) {
                try {
                    fos.flush();
                    fos.close();
                } catch (Throwable t) {
                }
                try {
                    in.close();
                } catch (Throwable t) {
                }
                c.disconnect();
                return 499;
            }
            fos.write(buf, 0, n);
            read += n;
            if (p == null) {
                continue;
            }
            long now = android.os.SystemClock.elapsedRealtime();
            int cur = total > 0L ? (int) (read * 100L / total) : -1;
            if (cur != lastPct || now - lastPost >= 250L) {
                lastPct = cur;
                lastPost = now;
                p.on(read, total);
            }
        }
        fos.flush();
        fos.close();
        in.close();
        c.disconnect();
        if (p != null && total > 0L) {
            p.on(read, total);
        }
        if (!cancelled && total > 0L && read != total) {
            /* ناقص: السيرفر قال حجم واللي نزل مش هو */
            return -3;
        }
        return 200;
    }

    /** هل الجهاز بيسمح للتطبيق إنه يفتح المثبّت؟ من أندرويد 8 ده إذن للمصدر نفسه */
    static boolean canInstall(Activity a) {
        try {
            if (android.os.Build.VERSION.SDK_INT >= 26) {
                return a.getPackageManager().canRequestPackageInstalls();
            }
            return true;
        } catch (Throwable t) {
            return true;
        }
    }

    /** شاشة "التثبيت من مصدر غير معروف" للتطبيق ده بالذات */
    static void openInstallSettings(Activity a) {
        try {
            if (android.os.Build.VERSION.SDK_INT >= 26) {
                Intent i = new Intent(android.provider.Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES);
                i.setData(Uri.parse("package:" + a.getPackageName()));
                i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                a.startActivity(i);
            }
        } catch (Throwable t) {
        }
    }

    static String md5(File f) throws Exception {
        MessageDigest md = MessageDigest.getInstance("MD5");
        java.io.FileInputStream in = new java.io.FileInputStream(f);
        byte[] buf = new byte[8192];
        int n;
        while ((n = in.read(buf)) > 0) {
            md.update(buf, 0, n);
        }
        in.close();
        byte[] d = md.digest();
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < d.length; i++) {
            String h = Integer.toHexString(d[i] & 0xff);
            if (h.length() == 1) {
                sb.append('0');
            }
            sb.append(h);
        }
        return sb.toString();
    }
}
