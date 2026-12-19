package com.alamchat.app;

import android.app.Activity;

/**
 * رسالة فشل واحدة مفهومة بدل السكوت. اللي بيفشل في worker بيسجّل هنا،
 * وأول لحظة الواجهة بترسم بتنادي drain فبتطلع الرسالة مرة واحدة.
 * التصنيف واحد للبعت والحذف والرفع، فمفيش تلات نسخ من نفس المنطق.
 */
public final class Fail {

    private static final int NET = 1;
    private static final int AUTH = 2;
    private static final int OTHER = 3;

    private static volatile String pending = null;
    private static volatile long pendingAt = 0L;
    private static volatile boolean pendingQuiet = false;
    private static volatile String lastSaid = "";
    private static volatile long lastSaidAt = 0L;

    private Fail() {
    }

    private static String msg(Throwable t) {
        try {
            if (t == null) {
                return "";
            }
            String m = t.getMessage();
            return m == null ? "" : m.toLowerCase();
        } catch (Throwable x) {
            return "";
        }
    }

    private static int kind(Throwable t) {
        String m = msg(t);
        if (t instanceof java.io.IOException
                || m.contains("unable to resolve host")
                || m.contains("timeout")
                || m.contains("timed out")
                || m.contains("connect")
                || m.contains("network")
                || m.contains("econnrefused")
                || m.contains("unknownhost")) {
            return NET;
        }
        if (m.contains("401") || m.contains("403") || m.contains("permission")
                || m.contains("unauthenticated") || m.contains("unauthorized")
                || m.contains("id token") || m.contains("token expired")) {
            return AUTH;
        }
        return OTHER;
    }

    /** فشل سلبي (جلب في الخلفية): بيتقال في السطر الهادي، مش في ديلوج */
    private static void setQuiet(String line) {
        try {
            if (line == null || line.length() == 0) {
                return;
            }
            pending = line;
            pendingAt = System.currentTimeMillis();
            pendingQuiet = true;
        } catch (Throwable t) {
        }
    }

    private static void set(String line) {
        pendingQuiet = false;
        pending = line;
        pendingAt = System.currentTimeMillis();
    }

    /** بعت رسالة فشل */
    public static void send(Throwable t) {
        int k = kind(t);
        set(k == NET ? "مفيش نت. الرسالة ما اتبعتتش، جرّب تاني"
                : k == AUTH ? "الجلسة انتهت. سجّل دخول تاني"
                : "السيرفر رفض الرسالة، جرّب تاني");
    }

    /** حذف رسالة فشل */
    public static void delete(Throwable t) {
        int k = kind(t);
        set(k == NET ? "مفيش نت. الرسالة ما اتحذفتش، جرّب تاني"
                : k == AUTH ? "الجلسة انتهت. سجّل دخول تاني"
                : "مش قادر أحذف الرسالة دلوقتي، جرّب تاني");
    }

    /** تحميل قايمة المحادثات فشل بعد ما التحميل بدأ */
    /** آخر سطر تشخيص خام: بيتنسخ من ضغطة مخفية، ومش بيظهر على الشاشة */
    static volatile String lastRaw = "";

    /** زرار "جرّب تاني": بيصحّي الـpollers المفتوحة بدل ما نستنى المؤقت */
    public static void retry() {
        try {
            Live.ping();
        } catch (Throwable t) {
        }
    }

    public static void list(Throwable t) {
        set(kind(t) == NET ? "مفيش نت. مش قادر أجيب المحادثات"
                : "مش قادر أجيب المحادثات دلوقتي. هحاول تاني لوحدي");
    }

