package com.alamchat.app;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;

/**
 * إشعار تنزيل التحديث: شريط تقدّم حقيقي بنفس أخضر التطبيق، وفيه زر إلغاء بيوقف التنزيل
 * وبيمسح الملف الناقص. مش بيتشال بالسحب وهو شغال، وبيتحول لدوسة تثبيت لما يخلص.
 */
public final class DownNotif {

    private static final int ID = 0x5551;
    private static final String CH = "download";
    private static final int GREEN = 0xFF55E99D;

    private DownNotif() {
    }

    private static NotificationManager nm(Context c) {
        return (NotificationManager) c.getSystemService(Context.NOTIFICATION_SERVICE);
    }

    private static boolean allowed(Context c) {
        if (Build.VERSION.SDK_INT >= 33) {
            return c.checkSelfPermission("android.permission.POST_NOTIFICATIONS")
                    == android.content.pm.PackageManager.PERMISSION_GRANTED;
        }
        return true;
    }

    private static void channel(Context c, NotificationManager m) {
        if (Build.VERSION.SDK_INT >= 26) {
            NotificationChannel nch = new NotificationChannel(CH, "تنزيل التحديث",
                    NotificationManager.IMPORTANCE_LOW);
            nch.setShowBadge(false);
            nch.setSound(null, null);
            nch.enableVibration(false);
            m.createNotificationChannel(nch);
        }
    }

    private static PendingIntent cancelPi(Context c) {
        Intent i = new Intent(c, Background.class);
        i.setAction("com.alamchat.app.CANCEL_DOWNLOAD");
        int flags = Build.VERSION.SDK_INT >= 23
                ? PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE
                : PendingIntent.FLAG_UPDATE_CURRENT;
        return PendingIntent.getBroadcast(c, 0x232b, i, flags);
    }

    private static PendingIntent installPi(Context c) {
        /* الإشعار بيكمّل التثبيت بنفسه بدل ما يفتح التطبيق ويسيبه يدور على زر */
        Intent i = new Intent(c, UpdateTapActivity.class);
        i.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
        int flags = Build.VERSION.SDK_INT >= 23
                ? PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE
                : PendingIntent.FLAG_UPDATE_CURRENT;
        return PendingIntent.getActivity(c, 0x232c, i, flags);
    }

    private static Notification.Builder base(Context c, String title, String text) {
        Notification.Builder b = Build.VERSION.SDK_INT >= 26
                ? new Notification.Builder(c, CH) : new Notification.Builder(c);
        b.setSmallIcon(android.R.drawable.stat_sys_download);
        try {
            int ic = c.getResources().getIdentifier("ic_clover", "drawable", c.getPackageName());
            if (ic != 0) {
                b.setSmallIcon(ic);
            }
        } catch (Throwable t) {
        }
        b.setContentTitle(title);
        b.setContentText(text);
        b.setColor(GREEN);
        b.setColorized(true);
        b.setOnlyAlertOnce(true);
        b.setOngoing(true);
        b.setAutoCancel(false);
        b.setShowWhen(false);
        return b;
    }

    public static void progress(Context c, int pct, long read, long total) {
        try {
            NotificationManager m = nm(c);
            if (m == null || !allowed(c)) {
                return;
            }
            channel(c, m);
            int p = pct < 0 ? 0 : (pct > 100 ? 100 : pct);
            String text = total > 0
                    ? Install.iso(p + "%") + " · " + Install.bytesText(read) + " من " + Install.bytesText(total)
                    : Install.bytesText(read);
            Notification.Builder b = base(c, "بيتم تحميل التحديث", text);
            b.setProgress(100, p, pct < 0);
            b.addAction(new Notification.Action.Builder(
                    android.R.drawable.ic_menu_close_clear_cancel, "إلغاء", cancelPi(c)).build());
            b.setContentIntent(installPi(c));
            m.notify(ID, b.build());
        } catch (Throwable t) {
        }
    }

    public static void done(Context c) {
        try {
            NotificationManager m = nm(c);
            if (m == null || !allowed(c)) {
                return;
            }
            channel(c, m);
            Notification.Builder b = base(c, "التحديث جاهز", "دوس للتثبيت");
            b.setOngoing(false);
            b.setAutoCancel(true);
            b.setProgress(0, 0, false);
            b.addAction(new Notification.Action.Builder(
                    android.R.drawable.ic_menu_save, "تثبيت", installPi(c)).build());
            b.setContentIntent(installPi(c));
            m.notify(ID, b.build());
        } catch (Throwable t) {
        }
    }

    public static void stop(Context c) {
        try {
            NotificationManager m = nm(c);
            if (m != null) {
                m.cancel(ID);
            }
        } catch (Throwable t) {
        }
    }
}
