package com.alamchat.app;

import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.util.LruCache;
import android.widget.TextView;

import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;
import java.util.WeakHashMap;

/**
 * صورة صاحب الحساب في خانة "الملف الشخصي" في الشريط السفلي.
 * أول حاجة بتظهر دايرة الحرف زي الأول، ولو صورة الحساب موجودة بتيجي بعدها في الخلفية
 * وبتتحول لدايرة مقصوصة. لو التحميل فشل بيفضل الحرف — مفيش مربع رمادي ولا صورة مكسورة.
 */
public final class NavAvatar {

    private static final LruCache<String, Bitmap> cache = new LruCache<String, Bitmap>(24);
    /** الشكل الجاهز لكل لينك: لما التاب يترسم تاني بنحطه على طول من غير حرف */
    private static final LruCache<String, android.graphics.drawable.Drawable.ConstantState> shapes =
            new LruCache<String, android.graphics.drawable.Drawable.ConstantState>(24);
    private static final Set<String> loading = Collections.synchronizedSet(new HashSet<String>());
    private static final WeakHashMap<TextView, Drawable> originals = new WeakHashMap<TextView, Drawable>();

    private NavAvatar() {
    }

    public static void fill(final TextView v, final String url, final String initial) {
        if (v == null) {
            return;
        }
        try {
            Drawable o = originals.get(v);
            if (o == null) {
                o = v.getBackground();
                if (o != null) {
                    originals.put(v, o);
                }
            }
            String u0 = url == null ? "" : url.trim();
            android.graphics.drawable.Drawable.ConstantState st = u0.length() == 0 ? null : shapes.get(u0);
            if (st != null) {
                android.graphics.drawable.Drawable d = st.newDrawable();
                d.setBounds(0, 0, v.getWidth(), v.getHeight());
                v.setBackgroundDrawable(d);
                v.setText("");
                return;
            }
            if (o != null) {
                v.setBackgroundDrawable(o);
            }
            v.setText(initial == null ? "" : initial);
        } catch (Throwable t) {
            return;
        }
        final String u = url == null ? "" : url.trim();
        if (u.length() == 0) {
            /* مفيش صورة: أيقونة شخص من نفس عيلة أيقونات التابات، مش دايرة فاضية */
            try {
                int id = v.getResources().getIdentifier("ic_person_line", "drawable", v.getContext().getPackageName());
                if (id != 0) {
                    Drawable glyph = v.getResources().getDrawable(id);
                    glyph.setBounds(0, 0, v.getWidth() > 0 ? v.getWidth() : v.getLayoutParams().width,
                            v.getHeight() > 0 ? v.getHeight() : v.getLayoutParams().height);
                    glyph.setTint(0xffa1b4b6);
                    v.setBackgroundDrawable(glyph);
                    v.setText("");
                }
            } catch (Throwable t) {
            }
            return;
        }
        /* نفس محمّل الصور اللي هيدر الملف الشخصي بيستخدمه، عشان التاب والصورة الكبيرة يبقوا نفس الحاجة */
        try {
            final android.widget.ImageView probe = new android.widget.ImageView(v.getContext());
            probe.setTag(u);
            Avatars.INSTANCE.load(probe, u, initial == null ? "" : initial);
            for (final long delay : new long[]{250L, 700L, 1500L, 3000L}) {
                v.postDelayed(new Runnable() {
                    public void run() {
                        try {
                            android.graphics.drawable.Drawable d = probe.getDrawable();
                            if (d == null || !u.equals(probe.getTag())) {
                                return;
                            }
                            v.setText("");
                            v.setBackgroundDrawable(d);
                            try {
                                android.graphics.drawable.Drawable.ConstantState cs = d.getConstantState();
                                if (cs != null) {
                                    shapes.put(u, cs);
                                }
                            } catch (Throwable t) {
                            }
                        } catch (Throwable t) {
                        }
                    }
                }, delay);
            }
        } catch (Throwable t) {
        }
        /* المسار ممكن يكون ملف على الجهاز (صورة لسه متغيرة) مش لينك */
        try {
            v.setTag(u);
        } catch (Throwable t) {
        }
        if (!u.startsWith("http")) {
            Bitmap local = fromDisk(v.getContext(), u);
            if (local != null) {
                cache.put(u, local);
                show(v, local, u);
                return;
            }
        }
        Bitmap hit = cache.get(u);
        if (hit != null) {
            show(v, hit, u);
            return;
        }
        if (!loading.add(u)) {
            return;
        }
        new Thread(new Runnable() {
            public void run() {
                Bitmap got = null;
                try {
                    got = fetch(u);
                } catch (Throwable t) {
                }
                loading.remove(u);
                if (got == null) {
                    return;
                }
                cache.put(u, got);
                final Bitmap fb = got;
                try {
                    v.post(new Runnable() {
                        public void run() {
                            show(v, fb, u);
                        }
                    });
                } catch (Throwable t) {
                }
            }
        }).start();
    }

