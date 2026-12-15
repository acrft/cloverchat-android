package com.alamchat.app;

import android.content.Context;
import android.graphics.Typeface;
import android.widget.TextView;

/**
 * خط التطبيق لأي فيو بيتحط لها نوع خط افتراضي.
 * تمرير خط فاضي مع BOLD بيرجّع خط النظام (Roboto) اللي مالوش حروف عربية،
 * فالكلام العربي بيتحول لخط تاني حرف حرف. الدالة دي بتحط Tajawal بالوزن الصح بدله.
 */
public final class Faces {

    private static Typeface regular;
    private static Typeface bold;

    private Faces() {
    }

    public static Typeface face(Context c, boolean isBold) {
        try {
            if (isBold) {
                if (bold == null) {
                    bold = Typeface.createFromAsset(c.getAssets(), "fonts/Tajawal-Bold.ttf");
                }
                if (bold != null) {
                    return bold;
                }
            } else {
                if (regular == null) {
                    regular = Typeface.createFromAsset(c.getAssets(), "fonts/Tajawal-Regular.ttf");
                }
                if (regular != null) {
                    return regular;
                }
            }
        } catch (Throwable t) {
        }
        return Typeface.DEFAULT;
    }

    /** نفس setTypeface(tf, style) لكن بالخط اللي التطبيق بيستخدمه فعلاً */
    public static void style(TextView v, int style) {
        if (v == null) {
            return;
        }
        try {
            v.setTypeface(face(v.getContext(), (style & Typeface.BOLD) != 0), Typeface.NORMAL);
        } catch (Throwable t) {
        }
    }

    public static void bold(TextView v) {
        style(v, Typeface.BOLD);
    }

    public static void regular(TextView v) {
        style(v, Typeface.NORMAL);
    }
}
