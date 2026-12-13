package com.alamchat.app;

import org.json.JSONObject;

/**
 * الذاكرة الساكنة اللي بتبذر بيها القايمة على الفتح. بعد تبديل الحساب لازم تتمسح،
 * وإلا الأكتيفيتي الجديد يبذر صفوف الحساب القديم ويبدأ يقرا شاتاته بتوكن الحساب
 * الجديد، والسيرفر يرفض، فيطلع "مش مسموح بالوصول للبيانات دي".
 *
 * ومعاها uid صاحب الذاكرة: القراءة بتشترط نفس الحساب، فصفوف حساب تاني ما تتبناش
 * أبداً حتى لو حد نسي يمسح — سواء الحساب اتضاف، أو خرج ودخل بحساب جديد، أو دخل
 * من لينك الموقع.
 */
public final class Rows {

    /** uid الحساب اللي الذاكرة بتاعته. null معناها مفيش ذاكرة صالحة */
    private static volatile String memUid = null;

    private Rows() {
    }

    private static java.lang.reflect.Field mem() throws Exception {
        java.lang.reflect.Field f = ChatsActivity.class.getDeclaredField("memChats");
        f.setAccessible(true);
        return f;
    }

    /** بتحمّل كاش الحساب اللي رايحينله قبل الـrecreate، فالقايمة تترسم على طول */
    public static void preload(android.content.Context c, String uid) {
        try {
            if (c == null || uid == null || uid.length() == 0) {
                return;
            }
            JSONObject node = Cache.INSTANCE.loadChats(c, uid);
            if (node == null) {
                return;
            }
            mem().set(null, node);
            memUid = uid;
        } catch (Throwable t) {
        }
    }

    /** الأكتيفيتي بيكتب الذاكرة أثناء الشغل: بنسجّل معاها uid صاحبها */
    public static void put(JSONObject node, String uid) {
        try {
            mem().set(null, node);
            memUid = uid;
        } catch (Throwable t) {
        }
    }

    /** القراءة بحساب: لو الذاكرة لحساب تاني بترجع null، فمفيش بذر لصفوف حد غيرك */
    public static JSONObject forUid(String uid) {
        try {
            if (uid == null || uid.length() == 0) {
                return null;
            }
            if (memUid == null || !memUid.equals(uid)) {
                return null;
            }
            Object v = mem().get(null);
            return v instanceof JSONObject ? (JSONObject) v : null;
        } catch (Throwable t) {
            return null;
        }
    }

    public static void clearMem() {
        try {
            mem().set(null, null);
        } catch (Throwable t) {
        }
        memUid = null;
    }
}
