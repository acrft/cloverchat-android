package com.alamchat.app;

import android.os.Handler;
import android.os.Looper;
import android.view.View;

/** بيحرك الخطوط ببطء أثناء التنزيل، وبيقف أول ما التنزيل يقف أو يفشل. */
public final class StripeAnim {

    private static final long STEP_MS = 80L;
    private static final float STEP_PX = 1.6f;

    private static Handler handler;
    private static Runnable tick;

    private StripeAnim() {
    }

    public static void start(final View bar, final Stripes stripes) {
        stop();
        if (bar == null || stripes == null) {
            return;
        }
        handler = new Handler(Looper.getMainLooper());
        tick = new Runnable() {
            public void run() {
                try {
                    stripes.setPhase(stripes.phase() + STEP_PX);
                    bar.invalidate();
                } catch (Throwable t) {
                }
                if (handler != null) {
                    handler.postDelayed(this, STEP_MS);
                }
            }
        };
        handler.postDelayed(tick, STEP_MS);
    }

    public static void stop() {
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
