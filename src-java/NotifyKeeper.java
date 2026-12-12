package com.alamchat.app;

import android.app.NotificationManager;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.service.notification.StatusBarNotification;

/**
 * Keeps the persistent foreground notification on screen.
 *
 * Android 13+ lets the user swipe away a foreground service notification; the
 * service keeps running, so the row simply disappears. There is no callback for
 * that, so this checks a few times a second and re-posts it.
 */
public final class NotifyKeeper {
    private static final int ID = 0x1069;
    private static final long EVERY = 4000L;

    private static Handler handler;
    private static Runnable tick;

    public static synchronized void start(final KeepAliveService svc) {
        if (svc == null || Build.VERSION.SDK_INT < 23) {
            return;
        }
        stop();
        handler = new Handler(Looper.getMainLooper());
        tick = new Runnable() {
            public void run() {
                boolean again = true;
                try {
                    if (!ServiceStat.INSTANCE.getRunning()) {
                        again = false;
                    } else {
                        NotificationManager nm =
                                (NotificationManager) svc.getSystemService("notification");
                        boolean alive = false;
                        if (nm != null) {
                            StatusBarNotification[] all = nm.getActiveNotifications();
                            if (all != null) {
                                for (int i = 0; i < all.length; i++) {
                                    if (all[i].getId() == ID) {
                                        alive = true;
                                        break;
                                    }
                                }
                            }
                        }
                        if (!alive) {
                            svc.repost();
                        }
                    }
                } catch (Throwable t) {
                }
                if (again) {
                    Handler h = handler;
                    Runnable r = tick;
                    if (h != null && r == this) {
                        h.postDelayed(r, EVERY);
                    }
                }
            }
        };
        handler.postDelayed(tick, EVERY);
    }

    public static synchronized void stop() {
        try {
            if (handler != null && tick != null) {
                handler.removeCallbacks(tick);
            }
        } catch (Throwable t) {
        }
        handler = null;
        tick = null;
    }
}
