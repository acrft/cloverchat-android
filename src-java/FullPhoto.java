package com.alamchat.app;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.widget.ImageView;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/** بيفتح الصورة بحجمها الأصلي، مش نسخة الأفاتار الصغيرة. */
public final class FullPhoto {
    private static final int MAX = 2048;

    private FullPhoto() {
    }

    public static void load(final ImageView view, final String urlOrPath) {
        if (view == null) {
            return;
        }
        final Handler ui = new Handler(Looper.getMainLooper());
        new Thread(new Runnable() {
            public void run() {
                Bitmap bmp = null;
                try {
                    bmp = read(view, urlOrPath);
                } catch (Throwable t) {
                }
                final Bitmap out = bmp;
                if (out != null) {
                    ui.post(new Runnable() {
                        public void run() {
                            try {
                                view.setImageBitmap(out);
                            } catch (Throwable t) {
                            }
                        }
                    });
                }
            }
        }, "full-photo").start();
    }

    private static File cached(ImageView v, String url) {
        String name = Integer.toHexString(url.hashCode());
        return new File(v.getContext().getCacheDir(), "full_" + name + ".img");
    }

    private static Bitmap read(ImageView v, String src) throws Exception {
        if (src == null || src.length() == 0) {
            /* مفيش لينك في البروفايل: أحدث صورة محفوظة على الجهاز */
            java.io.File best = null;
            try {
                java.io.File[] fs = v.getContext().getCacheDir().listFiles();
                if (fs != null) {
                    for (int i = 0; i < fs.length; i++) {
                        java.io.File f = fs[i];
                        if (f.getName().startsWith("avatar_") && f.length() > 0L
                                && (best == null || f.lastModified() > best.lastModified())) {
                            best = f;
                        }
                    }
                }
            } catch (Throwable t) {
            }
            if (best == null) {
                return null;
            }
            src = best.getAbsolutePath();
        }
        File f = null;
        if (src.startsWith("http://") || src.startsWith("https://")) {
            f = cached(v, src);
            if (!f.exists() || f.length() == 0) {
                HttpURLConnection c = (HttpURLConnection) new URL(src).openConnection();
                c.setConnectTimeout(15000);
                c.setReadTimeout(30000);
                c.setInstanceFollowRedirects(true);
                InputStream in = c.getInputStream();
                FileOutputStream out = new FileOutputStream(f);
                byte[] buf = new byte[16384];
                int n;
                while ((n = in.read(buf)) > 0) {
                    out.write(buf, 0, n);
                }
                out.close();
                in.close();
                c.disconnect();
            }
        } else if (src.startsWith("content://")) {
            InputStream in = v.getContext().getContentResolver().openInputStream(Uri.parse(src));
            f = cached(v, src);
            FileOutputStream out = new FileOutputStream(f);
            byte[] buf = new byte[16384];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
            out.close();
            in.close();
        } else {
            f = new File(src.startsWith("file://") ? Uri.parse(src).getPath() : src);
        }
        if (f == null || !f.exists() || f.length() == 0) {
            return null;
        }
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(f.getAbsolutePath(), o);
        int big = Math.max(o.outWidth, o.outHeight);
        int sample = 1;
        while (big / (sample * 2) >= MAX) {
            sample *= 2;
        }
        BitmapFactory.Options d = new BitmapFactory.Options();
        d.inSampleSize = sample;
        d.inPreferredConfig = Bitmap.Config.ARGB_8888;
        return BitmapFactory.decodeFile(f.getAbsolutePath(), d);
    }
}