    /** تصنيف سريع للخطأ عشان سطر واحد مقصوص يفضل مفهوم */
    public static String code(Throwable t) {
        try {
            if (t == null) {
                return "OTHER";
            }
            String m = t.getMessage();
            String msg = m == null ? "" : m;
            String low = msg.toLowerCase();
            if (low.contains("429") || low.contains("محاولات كتير") || low.contains("too many")) {
                return "429";
            }
            if (t instanceof java.net.UnknownHostException
                    || t instanceof java.net.ConnectException
                    || t instanceof java.net.SocketTimeoutException
                    || t instanceof java.io.IOException && !low.contains("401") && !low.contains("403")
                    || low.contains("unable to resolve host") || low.contains("timeout")
                    || low.contains("timed out") || low.contains("econnrefused")) {
                return "NET";
            }
            if (low.contains("401") || low.contains("unauthorized") || low.contains("unauthenticated")
                    || low.contains("invalid credential") || low.contains("token expired")
                    || low.contains("id token")) {
                return "401";
            }
            if (low.contains("403") || low.contains("permission denied") || low.contains("permission_denied")) {
                return "403";
            }
            if (t instanceof org.json.JSONException || low.contains("json") || low.contains("parse")
                    || low.contains("end of input") || low.contains("expected")) {
                return "PARSE";
            }
            String first = msg.trim();
            int sp = first.indexOf(' ');
            if (sp > 0) {
                first = first.substring(0, sp);
            }
            return "OTHER:" + (first.length() > 18 ? first.substring(0, 18) : first);
        } catch (Throwable x) {
            return "OTHER";
        }
    }

    /** بصمة مختصرة للحساب بدل الuid الخام: نفس الحساب بيطلع نفس البصمة، ومنها مش ممكن نوصل للحساب */
    static String uidFingerprint(String uid) {
        if (uid == null || uid.length() == 0) {
            return "فاضي";
        }
        try {
            java.security.MessageDigest md = java.security.MessageDigest.getInstance("SHA-256");
            byte[] h = md.digest(uid.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < 4; i++) {
                sb.append(String.format("%02x", h[i] & 0xff));
            }
            return sb.toString();
        } catch (Throwable t) {
            return "?";
        }
    }

    /** بينضّف نص الخطأ من أي إيميل أو رقم تليفون أو توكن قبل ما السطر يتنسخ ويتبعت في شات */
    static String scrub(String s) {
        if (s == null || s.length() == 0) {
            return "";
        }
        String out = s;
        try {
            out = out.replaceAll("eyJ[A-Za-z0-9_-]{6,}\\.[A-Za-z0-9_-]{6,}\\.[A-Za-z0-9_-]{6,}", "<token>");
            out = out.replaceAll("[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}", "<email>");
            out = out.replaceAll("\\+?[0-9][0-9 ()-]{7,17}[0-9]", "<phone>");
            out = out.replaceAll("[A-Za-z0-9_-]{20,}", "<redacted>");
        } catch (Throwable t) {
        }
        return out;
    }

    /** فشل جلب المحادثات، ومعاه الدليل من غير بيانات حساب: بصمة الحساب، طول التوكن، ونص خطأ منظّف */
    public static void listDiag(Activity a, Throwable t) {
        String uid = "";
        int tokLen = 0;
        try {
            Store s = Store.Companion.get(a);
            if (s != null) {
                String u = s.getUid();
                uid = u == null ? "" : u;
                String k = s.token();
                tokLen = k == null ? 0 : k.length();
            }
        } catch (Throwable x) {
        }
        String err = "";
        try {
            if (t != null) {
                String m = t.getMessage();
                err = m == null ? t.getClass().getSimpleName() : m;
            }
        } catch (Throwable x) {
        }
        if (err.length() > 90) {
            err = err.substring(0, 90);
        }
        String cls = code(t);
        String shown = "429".equals(cls)
                ? "السيرفر مشغول من كتر المحاولات — استنى دقيقة وهيرجع لوحده"
                : scrub(err);
        String line = "ERR=" + cls + " · uidHash=" + uidFingerprint(uid)
                + " · tokLen=" + tokLen + " · " + shown;
        /* السطر الخام بيتحفظ للتشخيص بس: مش بيتعرض للمستخدم */
        lastRaw = line;
        setQuiet(cls.equals("NET")
                ? "مفيش اتصال بالسيرفر. لسه بحاول تاني لوحدي"
                : (cls.equals("429")
                        ? "السيرفر مشغول من كتر المحاولات — استنى دقيقة وهيرجع لوحده"
                        : "مش قادر أجيب المحادثات دلوقتي. هحاول تاني لوحدي"));
        SessionGuard.log(a, "list fail uidHash=[" + uidFingerprint(uid) + "] tokenLen=" + tokLen + " err=" + scrub(err));
    }

    /** نفس الرسالة من مكان مفيش فيه الاستثناء في الإيد */
    public static void list() {
        setQuiet("مش قادر أجيب المحادثات دلوقتي. هحاول تاني لوحدي");
    }

