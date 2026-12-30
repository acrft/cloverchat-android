package com.cloverchat.app;

import android.app.Activity;
import android.util.Base64;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;

/** Shared bits for voice messages: the caps, the id lookup, formatting, small io. */
final class Voice {

    /** Same caps the website uses: 3 minutes, 620 KB of audio, and the point where
     *  the recording is too big to travel inside the message document itself. */
    static final int MAX_MS = 180000;
    static final int MAX_BYTES = 620000;
    static final int MAX_INLINE = 400000;

    /** Android's MediaRecorder writes AAC in an MP4 container; browsers and the app
     *  both play it, so a voice message works across the app and the website. */
    static final String MIME = "audio/mp4";

    private Voice() {
    }

    static int id(Activity a, String name) {
        return a.getResources().getIdentifier(name, "id", a.getPackageName());
    }

    static String mmss(int ms) {
        int s = Math.max(0, ms / 1000);
        int r = s % 60;
        return (s / 60) + ":" + (r < 10 ? "0" : "") + r;
    }

    static byte[] read(File f) {
        FileInputStream in = null;
        try {
            in = new FileInputStream(f);
            ByteArrayOutputStream out = new ByteArrayOutputStream((int) Math.max(1024, f.length()));
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            return out.toByteArray();
        } catch (Throwable t) {
            return null;
        } finally {
            try { if (in != null) in.close(); } catch (Throwable ignored) { }
        }
    }

    static void write(File f, byte[] data) {
        java.io.FileOutputStream out = null;
        try {
            out = new java.io.FileOutputStream(f);
            out.write(data);
            out.flush();
        } catch (Throwable t) {
            // caller checks the file afterwards
        } finally {
            try { if (out != null) out.close(); } catch (Throwable ignored) { }
        }
    }

    static byte[] b64(String s) {
        if (s == null) return null;
        int i = s.indexOf(',');
        if (i >= 0) s = s.substring(i + 1);
        try {
            return Base64.decode(s, Base64.DEFAULT);
        } catch (Throwable t) {
            return null;
        }
    }

    static void toast(final Activity a, final String m) {
        if (a == null || m == null) return;
        a.runOnUiThread(new Runnable() {
            public void run() {
                try {
                    UiKt.toast(a, m);
                } catch (Throwable t) {
                    try { android.widget.Toast.makeText(a, m, android.widget.Toast.LENGTH_SHORT).show(); } catch (Throwable ignored) { }
                }
            }
        });
    }
}
