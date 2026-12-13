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

    private static void set(String line) {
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
    public static void list(Throwable t) {
        set(kind(t) == NET ? "مفيش نت. مش قادر أجيب المحادثات"
                : "مش قادر أجيب المحادثات دلوقتي. هحاول تاني لوحدي");
    }

    /** نفس الرسالة من مكان مفيش فيه الاستثناء في الإيد */
    public static void list() {
        set("مش قادر أجيب المحادثات دلوقتي. هحاول تاني لوحدي");
    }

    /** مزامنة جهات الاتصال فشلت */
    public static void contacts(Throwable t) {
        set(kind(t) == NET ? "مفيش نت. المزامنة ما تمتش"
                : "مش قادر أزامن جهات الاتصال دلوقتي، جرّب تاني");
    }

    public static void contacts() {
        set("مفيش نت. المزامنة ما تمتش");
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
            lastSaid = p;
            lastSaidAt = now;
            UiKt.toast(a, p);
        } catch (Throwable t) {
        }
    }
}
