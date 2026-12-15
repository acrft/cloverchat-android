package com.alamchat.app;

import android.app.Activity;
import android.view.View;
import android.widget.CompoundButton;
import android.widget.Switch;
import android.widget.TextView;

/** سويتش "الخدمة في الخلفية": بيعرض حالة الخدمة الحقيقية، وبيشغلها ويوقفها */
public final class ServiceToggle {

    private ServiceToggle() { }

    public static void bind(final Activity a) {
        try {
            final Switch sw = (Switch) a.findViewById(
                    a.getResources().getIdentifier("swBackground", "id", a.getPackageName()));
            final TextView state = (TextView) a.findViewById(
                    a.getResources().getIdentifier("svcState", "id", a.getPackageName()));
            if (sw == null) {
                return;
            }
            sw.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                public void onCheckedChanged(CompoundButton b, boolean on) {
                    try {
                        Background.set(a, on);
                        paint(a, sw, state);
                    } catch (Throwable t) {
                    }
                }
            });
            paint(a, sw, state);
            tick(a, sw, state);
        } catch (Throwable t) {
        }
    }

    /** السويتش بيتظبط من غير ما يشغّل المستمع، عشان مايحصلش تشغيل/إيقاف من نفسه */
    private static void paint(Activity a, Switch sw, TextView state) {
        try {
            boolean on = Background.running(a);
            if (sw.isChecked() != on) {
                CompoundButton.OnCheckedChangeListener l = null;
                sw.setOnCheckedChangeListener(null);
                sw.setChecked(on);
                sw.setOnCheckedChangeListener(listener(a, sw, state));
            }
            if (state != null) {
                state.setText(on ? "شغالة — بتفضل تستقبل الرسايل في الخلفية"
                        : "متوقفة — مش هتستقبل حاجة لحد ما تفتح التطبيق");
            }
        } catch (Throwable t) {
        }
    }

    private static CompoundButton.OnCheckedChangeListener listener(final Activity a, final Switch sw, final TextView state) {
        return new CompoundButton.OnCheckedChangeListener() {
            public void onCheckedChanged(CompoundButton b, boolean on) {
                try {
                    Background.set(a, on);
                    paint(a, sw, state);
                } catch (Throwable t) {
                }
            }
        };
    }

    /** بيتابع الحالة الحقيقية كل ثانية ونص وهي الشاشة مفتوحة */
    private static void tick(final Activity a, final Switch sw, final TextView state) {
        try {
            sw.postDelayed(new Runnable() {
                public void run() {
                    try {
                        if (a.isFinishing()) {
                            return;
                        }
                        paint(a, sw, state);
                    } catch (Throwable t) {
                    }
                    try {
                        sw.postDelayed(this, 1500L);
                    } catch (Throwable t) {
                    }
                }
            }, 1500L);
        } catch (Throwable t) {
        }
    }
}
