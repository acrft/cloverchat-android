package com.alamchat.app;

import android.widget.ImageView;

/**
 * صورة صف المحادثة الخاصة: الذكاء الاصطناعي والشات العام.
 *
 * القاعدة: الصف والهيدر لازم يرتسموا من نفس المصدر بالظبط، عشان اللي في القايمة
 * يبقى هو هو اللي في المحادثة. الهيدر في ChatActivity بيرسم لمحادثة ai والمجموعة
 * نفس اللوجو من نفس العنوان بنفس الاحتياطي، فالصفوف دي بتعمل نفس النداء بالحرف.
 * مفيش علامة تانية هنا، ومفيش أي تغيير في أي صف عادي: الدالة دي بتتنادى من
 * specialRow بس.
 */
public final class Marks {

    /** نفس العنوان اللي في ChatActivity لرأس محادثة الذكاء الاصطناعي والمجموعة. */
    private static final String LOGO = "https://cloverchat.github.io/assets/images/cloverchat.webp";

    private Marks() {
    }

    public static void apply(ImageView v, CharSequence tag) {
        if (v == null) {
            return;
        }
        int clover = 0;
        try {
            clover = v.getResources().getIdentifier("ic_clover", "drawable", v.getContext().getPackageName());
        } catch (Throwable t) {
        }
        try {
            /* الهيدر بيسيب الصورة على FIT_CENTER، فالصف بيعمل نفس الحاجة */
            v.setScaleType(ImageView.ScaleType.FIT_CENTER);
        } catch (Throwable t) {
        }
        if (clover != 0) {
            try {
                Avatars.INSTANCE.loadOr(v, LOGO, clover);
                return;
            } catch (Throwable t) {
            }
            try {
                v.setImageResource(clover);
            } catch (Throwable t) {
            }
        }
    }
}
