package com.alamchat.app;

import java.util.ArrayList;

/**
 * سجل بالpollers اللي شغالة دلوقتي. الإشعار اللي بيوصل لرسالة جديدة هو الإشارة:
 * بنصحّي اللي مفتوح بدل ما كل واحد فيهم يسأل السيرفر كل شوية. لو الإشعار مجاش،
 * كل poller لسه عنده مؤقت طويل بيشتغل كشبكة أمان.
 */
public final class Live {
    private Live() { }

    private static final ArrayList<Object> P = new ArrayList<Object>();

    public static void add(Object poller) {
        if (poller == null) {
            return;
        }
        try {
            synchronized (P) {
                if (!P.contains(poller)) {
                    P.add(poller);
                }
            }
        } catch (Throwable t) {
        }
    }

    public static void remove(Object poller) {
        try {
            synchronized (P) {
                P.remove(poller);
            }
        } catch (Throwable t) {
        }
    }

    public static int count() {
        synchronized (P) {
            return P.size();
        }
    }

    /** بيتنادى من خدمة الإشعارات: رسالة جديدة يعني حدّث اللي مفتوح دلوقتي */
    public static void ping() {
        Object[] arr;
        try {
            synchronized (P) {
                arr = P.toArray();
            }
        } catch (Throwable t) {
            return;
        }
        for (int i = 0; i < arr.length; i++) {
            try {
                ((FsPoller) arr[i]).refreshNow();
            } catch (Throwable t) {
            }
        }
    }
}
