package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.widget.ImageView;

/**
 * علامة المحادثة: القمر للذكاء الاصطناعي، والفقاعة للشات العام.
 *
 * مصدر واحد للقرار: draw() هي اللي بتختار الصورة، واللي بيختلف هو المفتاح بس —
 * صف القايمة بيمرّر وسم المحادثة، وهيدر المحادثة بيمرّر وضعه. عشان كده مستحيل
 * الصف والهيدر يتفقوا على حاجة ويختلفوا على التانية.
 * كل حاجة بالاسم وقت التشغيل، ومفيش أي رقم مورد ثابت، وأي فشل بيرجع للبرسيم العادي
 * بدل ما يوقّع الشاشة. المنطق هنا في جافا مش في الـsmali عشان مفيش لعب ريجسترات.
 */
public final class Marks {

    /** اللوجو اللي هيدر محادثة عادية (dm) بيرسمه — زي ما كان بالظبط. */
    private static final String LOGO = "https://cloverchat.github.io/assets/images/cloverchat.webp";

    private Marks() {
    }

    /** صف القايمة: الوسم هو اللي بيحدد العلامة. */
    public static void apply(ImageView v, CharSequence tag) {
        String t = tag == null ? "" : tag.toString();
        draw(v, t.length() > 0);
    }

    /**
     * هيدر المحادثات الخاصة: الذكاء الاصطناعي والعام بس.
     * الوضع بيتقري من الـintent، والقرار بيروح لـdraw() زي الصف بالظبط.
     * أي وضع تاني مبيوصلش هنا أصلاً — المحادثة العادية ليها مسارها القديم في ChatActivity.
     */
    public static void applyHeader(ImageView v) {
        String mode = modeOf(v);
        if ("ai".equals(mode)) {
            draw(v, true);
            return;
        }
        if ("global".equals(mode)) {
            draw(v, false);
            return;
        }
        logo(v);
    }

    /** القرار الوحيد: مين بياخد القمر ومين بياخد الفقاعة. */
    private static void draw(ImageView v, boolean ai) {
        if (v == null) {
            return;
        }
        try {
            String pkg = v.getContext().getPackageName();
            int id = v.getResources().getIdentifier(ai ? "ic_mark_ai" : "ic_mark_general", "drawable", pkg);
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

    private static void logo(ImageView v) {
        if (v == null) {
            return;
        }
        int clover = 0;
        try {
            clover = v.getResources().getIdentifier("ic_clover", "drawable", v.getContext().getPackageName());
        } catch (Throwable t) {
        }
        if (clover == 0) {
            return;
        }
        try {
            Avatars.INSTANCE.loadOr(v, LOGO, clover);
        } catch (Throwable t) {
            try {
                v.setImageResource(clover);
            } catch (Throwable t2) {
            }
        }
    }

    /** وضع المحادثة اللي الهيدر فاتحها، من الـintent اللي فتحها. */
    private static String modeOf(ImageView v) {
        try {
            Context c = v.getContext();
            if (c instanceof Activity) {
                Intent i = ((Activity) c).getIntent();
                String m = i == null ? null : i.getStringExtra("mode");
                if (m != null && m.length() > 0) {
                    return m;
                }
            }
        } catch (Throwable t) {
        }
        return "dm";
    }
}
