package com.alamchat.app;

import android.app.Activity;
import android.content.SharedPreferences;

/**
 * فحص التحديث لوحده: أول ما التطبيق يفتح (ChatsActivity.onCreate بينده Updater.check)،
 * ولما يرجع من الخلفية بعد فترة. مش بديل لزر تحقق — الزر فاضل زي ما هو.
 *
 * فيه فاصل زمني عشان الرجوع والذهاب ما يعملش نداء لكل مرة: فحص واحد كل نص ساعة كفاية
 * وبيغطي "رجع للتطبيق بعد شوية".
 */
public final class UpdateAuto {

    private static final String PREFS = "cloverchat_ui";
    private static final String KEY_AT = "upd_checked_at";
    private static final long GAP_MS = 30L * 60L * 1000L;

    private UpdateAuto() {
    }

    public static void maybeCheck(Activity a) {
        try {
            if (a == null) {
                return;
            }
            SharedPreferences p = a.getSharedPreferences(PREFS, 0);
            long now = System.currentTimeMillis();
            long last = p.getLong(KEY_AT, 0L);
            if (last > 0L && now - last < GAP_MS) {
                return;
            }
            p.edit().putLong(KEY_AT, now).apply();
            Updater.check(a);
        } catch (Throwable t) {
        }
    }
}
