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
            GradientDrawable mask = new GradientDrawable();
            mask.setColor(Color.WHITE);
            mask.setShape(GradientDrawable.OVAL);
            RippleDrawable ripple = new RippleDrawable(
                    ColorStateList.valueOf(0x55FFFFFF), null, mask);
            v.setBackground(ripple);
        } catch (Throwable t) {
        }
    }

    public static void open(final Activity act) {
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
                        AttachSheet.openAvatar(act);
                    } catch (Throwable t) {
                    }
                }
            }));
            box.addView(row(act, "المعرض", new View.OnClickListener() {
                public void onClick(View v) {
                    d.dismiss();
                    gallery(act);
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

    private static void gallery(Activity act) {
        try {
            Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
            i.addCategory(Intent.CATEGORY_OPENABLE);
            i.setType("image/*");
            act.startActivityForResult(i, REQ_PHOTO);
        } catch (Throwable t) {
            try {
                Intent g = new Intent(Intent.ACTION_GET_CONTENT);
                g.setType("image/*");
                act.startActivityForResult(g, REQ_PHOTO);
            } catch (Throwable t2) {
            }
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
