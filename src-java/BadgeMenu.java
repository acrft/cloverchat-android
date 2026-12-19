package com.alamchat.app;

import android.app.Activity;
import android.app.Dialog;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.content.res.ColorStateList;
import android.net.Uri;
import android.os.Build;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.LinearLayout;
import android.widget.FrameLayout;
import android.widget.TextView;

/** شيت صغير من اختيارين بس: الكاميرا أو المعرض. */
public final class BadgeMenu {
    private static final int REQ_PHOTO = 0xbb9;

    private BadgeMenu() {
    }

    /** علامة إن الشارة زرار: رِبِل خفيف على نفس الشكل. */
    public static void decorate(View v) {
        try {
            if (v == null) {
                return;
            }
            /* الشارة نفسها: دايرة خضرا مليانة، والرِبِل فوقها كـforeground.
               قبل كده كنا بنستبدل الخلفية بالرِبِل، فالدايرة الخضرا كانت بتختفي. */
            GradientDrawable fill = new GradientDrawable();
            fill.setShape(GradientDrawable.OVAL);
            fill.setColor(0xFF36E99E);
            v.setBackground(fill);
            GradientDrawable mask = new GradientDrawable();
            mask.setColor(Color.WHITE);
            mask.setShape(GradientDrawable.OVAL);
            if (android.os.Build.VERSION.SDK_INT >= 23) {
                v.setForeground(new RippleDrawable(ColorStateList.valueOf(0x55FFFFFF), null, mask));
            }
        } catch (Throwable t) {
        }
    }


    /** شارة الكاميرا بترجع جوه الصورة زي 5.48، ومفيش أي حاجة تحتها */
    public static void controls(final Activity act) {
        try {
            int idBadge = act.getResources().getIdentifier("changePhoto", "id", act.getPackageName());
            View badge = idBadge == 0 ? null : act.findViewById(idBadge);
            if (badge == null) {
                return;
            }
            badge.setVisibility(View.VISIBLE);
            /* رِبِل خفيف على الشكل الأصلي، من غير ما نغيّر لونه أو مقاسه */
            if (badge.getBackground() != null && android.os.Build.VERSION.SDK_INT >= 23) {
                android.graphics.drawable.Drawable orig = badge.getBackground();
                GradientDrawable mask = new GradientDrawable();
                mask.setShape(GradientDrawable.OVAL);
                mask.setColor(Color.WHITE);
                badge.setForeground(new RippleDrawable(ColorStateList.valueOf(0x55FFFFFF), null, mask));
            }
            badge.setClickable(true);
        } catch (Throwable t) {
        }
    }

    private static View cameraButton(final Activity act, View.OnClickListener l) {
        android.widget.ImageView iv = new android.widget.ImageView(act);
        try {
            int id = act.getResources().getIdentifier("ic_camera", "drawable", act.getPackageName());
            if (id != 0) {
                iv.setImageResource(id);
            }
            iv.setColorFilter(0xFFFFFFFF);
            iv.setScaleType(android.widget.ImageView.ScaleType.CENTER_INSIDE);
        } catch (Throwable t) {
        }
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(0xFF3DDC84);
        GradientDrawable mask = new GradientDrawable();
        mask.setShape(GradientDrawable.OVAL);
        mask.setColor(Color.WHITE);
        iv.setBackground(new RippleDrawable(ColorStateList.valueOf(0x55FFFFFF), g, mask));
        iv.setClickable(true);
        iv.setOnClickListener(l);
        return iv;
    }

    private static View button(final Activity act, String glyph, View.OnClickListener l) {
        TextView tv = new TextView(act);
        tv.setText(glyph);
        tv.setTextSize(20f);
        tv.setTextColor(0xFFFFFFFF);
        tv.setGravity(Gravity.CENTER);
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(0xFF3DDC84);
        GradientDrawable mask = new GradientDrawable();
        mask.setShape(GradientDrawable.OVAL);
        mask.setColor(Color.WHITE);
        tv.setBackground(new RippleDrawable(ColorStateList.valueOf(0x55FFFFFF), g, mask));
        tv.setClickable(true);
        tv.setOnClickListener(l);
        return tv;
    }

