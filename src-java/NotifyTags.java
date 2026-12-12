package com.alamchat.app;

import android.app.NotificationManager;
import android.os.Build;
import android.service.notification.StatusBarNotification;

public final class NotifyTags {
    private static long seq = 0;

    public static synchronized String make(String chatId) {
        seq++;
        return "c" + chatId + "#" + System.currentTimeMillis() + "-" + seq;
    }

    public static void clear(NotificationManager nm, String chatId) {
        try {
            if (nm == null || chatId == null) {
                return;
            }
            String legacy = "c" + chatId;
            String prefix = legacy + "#";
            if (Build.VERSION.SDK_INT >= 23) {
                StatusBarNotification[] all = nm.getActiveNotifications();
                if (all != null) {
                    for (int i = 0; i < all.length; i++) {
                        StatusBarNotification s = all[i];
                        String t = s.getTag();
                        if (t == null) {
                            continue;
                        }
                        if (t.equals(legacy) || t.startsWith(prefix)) {
                            nm.cancel(t, s.getId());
                        }
                    }
                }
            }
            nm.cancel(legacy, 0);
            nm.cancel(chatId.hashCode());
        } catch (Throwable t) {
        }
    }
}
