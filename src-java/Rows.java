package com.alamchat.app;

/**
 * الذاكرة الساكنة اللي بتبذر بيها القايمة على الفتح. بعد تبديل الحساب لازم تتمسح،
 * وإلا الأكتيفيتي الجديد يبذر صفوف الحساب القديم ويبدأ يقرا شاتاته بتوكن الحساب
 * الجديد، والسيرفر يرفض، فيطلع "مش مسموح بالوصول للبيانات دي".
 */
public final class Rows {

    private Rows() {
    }

    /** بتحمّل كاش الحساب اللي رايحينله قبل الـrecreate، فالقايمة تترسم على طول */
    public static void preload(android.content.Context c, String uid) {
        try {
            if (c == null || uid == null || uid.length() == 0) {
                return;
            }
            org.json.JSONObject node = Cache.INSTANCE.loadChats(c, uid);
            if (node == null) {
                return;
            }
            java.lang.reflect.Field f = ChatsActivity.class.getDeclaredField("memChats");
            f.setAccessible(true);
            f.set(null, node);
        } catch (Throwable t) {
        }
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
