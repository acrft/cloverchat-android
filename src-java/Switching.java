package com.alamchat.app;

/**
 * نافذة تبديل الحساب: أي قراءة تترفض في الوقت ده هي أثر متبقّي من الحساب القديم،
 * مش مشكلة يعرفها المستخدم.
 */
public final class Switching {

    private static volatile long until = 0L;

    public static void start() {
        until = System.currentTimeMillis() + 10000L;
    }

    public static void stop() {
        until = 0L;
    }

    public static boolean active() {
        long u = until;
        return u > 0L && System.currentTimeMillis() < u;
    }

    /* رسالة محايدة بدل "مش مسموح بالوصول للبيانات دي" أثناء التبديل */
    public static String message() {
        return "\u062c\u0627\u0631\u064d \u062a\u0628\u062f\u064a\u0644 \u0627\u0644\u062d\u0633\u0627\u0628\u2026";
    }
}