    public static void open(final Activity act) {
        /* شارة الكاميرا والقلم بيفتحوا اختيارين: الكاميرا أو المعرض. */
        sheet(act, REQ_PHOTO);
    }

    /** نفس الشيت من المحادثة: كود الطلب بيوصّل النتيجة لصاحب الشاشة الصح. */
    public static void open(final Activity act, final int request) {
        sheet(act, request);
    }

    /** المعرض من صورة البروفايل نفسها */
    public static void openGallery(final Activity act) {
        gallery(act, REQ_PHOTO);
    }

    private static void sheet(final Activity act, final int request) {
        try {
            final Dialog d = new Dialog(act);
            d.requestWindowFeature(Window.FEATURE_NO_TITLE);
            LinearLayout box = new LinearLayout(act);
            box.setOrientation(LinearLayout.VERTICAL);
            box.setPadding(dp(act, 12), dp(act, 10), dp(act, 12), dp(act, 18));
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(0xFF16241F);
            bg.setCornerRadii(new float[]{dp(act, 22), dp(act, 22), dp(act, 22), dp(act, 22), 0, 0, 0, 0});
            box.setBackground(bg);

            View handle = new View(act);
            GradientDrawable hb = new GradientDrawable();
            hb.setColor(0xFF3C5650);
            hb.setCornerRadius(dp(act, 2));
            handle.setBackground(hb);
            LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(dp(act, 40), dp(act, 4));
            hlp.gravity = Gravity.CENTER_HORIZONTAL;
            hlp.bottomMargin = dp(act, 12);
            box.addView(handle, hlp);

            box.addView(row(act, "الكاميرا", new View.OnClickListener() {
                public void onClick(View v) {
                    d.dismiss();
                    try {
                        AttachSheet.shoot(act, request);
                    } catch (Throwable t) {
                    }
                }
            }));
            box.addView(row(act, "المعرض", new View.OnClickListener() {
                public void onClick(View v) {
                    d.dismiss();
                    gallery(act, request);
                }
            }));

            d.setContentView(box);
            Window w = d.getWindow();
            if (w != null) {
                w.setBackgroundDrawable(new ColorDrawable(0x00000000));
                w.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                w.setGravity(Gravity.BOTTOM);
            }
            d.show();
        } catch (Throwable t) {
        }
    }

    /** المعرض: منتقي صور النظام (زي واتساب)، مش تطبيق الملفات */
    private static void gallery(Activity act, final int request) {
        Intent i = null;
        try {
            if (android.os.Build.VERSION.SDK_INT >= 33) {
                i = new Intent(android.provider.MediaStore.ACTION_PICK_IMAGES);
                i.setType("image/*");
                if (act.getPackageManager().resolveActivity(i, 0) == null) {
                    i = null;
                }
            }
        } catch (Throwable t) {
            i = null;
        }
        if (i == null) {
            i = new Intent(Intent.ACTION_GET_CONTENT);
            i.setType("image/*");
            i.addCategory(Intent.CATEGORY_OPENABLE);
        }
        try {
            act.startActivityForResult(i, request);
        } catch (Throwable t) {
        }
    }

    private static TextView row(final Activity act, String label, View.OnClickListener l) {
        TextView tv = new TextView(act);
        tv.setText(label);
        tv.setTextSize(17f);
        tv.setTextColor(0xFFEDF5F4);
        tv.setGravity(Gravity.CENTER);
        tv.setTypeface(Faces.face(act, true));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0xFF1D302B);
        bg.setCornerRadius(dp(act, 14));
        tv.setBackground(bg);
        tv.setClickable(true);
        tv.setOnClickListener(l);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(act, 56));
        lp.topMargin = dp(act, 8);
        tv.setLayoutParams(lp);
        return tv;
    }

    private static int dp(Activity a, int v) {
        return (int) (v * a.getResources().getDisplayMetrics().density + 0.5f);
    }
}
