package com.alamchat.app;

/**
 * الذاكرة الساكنة اللي بتبذر بيها القايمة على الفتح. بعد تبديل الحساب لازم تتمسح،
 * وإلا الأكتيفيتي الجديد يبذر صفوف الحساب القديم ويبدأ يقرا شاتاته بتوكن الحساب
 * الجديد، والسيرفر يرفض، فيطلع "مش مسموح بالوصول للبيانات دي".
 */
public final class Rows {

    private Rows() {
    }

    public static void clearMem() {
        try {
            java.lang.reflect.Field f = ChatsActivity.class.getDeclaredField("memChats");
            f.setAccessible(true);
            f.set(null, null);
        } catch (Throwable t) {
        }
    }
}
