package com.alamchat.app;

import android.app.Activity;

import java.io.File;
import java.io.FileOutputStream;

/**
 * حارس الجلسة: مفيش دخول بحساب من غير uid أو من غير توكن.
 * لو الجلسة المحفوظة ناقصة، بنمسحها ونرجع لشاشة الدخول بدل ما التطبيق يفتح فاضي.
 */
public final class SessionGuard {

    private static final String FILE = "session.log";
    private static final long MAX = 64L * 1024L;

    private SessionGuard() {
    }

    /** true يعني الجلسة سليمة أو مفيش جلسة أصلًا (شاشة الدخول هي اللي هتتصرف) */
    public static boolean check(final Activity a) {
        if (a == null) {
            return true;
        }
        try {
            Store s = Store.Companion.get(a);
            if (s == null) {
                return true;
            }
            if (!s.signedIn()) {
                return true;
            }
            String uid = "";
            String tok = "";
            try {
                uid = s.getUid();
            } catch (Throwable t) {
            }
            try {
                tok = s.token();
            } catch (Throwable t) {
            }
            boolean badUid = uid == null || uid.trim().length() == 0;
            boolean badTok = tok == null || tok.trim().length() == 0;
            if (!badUid && !badTok) {
                return true;
            }
            log(a, "empty session uid=[" + (uid == null ? "" : uid) + "] tokenLen="
                    + (tok == null ? 0 : tok.length()));
            try {
                s.clear();
            } catch (Throwable t) {
            }
            try {
                Flow.INSTANCE.toLogin(a);
            } catch (Throwable t) {
            }
            return false;
        } catch (Throwable t) {
            return true;
        }
    }

    /** سطر واحد في ملف صغير، بيتقص من الأول لما يكبر */
    public static void log(Activity a, String msg) {
        if (a == null) {
            return;
        }
        try {
            File f = new File(a.getFilesDir(), FILE);
            if (f.length() > MAX) {
                f.delete();
            }
            FileOutputStream out = new FileOutputStream(f, true);
            out.write((System.currentTimeMillis() + " " + msg + "\n").getBytes("UTF-8"));
            out.close();
        } catch (Throwable t) {
        }
    }
}
