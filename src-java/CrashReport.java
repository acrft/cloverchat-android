package com.alamchat.app;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import android.os.Build;

/**
 * تسجيل سبب التوقف: أول حاجة بتتظبط في التطبيق. لو حصل كراش، بنبعت إشعار فيه
 * اسم الاستثناء وأول سطور الستاك، وبعدها بنسيب النظام يعمل اللي بيعمله عادة.
 * من غير أي رفع ولا أي مفتاح: الإشعار ده هو الدليل الوحيد اللي بيوصل من جهاز مش معانا.
 */
public final class CrashReport {

    private static volatile boolean installed = false;

    private CrashReport() {
    }

    public static void install(Context c) {
        if (installed || c == null) {
            return;
        }
        installed = true;
        final Context app;
        try {
            Context a = c.getApplicationContext();
            app = a == null ? c : a;
        } catch (Throwable t) {
            return;
        }
        try {
            final Thread.UncaughtExceptionHandler prev = Thread.getDefaultUncaughtExceptionHandler();
            Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
                public void uncaughtException(Thread t, Throwable e) {
                    try {
                        post(app, e);
                    } catch (Throwable ignored) {
                    }
                    if (prev != null) {
                        try {
                            prev.uncaughtException(t, e);
                        } catch (Throwable ignored) {
                        }
                    }
                }
            });
        } catch (Throwable t) {
        }
    }

    static String text(Throwable e) {
        StringBuilder sb = new StringBuilder();
        try {
            sb.append(e.getClass().getName());
            String m = e.getMessage();
            if (m != null && m.length() > 0) {
                sb.append(": ").append(m);
            }
            StackTraceElement[] st = e.getStackTrace();
            int n = 0;
            for (int i = 0; st != null && i < st.length && n < 6; i++, n++) {
                sb.append('\n').append(st[i].toString());
            }
            Throwable cause = e.getCause();
            if (cause != null && cause != e) {
                sb.append("\nسبب: ").append(cause.getClass().getName());
                String cm = cause.getMessage();
                if (cm != null && cm.length() > 0) {
                    sb.append(": ").append(cm);
                }
            }
        } catch (Throwable t) {
        }
        String out = sb.toString();
        if (out.length() > 900) {
            out = out.substring(0, 900);
        }
        return out;
    }

    static void post(Context c, Throwable e) {
        String body = text(e);
        NotificationManager nm = (NotificationManager) c.getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm == null) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 26) {
            try {
                NotificationChannel ch = new NotificationChannel("messages", "CloverChat",
                        NotificationManager.IMPORTANCE_HIGH);
                nm.createNotificationChannel(ch);
            } catch (Throwable t) {
            }
        }
        Notification.Builder b = Build.VERSION.SDK_INT >= 26
                ? new Notification.Builder(c, "messages")
                : new Notification.Builder(c);
        b.setSmallIcon(android.R.drawable.stat_notify_error);
        b.setContentTitle("CloverChat وقف");
        String first = body;
        int nl = body.indexOf('\n');
        if (nl > 0) {
            first = body.substring(0, nl);
        }
        b.setContentText(first);
        try {
            b.setStyle(new Notification.BigTextStyle().bigText(body));
        } catch (Throwable t) {
        }
        b.setAutoCancel(true);
        nm.notify(90210, b.build());
    }
}
