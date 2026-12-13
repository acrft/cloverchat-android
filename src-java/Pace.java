package com.alamchat.app;

/** Spacing for the pollers: exponential backoff lives in FsPoller, jitter lives here. */
public final class Pace {
    private Pace() { }

    private static final java.util.Random R = new java.util.Random();

    /** Adds up to 25% to a delay so several devices never retry in lockstep. */
    public static long jitter(long ms) {
        if (ms <= 0L) return ms;
        long extra = (long) (ms * 0.25d * R.nextDouble());
        long out = ms + extra;
        return out < 1000L ? 1000L : out;
    }
}
