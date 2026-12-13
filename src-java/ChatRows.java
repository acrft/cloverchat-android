package com.alamchat.app;

import android.content.Context;
import org.json.JSONObject;
import java.io.File;

/**
 * هوية الصفوف: كل صف في القايمة لازم يكون تابع للحساب الشغال دلوقتي.
 * من غير ده، الذاكرة الساكنة (memChats) كانت بتتنسخ في الأكتيفيتي الجديد بعد
 * التبديل، فقايمة الحساب القديم تظهر تحت الحساب الجديد، وتتكتب كمان في
 * ملف كاش الحساب الجديد عند onPause.
 */
public final class ChatRows {

    /* جيل الحساب: بيتزود عند كل تبديل أو خروج، فأي قراءة أو كتابة شايلة جيل قديم بتترمي */
    private static int gen = 1;
    private static String memUid = "";
    private static JSONObject mem = null;

    private ChatRows() {
    }

    public static synchronized void bump() {
        gen++;
        mem = null;
        memUid = "";
    }

    public static synchronized int gen() {
        return gen;
    }

    /** الذاكرة بتتخزن مع صاحبها: uid + الصفوف */
    public static synchronized void remember(String uid, JSONObject node) {
        if (uid == null || uid.length() == 0 || node == null) {
            return;
        }
        memUid = uid;
        mem = node;
    }

    /** ينفع أبدأ القايمة من الذاكرة؟ بس لو الذاكرة بتاعة نفس الحساب الشغال */
    public static synchronized boolean maySeed(String liveUid) {
        return mem != null && liveUid != null && liveUid.length() > 0 && liveUid.equals(memUid);
    }

    /** الصفوف دي لسه بتاعة الحساب الشغال؟ */
    public static boolean sameAccount(String rowsUid, int rowsGen, String liveUid) {
        if (rowsGen != gen()) {
            return false;
        }
        return rowsUid != null && rowsUid.length() > 0 && rowsUid.equals(liveUid);
    }

    /** ملف قايمة الشاتس لحساب واحد بس؛ الثريدز والبروفايلات بتفضل مكانها */
    public static void dropChatsFile(Context c, String uid) {
        try {
            if (c == null || uid == null || uid.length() == 0) {
                return;
            }
            File dir = new File(new File(c.getFilesDir(), "cache"), Cache.INSTANCE.safe(uid));
            File f = new File(dir, "chats.json");
            if (f.exists()) {
                f.delete();
            }
        } catch (Throwable t) {
        }
    }
}
