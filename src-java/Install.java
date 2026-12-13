package com.alamchat.app;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.view.View;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.core.content.FileProvider;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.MessageDigest;

/**
 * Downloads an update from an explicit URL, checks its md5, and hands it to the
 * system installer. Every failure is reported in the settings row, never silent.
 * The percentage comes from bytes actually read against Content-Length, never
 * from a timer, and the row is redrawn at most every 120ms.
 */
public final class Install {

    private static volatile boolean running = false;
    private static volatile boolean cancelled = false;

    /** عنوان تاني للملف نفسه: لو الأول فشل بنجرب ده مرة واحدة بدل ما نبدأ من الصفر */
    static volatile String alt = "";
    private static volatile HttpURLConnection conn = null;

    public static boolean isRunning() {
        return running;
    }

    /** إلغاء التنزيل: يقفل الاتصال، يوقف النسبة، ويمسح الملف الناقص */
    public static void cancel() {
        cancelled = true;
        try {
            HttpURLConnection c = conn;
            if (c != null) {
                c.disconnect();
            }
        } catch (Throwable t) {
        }
    }

    public static void start(final Activity a, final String url, final String md5,
                             final TextView status, final TextView btn) {
        start(a, url, md5, status, btn, null, null);
    }

    public static void start(final Activity a, final String url, final String md5,
                             final TextView status, final TextView btn,
                             final ProgressBar bar, final TextView pct) {
        cancelled = false;
        running = true;
        try {
            btn.setEnabled(true);
            btn.setText("إلغاء");
        } catch (Throwable t) {
        }
        status.setText("جارٍ تنزيل التحديث…");
        if (bar != null) {
            try {
                bar.setIndeterminate(false);
                bar.setProgress(0);
                bar.setVisibility(View.VISIBLE);
            } catch (Throwable t) {
            }
        }
        if (pct != null) {
            try {
                pct.setText(iso("0%") + " · " + iso("0 ك.ب"));
                pct.setVisibility(View.VISIBLE);
            } catch (Throwable t) {
            }
        }
        try {
            if (bar != null && bar.getProgressDrawable() instanceof Stripes) {
                StripeAnim.start(bar, (Stripes) bar.getProgressDrawable());
            }
        } catch (Throwable t) {
        }
        new Thread(new Runnable() {
            public void run() {
                String err = null;
                try {
                    File dir = a.getCacheDir();
                    if (dir == null) {
                        err = "مفيش مكان مؤقت في الجهاز";
                    } else {
                        File out = new File(dir, "update.apk");
                        int code = download(url, out, a, bar, pct);
                        String used = url;
                        if (code != 200 && !cancelled) {
                            String b = alt;
                            if (b != null && b.length() > 0 && !b.equals(url)) {
                                /* محاولة تانية على العنوان الاحتياطي، بمسح الملف الناقص */
                                try {
                                    out.delete();
                                } catch (Throwable t) {
                                }
                                try {
                                    if (bar != null) {
                                        bar.setProgress(0);
                                    }
                                    if (pct != null) {
                                        pct.setText(iso("0%") + " · " + iso("0 ك.ب"));
                                    }
                                } catch (Throwable t) {
                                }
                                code = download(b, out, a, bar, pct);
                                used = b;
                            }
                        }
                        if (code != 200) {
                            err = "فشل التنزيل: الموقع رد " + code;
                        } else if (out.length() <= 0) {
                            err = "فشل التنزيل: الملف فاضي";
                        } else if (md5 != null && md5.length() > 0) {
                            String got = md5(out);
                            if (!got.equalsIgnoreCase(md5)) {
                                err = "الملف اللي نزل مش مطابق للبصمة (md5)";
                            }
                        }
                        if (cancelled) {
                            err = null;
                        } else if (err == null) {
                            Uri uri = FileProvider.getUriForFile(a, "com.alamchat.app.fileprovider", out);
                            Intent i = new Intent(Intent.ACTION_VIEW);
                            i.setDataAndType(uri, "application/vnd.android.package-archive");
                            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                            a.startActivity(i);
                        }
                    }
                } catch (Throwable t) {
                    err = "فشل التنزيل: " + t.getClass().getSimpleName();
                }
                final String e = err;
                a.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            running = false;
                            conn = null;
                            btn.setEnabled(true);
                            StripeAnim.stop();
                            if (cancelled) {
                                try {
                                    File dir = a.getCacheDir();
                                    if (dir != null) {
                                        File f = new File(dir, "update.apk");
                                        if (f.exists()) {
                                            f.delete();
                                        }
                                    }
                                } catch (Throwable t) {
                                }
                                UpdateRow.afterCancel(a, status, btn, bar, pct);
                                return;
                            }
                            if (bar != null) {
                                bar.setVisibility(View.GONE);
                            }
                            if (pct != null) {
                                pct.setVisibility(View.GONE);
                            }
                            if (e == null) {
                                status.setText("تم التنزيل — اتبع خطوات التثبيت");
                            } else {
                                status.setText(e);
                            }
                        } catch (Throwable t) {
                        }
                    }
                });
            }
        }).start();
    }

    /** عزل اتجاه الأرقام جوه سطر عربي، عشان "2.2 م.ب" ميتقلبش */
    static String iso(String v) {
        return "\u2066" + v + "\u2069";
    }

    /** Bytes on disk so far, phrased for a human, when the server sends no length. */
    static String bytesText(long b) {
        if (b >= 1024L * 1024L) {
            return String.format(java.util.Locale.US, "%.1f م.ب", b / 1048576.0);
        }
        return (b / 1024L) + " ك.ب";
    }

    static int download(String url, File out, final Activity a,
                        final ProgressBar bar, final TextView pct) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(15000);
        c.setReadTimeout(30000);
        c.setInstanceFollowRedirects(true);
        c.setRequestProperty("User-Agent", "CloverChat");
        int code = c.getResponseCode();
        if (code != 200) {
            c.disconnect();
            return code;
        }
        long total = -1L;
        try {
            total = c.getContentLengthLong();
        } catch (Throwable t) {
            total = c.getContentLength();
        }
        final boolean known = total > 0L;
        conn = c;
        InputStream in = c.getInputStream();
        FileOutputStream fos = new FileOutputStream(out);
        byte[] buf = new byte[65536];
        int n;
        long read = 0L;
        int lastPct = -1;
        long lastPost = 0L;
        final boolean[] indet = new boolean[] { false };
        while ((n = in.read(buf)) > 0) {
            if (cancelled) {
                break;
            }
            fos.write(buf, 0, n);
            read += n;
            if (bar == null && pct == null) {
                continue;
            }
            long now = android.os.SystemClock.elapsedRealtime();
            if (known) {
                int p = (int) (read * 100L / total);
                if (p > 100) {
                    p = 100;
                }
                if (p != lastPct && (now - lastPost >= 120L || p >= 100)) {
                    lastPct = p;
                    lastPost = now;
                    final int fp = p;
                    if (bar != null) {
                        a.runOnUiThread(new Runnable() {
                            public void run() {
                                try {
                                    bar.setIndeterminate(false);
                                    bar.setProgress(fp);
                                } catch (Throwable t) {
                                }
                            }
                        });
                    }
                    if (pct != null) {
                        final String line = iso(fp + "%") + " · " + iso(bytesText(read)) + " من " + iso(bytesText(total));
                        a.runOnUiThread(new Runnable() {
                            public void run() {
                                try {
                                    pct.setText(line);
                                } catch (Throwable t) {
                                }
                            }
                        });
                    }
                }
            } else if (now - lastPost >= 250L) {
                lastPost = now;
                final String s = bytesText(read);
                if (bar != null && !indet[0]) {
                    indet[0] = true;
                    a.runOnUiThread(new Runnable() {
                        public void run() {
                            try {
                                bar.setIndeterminate(true);
                            } catch (Throwable t) {
                            }
                        }
                    });
                }
                if (pct != null) {
                    a.runOnUiThread(new Runnable() {
                        public void run() {
                            try {
                                pct.setText(s);
                            } catch (Throwable t) {
                            }
                        }
                    });
                }
            }
        }
        fos.flush();
        fos.close();
        in.close();
        c.disconnect();
        if (known && pct != null) {
            a.runOnUiThread(new Runnable() {
                public void run() {
                    try {
                        pct.setText(iso("100%"));
                    } catch (Throwable t) {
                    }
                }
            });
        }
        return 200;
    }

    static String md5(File f) throws Exception {
        MessageDigest md = MessageDigest.getInstance("MD5");
        java.io.FileInputStream in = new java.io.FileInputStream(f);
        byte[] buf = new byte[8192];
        int n;
        while ((n = in.read(buf)) > 0) {
            md.update(buf, 0, n);
        }
        in.close();
        byte[] d = md.digest();
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < d.length; i++) {
            String h = Integer.toHexString(d[i] & 0xff);
            if (h.length() == 1) {
                sb.append('0');
            }
            sb.append(h);
        }
        return sb.toString();
    }
}