    /** صورة محفوظة على الجهاز: مسار كامل أو اسم ملف جوه مجلدات التطبيق */
    private static Bitmap fromDisk(android.content.Context c, String u) {
        try {
            java.io.File f = new java.io.File(u);
            if (!f.isAbsolute()) {
                f = new java.io.File(c.getFilesDir(), u);
                if (!f.exists()) {
                    f = new java.io.File(c.getCacheDir(), u);
                }
            }
            if (!f.exists() || f.length() <= 0L) {
                return null;
            }
            return android.graphics.BitmapFactory.decodeFile(f.getAbsolutePath());
        } catch (Throwable t) {
            return null;
        }
    }

    private static void show(TextView v, Bitmap b, String u) {
        try {
            Object tag = v.getTag();
            if (tag != null && !u.equals(tag)) {
                return;
            }
            v.setText("");
            android.graphics.drawable.Drawable d = new Circle(b);
            v.setBackgroundDrawable(d);
            try {
                android.graphics.drawable.Drawable.ConstantState cs = d.getConstantState();
                if (cs != null) {
                    shapes.put(u, cs);
                }
            } catch (Throwable t) {
            }
        } catch (Throwable t) {
        }
    }

    private static Bitmap fetch(String u) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(u).openConnection();
        c.setConnectTimeout(10000);
        c.setReadTimeout(15000);
        c.setInstanceFollowRedirects(true);
        c.setRequestProperty("User-Agent", "CloverChat");
        int code = c.getResponseCode();
        if (code != 200) {
            c.disconnect();
            return null;
        }
        Bitmap b;
        InputStream in = c.getInputStream();
        try {
            b = android.graphics.BitmapFactory.decodeStream(in);
        } finally {
            try {
                in.close();
            } catch (Throwable t) {
            }
            c.disconnect();
        }
        return b;
    }

    /** الصورة مقصوصة دايرة بنفس مقاس خانة الشريط */
    private static final class Circle extends Drawable {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        private final Bitmap bmp;

        Circle(Bitmap b) {
            bmp = b;
        }

        public void draw(Canvas c) {
            Rect r = getBounds();
            if (r.width() <= 0 || r.height() <= 0 || bmp == null || bmp.isRecycled()) {
                return;
            }
            float cx = r.exactCenterX();
            float cy = r.exactCenterY();
            float rad = Math.min(r.width(), r.height()) / 2.0f;
            BitmapShader sh = new BitmapShader(bmp, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            android.graphics.Matrix m = new android.graphics.Matrix();
            float side = Math.min(bmp.getWidth(), bmp.getHeight());
            float scale = (rad * 2.0f) / side;
            m.setScale(scale, scale);
            m.postTranslate(cx - (bmp.getWidth() * scale) / 2.0f, cy - (bmp.getHeight() * scale) / 2.0f);
            sh.setLocalMatrix(m);
            paint.setShader(sh);
            c.drawCircle(cx, cy, rad, paint);
        }

        public void setAlpha(int a) {
            paint.setAlpha(a);
        }

        public void setColorFilter(ColorFilter cf) {
            paint.setColorFilter(cf);
        }

        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }

        public android.graphics.drawable.Drawable.ConstantState getConstantState() {
            return new android.graphics.drawable.Drawable.ConstantState() {
                public android.graphics.drawable.Drawable newDrawable() {
                    return new Circle(bmp);
                }

                public int getChangingConfigurations() {
                    return 0;
                }
            };
        }
    }
}
