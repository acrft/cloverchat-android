package com.alamchat.app;

import android.content.Context;
import android.content.SharedPreferences;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * مزامنة جهات الاتصال: مفتاح واحد يحكمها، وآخر وقت اتعملت فيه.
 *
 * المفتاح مش زينة: كل مسار مزامنة بيقف على enabled() الأول، فلما يكون مقفول
 * مفيش قراءة لجهات اتصال الجهاز ولا رفع للسيرفر. آخر مزامنة بتتسجل لما المزامنة
 * تخلص، والصف بيقراها ويعرضها بنفس صيغة واتساب.
 */
public final class ContactSync {

    private static final String PREFS = "cloverchat_contacts_sync";
    private static final String KEY_ON = "enabled";
    private static final String KEY_LAST = "lastAt";

    private ContactSync() {
    }

    private static SharedPreferences p(Context c) {
        return c.getApplicationContext().getSharedPreferences(PREFS, 0);
    }

    /** شغالة ولا مقفولة — الافتراضي شغالة زي الأول */
    public static boolean enabled(Context c) {
        try {
            return p(c).getBoolean(KEY_ON, true);
        } catch (Throwable t) {
            return true;
        }
    }

    /** نفس الحاجة باسم مختلف عشان النداء من الـsmali يبقى واضح */
    public static boolean enabledFrom(Context c) {
        return enabled(c);
    }

    public static void setEnabled(Context c, boolean on) {
        try {
            p(c).edit().putBoolean(KEY_ON, on).apply();
        } catch (Throwable t) {
        }
    }

    public static long lastAt(Context c) {
        try {
            return p(c).getLong(KEY_LAST, 0L);
        } catch (Throwable t) {
            return 0L;
        }
    }

    /** بتتنادى لما المزامنة تخلص */
    public static void markSynced(Context c) {
        try {
            p(c).edit().putLong(KEY_LAST, System.currentTimeMillis()).apply();
        } catch (Throwable t) {
        }
    }

    /** السطر اللي تحت الصف: نفس شكل "تمت آخر مزامنة في …" */
    public static String lastLine(Context c) {
        long at = lastAt(c);
        if (at <= 0L) {
            return "لسه ما اتعملتش مزامنة";
        }
        try {
            SimpleDateFormat f = new SimpleDateFormat("d MMMM yyyy 'في' h:mm a", new Locale("ar", "EG"));
            return "آخر مزامنة في " + f.format(new Date(at));
        } catch (Throwable t) {
            return "آخر مزامنة اتسجلت";
        }
    }
}
