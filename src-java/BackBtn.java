package com.alamchat.app;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;

/**
 * زر الرجوع في هيدر المحادثة: المربع المدوّر كان بيترسم من غير السهم جواه.
 * الـsrc اللي في الـlayout مش بيوصل للشاشة، فالرسم هنا بقى من الكود مباشرة —
 * نفس شكل ic_back بالحرف (نفس النقط ونفس السُمك ونفس اللون) من غير أي مورد في النص.
 * الزرار نفسه شغال وبيعمل finish، فمفيش أي تغيير في سلوكه، بس السهم بقى بيترسم.
 * ولو الرسم من الكود فشل لأي سبب، بنرجع للمورد. كله متلفّف عشان مايوقّعش الشاشة.
 */
public final class BackBtn {

    /* نفس أرقام ic_back: viewport 24، النقط 9,6 → 15,12 → 9,18، سُمك 2.4، لون #ffedf7f2 */
    private static final float[] XS = {9f, 15f, 9f};
    private static final float[] YS = {6f, 12f, 18f};
    private static final float VIEWPORT = 24f;
    private static final float SIZE_DP = 20f;
    private static final float STROKE_DP = 2.4f;
    private static final int INK = 0xffedf7f2;

    private BackBtn() {
    }

    public static void apply(Activity a) {
        if (a == null) {
            return;
        }
        try {
            int id = a.getResources().getIdentifier("btnBack", "id", a.getPackageName());
            if (id == 0) {
                return;
            }
            View b = a.findViewById(id);
            if (b == null) {
                return;
            }
            ImageView iv = null;
            if (b instanceof ViewGroup) {
                ViewGroup g = (ViewGroup) b;
                for (int i = 0; i < g.getChildCount(); i++) {
                    View c = g.getChildAt(i);
                    if (c instanceof ImageView) {
                        iv = (ImageView) c;
                        break;
                    }
                }
                if (iv == null) {
                    iv = new ImageView(a);
                    FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(dp(a, SIZE_DP), dp(a, SIZE_DP));
                    lp.gravity = Gravity.CENTER;
                    iv.setLayoutParams(lp);
                    g.addView(iv);
                }
            }
            if (iv == null) {
                return;
            }
            iv.setLayoutParams(fix(iv, a));
            try {
                iv.setImageTintList(null);
            } catch (Throwable t) {
            }
            Drawable d = null;
            try {
                d = chevron(a);
            } catch (Throwable t) {
                d = null;
            }
            if (d != null) {
                iv.setImageDrawable(d);
            } else {
                int r = a.getResources().getIdentifier("ic_back", "drawable", a.getPackageName());
                if (r != 0) {
                    iv.setImageResource(r);
                }
            }
            iv.setAlpha(1f);
            iv.setVisibility(View.VISIBLE);
            b.setVisibility(View.VISIBLE);
        } catch (Throwable t) {
        }
    }

    private static Drawable chevron(Activity a) {
        float den = a.getResources().getDisplayMetrics().density;
        if (den <= 0f) {
            den = 1f;
        }
        int px = Math.round(SIZE_DP * den);
        if (px < 8) {
            px = 8;
        }
        Bitmap bmp = Bitmap.createBitmap(px, px, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bmp);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setColor(INK);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(STROKE_DP * den);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        float s = px / VIEWPORT;
        Path path = new Path();
        path.moveTo(XS[0] * s, YS[0] * s);
        path.lineTo(XS[1] * s, YS[1] * s);
        path.lineTo(XS[2] * s, YS[2] * s);
        c.drawPath(path, p);
        return new BitmapDrawable(a.getResources(), bmp);
    }

    private static ViewGroup.LayoutParams fix(ImageView iv, Activity a) {
        int s = dp(a, SIZE_DP);
        ViewGroup.LayoutParams lp = iv.getLayoutParams();
        if (lp == null) {
            FrameLayout.LayoutParams n = new FrameLayout.LayoutParams(s, s);
            n.gravity = Gravity.CENTER;
            return n;
        }
        if (lp.width != s || lp.height != s) {
            lp.width = s;
            lp.height = s;
        }
        if (lp instanceof FrameLayout.LayoutParams) {
            ((FrameLayout.LayoutParams) lp).gravity = Gravity.CENTER;
        }
        return lp;
    }

    private static int dp(Activity a, float v) {
        try {
            return Math.round(v * a.getResources().getDisplayMetrics().density);
        } catch (Throwable t) {
            return Math.round(v * 2f);
        }
    }
}
