package com.alamchat.app;

import android.app.Activity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * رقم التليفون في سطر عربي بيتقلب بصريًا (+20 121 776 7147 يظهر 7147 776 121 20+).
 * الحل: علامة بداية ونهاية لعزل اتجاه LTR حوالين الأرقام بس.
 */
public final class Bidi {

    private static final Pattern PHONE = Pattern.compile("(\\+?\\d[\\d\\s\\-]{5,}\\d)");
    private static final String LRI = "\u2066";
    private static final String PDI = "\u2069";

    private Bidi() {
    }

    public static void fixProfile(Activity a) {
        if (a == null) {
            return;
        }
        try {
            walk(a, "phoneBox");
            walk(a, "linkedBox");
        } catch (Throwable t) {
        }
    }

    private static void walk(Activity a, String box) {
        int id = a.getResources().getIdentifier(box, "id", a.getPackageName());
        View root = id == 0 ? null : a.findViewById(id);
        if (root == null) {
            return;
        }
        fix(root);
    }

    private static void fix(View v) {
        if (v instanceof TextView) {
            TextView t = (TextView) v;
            CharSequence cs = t.getText();
            String s = cs == null ? "" : cs.toString();
            if (s.length() > 0 && !s.contains(LRI)) {
                Matcher m = PHONE.matcher(s);
                StringBuffer sb = new StringBuffer();
                boolean any = false;
                while (m.find()) {
                    any = true;
                    m.appendReplacement(sb, Matcher.quoteReplacement(LRI + m.group(1) + PDI));
                }
                if (any) {
                    m.appendTail(sb);
                    t.setText(sb.toString());
                }
            }
            return;
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                fix(g.getChildAt(i));
            }
        }
    }
}
