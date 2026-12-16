package com.alamchat.app;

import android.app.Notification;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;

/**
 * تشغيل وإيقاف الخدمة اللي بتفضل شغالة في الخلفية.
 * الحالة اللي بتتعرض هي حالة الخدمة نفسها (ServiceStat)، مش راية محفوظة،
 * وفيه راية واحدة بس: "المستخدم وقّفها بنفسه" — عشان التطبيق ميرجّعهاش لوحده.
 */
public final class Background {

    private static final String PREFS = "cloverchat_ui";
    private static final String KEY_ALLOWED = "svc_allowed";
    private static final int REQ_STOP = 0x232a;

    private Background() { }

    public static boolean allowed(Context c) {
        try {
            SharedPreferences p = c.getSharedPreferences(PREFS, 0);
            return p.getBoolean(KEY_ALLOWED, true);
        } catch (Throwable t) {
            return true;
        }
    }

    /** الحالة الحقيقية: الخدمة بتحطها بنفسها وهي شغالة */
    public static boolean running(Context c) {
        try {
            return ServiceStat.INSTANCE.getRunning();
        } catch (Throwable t) {
            return false;
        }
    }

    public static void set(Context c, boolean on) {
        if (c == null) {
            return;
        }
        try {
            SharedPreferences.Editor e = c.getSharedPreferences(PREFS, 0).edit();
            e.putBoolean(KEY_ALLOWED, on);
            e.apply();
        } catch (Throwable t) {
        }
        try {
            if (on) {
                KeepAliveService.Companion.start(c);
            } else {
                KeepAliveService.Companion.stop(c);
                clearNotification(c);
            }
        } catch (Throwable t) {
        }
    }

    static void clearNotification(Context c) {
        try {
            android.app.NotificationManager nm = (android.app.NotificationManager)
                    c.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm != null) {
                nm.cancel(KeepAliveService.class.hashCode());
            }
        } catch (Throwable t) {
        }
    }

    /** زر "إيقاف" جوه إشعار الخلفية */
    public static Notification.Action action(Context c) {
        try {
            Intent i = new Intent(c, StopReceiver.class);
            i.setAction("com.alamchat.app.STOP_BACKGROUND");
            int flags = Build.VERSION.SDK_INT >= 23
                    ? (PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE)
                    : PendingIntent.FLAG_UPDATE_CURRENT;
            PendingIntent pi = PendingIntent.getBroadcast(c, REQ_STOP, i, flags);
            int icon = android.R.drawable.ic_menu_close_clear_cancel;
            try {
                icon = c.getResources().getIdentifier("ic_logout", "drawable", c.getPackageName());
                if (icon == 0) {
                    icon = android.R.drawable.ic_menu_close_clear_cancel;
                }
            } catch (Throwable t) {
            }
            return new Notification.Action.Builder(icon, "إيقاف", pi).build();
        } catch (Throwable t) {
            return null;
        }
    }

    public static final class StopReceiver extends BroadcastReceiver {
        public void onReceive(Context c, Intent i) {
            try {
                String a = i == null ? null : i.getAction();
                if ("com.alamchat.app.CANCEL_DOWNLOAD".equals(a)) {
                    Install.cancel();
                    DownNotif.stop(c);
                    return;
                }
                set(c, false);
            } catch (Throwable t) {
            }
        }
    }
}
