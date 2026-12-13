package com.alamchat.app;

import android.app.NotificationManager;
import android.os.Build;
import android.service.notification.StatusBarNotification;

public final class NotifyTags {
    private static long seq = 0;
    /* الإشعار بتاع أنهي حساب: بيتحدد من البوش (acct) قبل ما نبني الوسم،
       عشان إشعار حساب ما يستبدلش إشعار الحساب التاني لنفس المحادثة */
    private static final ThreadLocal<String> ACCOUNT = new ThreadLocal<String>();

    public static void setAccount(String uid) {
        try {
            if (uid == null || uid.length() == 0) {
                ACCOUNT.remove();
            } else {
                ACCOUNT.set(uid);
            }
        } catch (Throwable t) {
        }
    }

    public static void clearAccount() {
        try {
            ACCOUNT.remove();
        } catch (Throwable t) {
        }
    }

    /* الحساب اللي الإشعار ده بتاعه، للضغط عليه بعدين */
    public static String currentAccount() {
        try {
            String a = ACCOUNT.get();
            return a == null ? "" : a;
        } catch (Throwable t) {
            return "";
        }
    }

    static String withAccount(String tag) {
        String a = ACCOUNT.get();
        if (a == null || a.length() == 0) {
            return tag;
        }
        return "a" + a + "|" + tag;
    }


    /** نفس الرسالة لازم تطلع نفس الوسم، مهما اتبعتت مرتين (توكنين أو بوش + فحص). */
    public static synchronized String makeFor(android.app.Notification n, String chatId) {
        try {
            if (n == null) {
                return make(chatId);
            }
            String id = identity(n);
            if (id.length() == 0) {
                return make(chatId);
            }
            return withAccount("c" + chatId + "#" + id);
        } catch (Throwable t) {
            return make(chatId);
        }
    }

    private static String identity(android.app.Notification n) {
        try {
            android.os.Bundle e = n.extras;
            if (e == null) {
                return "";
            }
            CharSequence title = e.getCharSequence(android.app.Notification.EXTRA_TITLE);
            CharSequence text = e.getCharSequence(android.app.Notification.EXTRA_TEXT);
            String body = String.valueOf(text == null ? "" : text) + "\u0000" + String.valueOf(title == null ? "" : title);
            if (body.length() <= 1) {
                return "";
            }
            long when = n.when;
            if (when <= 0L) {
                when = System.currentTimeMillis();
            }
            /* دقيقتين: نفس الرسالة اللي بتوصل مرتين بتقع في نفس النافذة، ورسالتين
               مختلفين بنفس النص بعد دقيقتين بيفضلوا إشعارين. */
            long bucket = when / 120000L;
            return Integer.toHexString(body.hashCode()) + "-" + bucket;
        } catch (Throwable t) {
            return "";
        }
    }

    public static synchronized String make(String chatId) {
        seq++;
        return withAccount("c" + chatId + "#" + System.currentTimeMillis() + "-" + seq);
    }

    /* الوسم اللي اتبعت ممكن يكون فيه بادئة الحساب "a<uid>|" — بنشيلها قبل المقارنة،
       فالمنادي بيستخدم نفس الدالة اللي بتبني الوسم بدل ما يخمّن شكله */
    static boolean sameChat(String tag, String chatId) {
        try {
            if (tag == null || chatId == null) {
                return false;
            }
            String bare = tag;
            int bar = bare.indexOf('|');
            if (bar > 0 && bare.startsWith("a")) {
                bare = bare.substring(bar + 1);
            }
            String legacy = "c" + chatId;
            return bare.equals(legacy) || bare.startsWith(legacy + "#");
        } catch (Throwable t) {
            return false;
        }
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
                        if (sameChat(t, chatId)) {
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
