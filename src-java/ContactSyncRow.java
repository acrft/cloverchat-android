package com.alamchat.app;

import android.app.Activity;
import android.content.Intent;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;

/**
 * صف "جهات الاتصال" في شاشة الحساب: عنوان، وتحته آخر مزامنة، وعلى الشمال مفتاح.
 * نفس شكل صفوف الشاشة (كارت غامق بحواف مدورة وخطوط التطبيق)، مش ألوان واتساب.
 * المفتاح بيقفل/يفتح مزامنة جهات الاتصال فعلًا، ولما يتفتح بيفتح شاشة جهات الاتصال
 * اللي بتنفّذ المزامنة، فأول ما يرجع السطر بيتحدّث.
 */
public final class ContactSyncRow {

    private static final int CARD = 0xFF16241F;
    private static final int INK = 0xFFEDF5F4;
    private static final int MUTED = 0xFF8FB3A9;

    private ContactSyncRow() {
    }

    private static int dp(View v, float d) {
        return Math.round(d * v.getResources().getDisplayMetrics().density);
    }

    private static int id(Activity a, String name) {
        try {
            return a.getResources().getIdentifier(name, "id", a.getPackageName());
        } catch (Throwable t) {
            return 0;
        }
    }

    public static void bind(final Activity a) {
        try {
            int containerId = id(a, "settingsBody");
            View found = containerId == 0 ? null : a.findViewById(containerId);
            if (!(found instanceof LinearLayout)) {
                return;
            }
            LinearLayout host = (LinearLayout) found;
            if (host.findViewWithTag("contactSyncRow") != null) {
                refresh(a);
                return;
            }
            host.addView(card(a), 0);
        } catch (Throwable t) {
        }
    }

    /** بيتنادى في onResume: السطر والمفتاح يعكسوا اللي حصل فعلًا */
    public static void refresh(Activity a) {
        try {
            int containerId = id(a, "settingsBody");
            View found = containerId == 0 ? null : a.findViewById(containerId);
            if (!(found instanceof LinearLayout)) {
                return;
            }
            View row = ((LinearLayout) found).findViewWithTag("contactSyncRow");
            if (row == null) {
                return;
            }
            TextView sub = (TextView) row.findViewWithTag("contactSyncLine");
            if (sub != null) {
                sub.setText(ContactSync.lastLine(a));
            }
            Switch sw = (Switch) row.findViewWithTag("contactSyncSwitch");
            if (sw != null) {
                boolean on = ContactSync.enabled(a);
                if (sw.isChecked() != on) {
                    sw.setChecked(on);
                }
            }
        } catch (Throwable t) {
        }
    }

    private static View card(final Activity a) {
        /* نفس شكل صف الإشعارات في نفس الشاشة: عنوان 14 عريض، سطر 11 باهت، ومفتاح
           بنفس الـthumb والـtrack بتوع التطبيق — مش كارت ولا ألوان واتساب */
        LinearLayout line = new LinearLayout(a);
        line.setOrientation(LinearLayout.HORIZONTAL);
        line.setGravity(Gravity.CENTER_VERTICAL);
        line.setTag("contactSyncRow");
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(line, 16);
        lp.bottomMargin = dp(line, 4);
        line.setLayoutParams(lp);

        LinearLayout texts = new LinearLayout(a);
        texts.setOrientation(LinearLayout.VERTICAL);
        line.addView(texts, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView title = new TextView(a);
        title.setText("جهات الاتصال");
        title.setTextSize(14f);
        title.setTextColor(INK);
        try {
            title.setTypeface(Faces.face(a, true));
        } catch (Throwable t) {
        }
        texts.addView(title);

        TextView sub = new TextView(a);
        sub.setTag("contactSyncLine");
        sub.setText(ContactSync.lastLine(a));
        sub.setTextSize(11f);
        sub.setTextColor(MUTED);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = dp(line, 2);
        texts.addView(sub, slp);

        final Switch sw = new Switch(a);
        sw.setTag("contactSyncSwitch");
        sw.setChecked(ContactSync.enabled(a));
        sw.setShowText(false);
        sw.setSwitchMinWidth(dp(sw, 60));
        sw.setSwitchPadding(dp(sw, 10));
        sw.setMinimumWidth(dp(sw, 56));
        sw.setMinimumHeight(dp(sw, 32));
        try {
            int thumb = a.getResources().getIdentifier("sw_thumb", "drawable", a.getPackageName());
            int track = a.getResources().getIdentifier("sw_track", "drawable", a.getPackageName());
            if (thumb != 0) {
                sw.setThumbResource(thumb);
            }
            if (track != 0) {
                sw.setTrackResource(track);
            }
        } catch (Throwable t) {
        }
        sw.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            public void onCheckedChanged(CompoundButton b, boolean checked) {
                if (b == null) {
                    return;
                }
                ContactSync.setEnabled(a, checked);
                if (!checked) {
                    return;
                }
                /* من غير إذن جهات الاتصال مفيش قراءة: بنطلبه، وبعد الموافقة يشغّل المفتاح تاني */
                try {
                    if (!LocalName.granted(a)) {
                        LocalName.ask(a);
                        return;
                    }
                } catch (Throwable t) {
                }
                /* مزامنة صامتة: مفيش شاشة بتتفتح، المفتاح بيشغّل نفس خطوات المزامنة
                   في الخلفية والسطر بيتحدّث أول ما تخلص */
                ContactSync.runNow(a);
                a.getWindow().getDecorView().postDelayed(new Runnable() {
                    public void run() {
                        refresh(a);
                    }
                }, 2500L);
            }
        });
        line.addView(sw);
        return line;
    }
}
