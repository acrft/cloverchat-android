package com.alamchat.app;

/** آخر لحظة كان التطبيق فيها في المقدمة — بيتحدث من onResume بتاع كل شاشة. */
public final class Foreground {

    private static volatile long lastMs = 0L;

    private Foreground() {
    }

    public static void touch() {
        lastMs = android.os.SystemClock.elapsedRealtime();
    }

    public static boolean recent() {
        long t = lastMs;
        return t != 0L && android.os.SystemClock.elapsedRealtime() - t < 60000L;
    }
}
