package com.alamchat.app;

import android.app.Activity;
import android.content.SharedPreferences;
import java.io.File;

/**
 * ينزّل التحديث في الخلفية أول ما التطبيق يتفتح، قبل ما حد يطلب، عشان لما يدوس تنزيل
 * يبقى الملف عنده. تنزيل واحد بس في المرة، ومفيش أي إزعاج لو فشل: بيحاول تاني أول ما
 * التطبيق يتفتح تاني. الملف الناقص بيفضل مكانه ويتكمل من عنده بدل ما يبدأ من الصفر.
 */
public final class Prefetch {
    private Prefetch() { }

    private static volatile boolean running = false;
    /** قفل واحد: تنزيل واحد بس بيكتب update.part، سواء من الخلفية أو من الزرار */
    static final Object LOCK = new Object();
    /** الطلب من تنزيل الخلفية إنه يسيب الملف للزرار */
    private static volatile boolean yield_ = false;

    static void yieldToInstall() {
        yield_ = true;
    }

    static void resumeBackground() {
        yield_ = false;
    }

    static boolean yielding() {
        return yield_;
    }
    /** -1 لما مفيش تنزيل، وإلا النسبة المئوية */
    static volatile int pct = -1;
    private static volatile long bytes = 0L;
    private static volatile long total = 0L;
    private static volatile String note = "";

    public static boolean isRunning() {
        return running;
    }

    static File part(Activity a) {
        return new File(a.getCacheDir(), "update.part");
    }

    static File ready(Activity a) {
        return new File(a.getCacheDir(), "update.apk");
    }

    private static String key(String md5) {
        return "upd_done_" + (md5 == null ? "" : md5.toLowerCase(java.util.Locale.US));
    }

    /** الملف الكامل موجود ومطابق للبصمة اللي عايزينها */
    public static boolean readyFor(Activity a, String md5) {
        if (a == null || md5 == null || md5.length() == 0) {
            return false;
        }
        try {
            File f = ready(a);
            return f.exists() && f.length() > 0L && UpdateRow.prefs(a).getBoolean(key(md5), false);
        } catch (Throwable t) {
            return false;
        }
    }

    static void markDone(Activity a, String md5) {
        try {
            SharedPreferences.Editor e = UpdateRow.prefs(a).edit();
            e.putBoolean(key(md5), true);
            e.apply();
        } catch (Throwable t) {
        }
    }

    /** نص الحالة للصف: النسبة والبايت اللي نزلوا، أو فاضي لو مفيش تنزيل */
    static String progressLine() {
        if (!running || pct < 0) {
            return "";
        }
        if (total > 0L) {
            return "بيتحمّل في الخلفية… " + Install.iso(pct + "%") + " · " + Install.iso(Install.bytesText(bytes));
        }
        return "بيتحمّل في الخلفية… " + Install.iso(Install.bytesText(bytes));
    }

    /** النسبة والبايت لوحدهم، للعرض في سطر صغير */
    static String progressDetail() {
        if (!running || pct < 0) {
            return "";
        }
        return Install.iso(pct + "%") + " · " + Install.iso(Install.bytesText(bytes));
    }

    static int progressPct() {
        return running ? pct : -1;
    }

