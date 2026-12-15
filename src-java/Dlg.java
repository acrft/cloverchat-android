package com.alamchat.app;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Typeface;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;

/**
 * خط التطبيق على أي نافذة منبثقة: العنوان والنص والزراير.
 * نوافذ AlertDialog الافتراضية بتاخد خط النظام، وده مالوش حروف عربية،
 * فبعد ما النافذة تظهر بنلف على كل TextView جواها ونحط Tajawal.
 */
public final class Dlg {

    /* alertTitle مش من أسماء android.R العامة، فبنجيبه من موارد النظام مرة واحدة */
    private static int alertTitle = -1;

    private Dlg() {
    }

    public static void fix(Dialog d) {
        if (d == null) {
            return;
        }
        try {
            if (alertTitle == -1) {
                alertTitle = d.getContext().getResources()
                        .getIdentifier("alertTitle", "id", "android");
                if (alertTitle < 0) {
                    alertTitle = 0;
                }
            }
        } catch (Throwable t) {
            alertTitle = 0;
        }
        try {
            if (d.getWindow() == null) {
                return;
            }
            walk(d.getWindow().getDecorView(), d.getContext());
        } catch (Throwable t) {
        }
    }

    /** بديل show() للـ Builder: يعرض النافذة وبعدها يحط خط التطبيق على محتواها */
    public static android.app.AlertDialog show(android.app.AlertDialog.Builder b) {
        android.app.AlertDialog d = b.show();
        fix(d);
        return d;
    }

    public static void fixView(View v, Context c) {
        walk(v, c);
    }

    private static void walk(View v, Context c) {
        if (v == null || c == null) {
            return;
        }
        if (v instanceof TextView) {
            TextView t = (TextView) v;
            try {
                int id = t.getId();
                boolean strong = id == android.R.id.title
                        || id == android.R.id.button1
                        || id == android.R.id.button2
                        || id == android.R.id.button3
                        || (alertTitle != 0 && id == alertTitle);
                if (!strong) {
                    /* الوزن اللي التخطيط حدده يفضل زي ما هو، بنغيّر الخط بس */
                    Typeface cur = t.getTypeface();
                    strong = cur != null && cur.getStyle() != Typeface.NORMAL;
                }
                Typeface tf = Faces.face(c, strong);
                if (tf != null) {
                    t.setTypeface(tf, Typeface.NORMAL);
                }
            } catch (Throwable x) {
            }
            return;
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            int n = g.getChildCount();
            for (int i = 0; i < n; i++) {
                walk(g.getChildAt(i), c);
            }
        }
    }
}
