package com.alamchat.app;

/** إيقاع الـkeep-alive: سريع (دقيقة) وجلسة شغالة، وبطيء (ربع ساعة) وهو في الخلفية. */
public final class Alive {

    private static final long FAST = 60000L;
    private static final long SLOW = 900000L;

    private Alive() {
    }

    public static long intervalMs() {
        return Foreground.recent() ? FAST : SLOW;
    }
}
