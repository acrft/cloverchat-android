package com.alamchat.app;

import android.widget.ImageView;

/**
 * علامة صف المحادثة: القمر للذكاء الاصطناعي، والفقاعة للشات العام.
 * كل حاجة بالاسم وقت التشغيل، ومفيش أي رقم مورد ثابت، وأي فشل بيرجع للبرسيم العادي
 * بدل ما يوقّع الشاشة. المنطق هنا في جافا مش في الـsmali عشان مفيش لعب ريجسترات.
 */
public final class Marks {

    private Marks() {
    }

    public static void apply(ImageView v, CharSequence tag) {
        if (v == null) {
            return;
        }
        try {
            String t = tag == null ? "" : tag.toString();
            String name = t.length() == 0 ? "ic_mark_general" : "ic_mark_ai";
            String pkg = v.getContext().getPackageName();
            int id = v.getResources().getIdentifier(name, "drawable", pkg);
            if (id == 0) {
                id = v.getResources().getIdentifier("ic_clover", "drawable", pkg);
            }
            if (id != 0) {
                v.setImageResource(id);
            }
        } catch (Throwable t) {
            try {
                int id = v.getResources().getIdentifier("ic_clover", "drawable", v.getContext().getPackageName());
                if (id != 0) {
                    v.setImageResource(id);
                }
            } catch (Throwable t2) {
            }
        }
    }
}