    /** مزامنة جهات الاتصال فشلت */
    public static void contacts(Throwable t) {
        setQuiet(kind(t) == NET ? "مفيش نت. المزامنة ما تمتش"
                : "مش قادر أزامن جهات الاتصال دلوقتي، جرّب تاني");
    }

    public static void contacts() {
        setQuiet("مفيش نت. المزامنة ما تمتش");
    }

    /** التطبيق مش مسموح له يقرا جهات الاتصال */
    public static void contactsPermission() {
        set("التطبيق مش مسموح له يقرا جهات الاتصال. اسمح له من إعدادات النظام");
    }

    /** تسجيل الإشعارات على الجهاز فشل */
    public static void notifyFail() {
        set("الإشعارات مش متسجلة على الجهاز ده. جرّب تاني");
    }


    /** حفظ البروفايل فشل */
    public static void save(Throwable t) {
        int k = kind(t);
        set(k == NET ? "مفيش نت. التغييرات ما اتحفظتش، جرّب تاني"
                : k == AUTH ? "الجلسة انتهت. سجّل دخول تاني"
                : "مش قادر أحفظ التغييرات دلوقتي، جرّب تاني");
    }

    public static void save() {
        set("مفيش نت. التغييرات ما اتحفظتش، جرّب تاني");
    }

    /** بتتنادى بعد عملية بتحصل في الخلفية: بتستنى لحظة وبعدها بتطلّع الرسالة */
    public static void soon(final Activity a) {
        try {
            if (a == null) {
                return;
            }
            new android.os.Handler(android.os.Looper.getMainLooper()).postDelayed(
                    new Runnable() {
                        public void run() {
                            drain(a);
                        }
                    }, 1800L);
        } catch (Throwable t) {
        }
    }

    /** بتتنادى من أي لحظة رسم: بتطلع الرسالة مرة واحدة، ومش بتكرر نفس السطر ورا بعضه */
    public static void drain(Activity a) {
        try {
            String p = pending;
            if (a == null || p == null) {
                return;
            }
            /* بعد تسجيل الخروج مفيش رسائل: الشاشة اللي بعدها هي شاشة الدخول */
            if (!SessionGuard.ok(a)) {
                pending = null;
                return;
            }
            long now = System.currentTimeMillis();
            if (now - pendingAt > 20000L) {
                pending = null;
                return;
            }
            if (p.equals(lastSaid) && now - lastSaidAt < 60000L) {
                pending = null;
                return;
            }
            pending = null;
            boolean quiet = pendingQuiet;
            pendingQuiet = false;
            lastSaid = p;
            lastSaidAt = now;
            if (quiet) {
                OfflineLine.set(a, true);
                return;
            }
            if (!showDialog(a, p)) {
                UiKt.toast(a, p);
            }
        } catch (Throwable t) {
        }
    }

    /** رسالة كاملة قابلة للقراءة والنسخ: التوست بيقص، والديلوج بيدي كل النص */
    private static boolean showDialog(final Activity a, final String text) {
        try {
            if (a == null || a.isFinishing()) {
                return false;
            }
            String shownText = text;
            if (shownText == null || shownText.indexOf("ERR=") == 0) {
                shownText = "مفيش اتصال بالسيرفر. لسه بحاول تاني لوحدي";
            }
            final android.widget.TextView tv = new android.widget.TextView(a);
            tv.setText(shownText);
            tv.setTextIsSelectable(true);
            tv.setPadding(36, 28, 36, 28);
            int pad = 24;
            android.widget.LinearLayout box = new android.widget.LinearLayout(a);
            box.setOrientation(android.widget.LinearLayout.VERTICAL);
            box.setPadding(pad, pad, pad, 0);
            box.addView(tv, new android.widget.LinearLayout.LayoutParams(
                    android.widget.LinearLayout.LayoutParams.MATCH_PARENT,
                    android.widget.LinearLayout.LayoutParams.WRAP_CONTENT));
            final String t2 = text;
            android.app.AlertDialog.Builder b = new android.app.AlertDialog.Builder(a);
            b.setView(box);
            b.setPositiveButton("جرّب تاني", new android.content.DialogInterface.OnClickListener() {
                public void onClick(android.content.DialogInterface d, int w) {
                    retry();
                }
            });
            b.setNegativeButton("تمام", null);
            Dlg.show(b);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }
}
