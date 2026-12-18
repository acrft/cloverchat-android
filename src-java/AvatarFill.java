package com.alamchat.app;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.util.LruCache;
import android.widget.ImageView;

/**
 * صورة الحساب في الصفوف: أول حاجة بتترسم دايمًا هي دايرة الحرف، فمفيش مربع رمز ولا صورة مكسورة
 * حتى لو التحميل فشل بعد ما الصف ظهر. الصورة الحقيقية بتيجي بعدها في الخلفية وبتستبدلها لو وصلت.
 * الحرف بيتختار من أول حرف/رقم في الاسم، عشان الإيموجي والرموز مايتحولوش لمربع فاضي.
 */
public final class AvatarFill {

    private static final int SIZE = 96;
    private static final int[] PALETTE = {
            0xff2fb98a, 0xff3aa0c9, 0xff7b6cd9, 0xffc9822f, 0xffc05a8a, 0xff4aa96c
    };

    private static final LruCache<String, Bitmap> letters = new LruCache<String, Bitmap>(64);
    /** مين صاحب الصورة اللي على الـImageView دلوقتي، عشان الصفوف المعاد استخدامها */
    private static final java.util.WeakHashMap<ImageView, String> owner =
            new java.util.WeakHashMap<ImageView, String>();

    private AvatarFill() {
    }

    public static void apply(final ImageView v, final String url, final String name) {
        if (v == null) {
            return;
        }
        /* الأول نفس اللي كان بيحصل بالحرف: مفيش أي تغيير في شكل أي صورة بتتحمل */
        final String key = (url == null ? "" : url) + "|" + (name == null ? "" : name);
        try {
            String prev = owner.get(v);
            if (prev == null || !prev.equals(key)) {
                /* الصورة اللي على الصف مش بتاعة الصف ده: تتشال قبل التحميل */
                v.setImageDrawable(null);
                owner.put(v, key);
            }
        } catch (Throwable t) {
        }
        try {
            Avatars.INSTANCE.load(v, url, name);
        } catch (Throwable t) {
            letterNow(v, name);
            return;
        }
        /* وبعد شوية: لو مفيش صورة خالص، بنحط دايرة الحرف بدل المربع الفاضي */
        try {
            v.postDelayed(new Runnable() {
                public void run() {
                    try {
                        String now = owner.get(v);
                        if (now == null || !now.equals(key)) {
                            /* الصف اتعاد ربطه: مفيش حرف بالاسم القديم على حد تاني */
                            return;
                        }
                        if (v.getDrawable() == null) {
                            v.setImageBitmap(letter(name));
                        }
                    } catch (Throwable t) {
                    }
                }
            }, 900L);
        } catch (Throwable t) {
        }
    }

    private static void letterNow(ImageView v, String name) {
        try {
            v.setImageBitmap(letter(name));
        } catch (Throwable t) {
        }
    }

    private static Bitmap circle(Bitmap b) {
        try {
            return Avatars.INSTANCE.circle(b);
        } catch (Throwable t) {
            return b;
        }
    }

    /** أول حرف أو رقم في الاسم. لو مفيش، علامة استفهام — مش مربع */
    static String initial(String name) {
        try {
            String s = name == null ? "" : name.trim();
            for (int i = 0; i < s.length(); i++) {
                char ch = s.charAt(i);
                if (Character.isLetterOrDigit(ch)) {
                    return String.valueOf(Character.toUpperCase(ch));
                }
            }
        } catch (Throwable t) {
        }
        return "?";
    }

    static Bitmap letter(String name) {
        String key = initial(name);
        try {
            Bitmap cached = letters.get(key);
            if (cached != null) {
                return cached;
            }
        } catch (Throwable t) {
        }
        Bitmap bm = Bitmap.createBitmap(SIZE, SIZE, Bitmap.Config.ARGB_8888);
        try {
            Canvas c = new Canvas(bm);
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            p.setColor(PALETTE[Math.abs(key.hashCode()) % PALETTE.length]);
            c.drawCircle(SIZE / 2f, SIZE / 2f, SIZE / 2f, p);
            p.setColor(0xff04241a);
            p.setTextSize(SIZE * 0.44f);
            p.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            p.setTextAlign(Paint.Align.CENTER);
            Paint.FontMetrics fm = p.getFontMetrics();
            float y = SIZE / 2f - (fm.ascent + fm.descent) / 2f;
            c.drawText(key, SIZE / 2f, y, p);
        } catch (Throwable t) {
        }
        try {
            letters.put(key, bm);
        } catch (Throwable t) {
        }
        return bm;
    }
}