    /**
     * يبدأ التنزيل في الخلفية لو لسه مفيش ملف جاهز. بيرجع فورًا؛ الشغل في ثريد لوحده.
     * مفيش أي واجهة هنا: الصف بيقرأ الحالة من progressLine/progressPct.
     */
    public static void start(final Activity a, final String url, final String alt, final String md5) {
        if (a == null || url == null || url.length() == 0 || running || Install.isRunning()) {
            return;
        }
        if (readyFor(a, md5)) {
            return;
        }
        running = true;
        pct = -1;
        bytes = 0L;
        total = 0L;
        yield_ = false;
        new Thread(new Runnable() {
            public void run() {
              synchronized (LOCK) {
                if (yield_) {
                    running = false;
                    return;
                }
                try {
                    File part = Prefetch.part(a);
                    if (!Prefetch.partMatches(a, md5)) {
                        try {
                            part.delete();
                        } catch (Throwable t) {
                        }
                        Prefetch.writeMeta(a, md5);
                    }
                    Install.Progress p = new Install.Progress() {
                        public void on(long read, long all) {
                            bytes = read;
                            total = all;
                            pct = all > 0L ? (int) (read * 100L / all) : -1;
                        }
                    };
                    int code = Install.download(url, part, p, null);
                    if (code == 499) {
                        /* الزرار خد الملف: بنمسح الناقص وبنسيب */
                        Install.wipe(part);
                        return;
                    }
                    if (code != 200 && alt != null && alt.length() > 0 && !alt.equals(url)) {
                        try {
                            part.delete();
                        } catch (Throwable t) {
                        }
                        code = Install.download(alt, part, p, null);
                        if (code == 499) {
                            Install.wipe(part);
                            return;
                        }
                    }
                    long want = Install.expectFor(md5);
                    if (code == 200 && want > 0L && part.length() != want) {
                        Install.wipe(part);
                        note = "الملف ناقص";
                        code = -3;
                    }
                    if (code == 200 && md5 != null && md5.length() > 0) {
                        String got = Install.md5(part);
                        if (got.equalsIgnoreCase(md5)) {
                            File out = Prefetch.ready(a);
                            try {
                                out.delete();
                            } catch (Throwable t) {
                            }
                            if (part.renameTo(out)) {
                                Prefetch.markDone(a, md5);
                                note = "جاهز";
                            } else {
                                note = "مش قادر أحفظ الملف";
                            }
                        } else {
                            try {
                                part.delete();
                            } catch (Throwable t) {
                            }
                            note = "البصمة مش مطابقة";
                        }
                    } else if (code != 200) {
                        note = "التنزيل وقف: " + code;
                    }
                } catch (Throwable t) {
                    note = "التنزيل وقف";
                } finally {
                    running = false;
                    pct = -1;
                }
              }
            }
        }).start();
    }

    static boolean partMatches(Activity a, String md5) {
        try {
            File m = new File(a.getCacheDir(), "update.part.txt");
            if (!m.exists() || md5 == null) {
                return false;
            }
            byte[] b = new byte[(int) m.length()];
            java.io.FileInputStream in = new java.io.FileInputStream(m);
            int n = in.read(b);
            in.close();
            if (n <= 0) {
                return false;
            }
            return new String(b, 0, n, "UTF-8").trim().equalsIgnoreCase(md5);
        } catch (Throwable t) {
            return false;
        }
    }

    /** يمسح الملف الجاهز وكل بصماته: بيتنادى لما المانيفست يبقى فيه إصدار أحدث من اللي نزل */
    static void dropReady(Activity a) {
        try {
            ready(a).delete();
        } catch (Throwable t) {
        }
        try {
            SharedPreferences.Editor e = UpdateRow.prefs(a).edit();
            java.util.Map<String, ?> all = UpdateRow.prefs(a).getAll();
            for (String k : all.keySet()) {
                if (k != null && k.startsWith("upd_done_")) {
                    e.remove(k);
                }
            }
            e.apply();
        } catch (Throwable t) {
        }
        clearPart(a);
    }

    /** يمسح النص اللي نزل: الملف الناقص وبصمته، من غير ما يلمس الملف الكامل */
    static void clearPart(Activity a) {
        try {
            part(a).delete();
        } catch (Throwable t) {
        }
        try {
            new File(a.getCacheDir(), "update.part.txt").delete();
        } catch (Throwable t) {
        }
    }

    static void writeMeta(Activity a, String md5) {
        try {
            java.io.FileOutputStream o = new java.io.FileOutputStream(new File(a.getCacheDir(), "update.part.txt"));
            o.write((md5 == null ? "" : md5).getBytes("UTF-8"));
            o.close();
        } catch (Throwable t) {
        }
    }
}
