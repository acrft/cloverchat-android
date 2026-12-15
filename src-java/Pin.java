package com.alamchat.app;

import android.app.Activity;
import android.graphics.Typeface;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * الشات العام و Clover AI فوق المحادثة، بنفس شكلهم في قائمة المحادثات.
 * أي حاجة هنا لو فشلت المحادثة بتفتح عادي: كله جوه try.
 */
public final class Pin {

    private Pin() {
    }

    private static int dp(Activity a, float v) {
        return Math.round(v * a.getResources().getDisplayMetrics().density);
    }

    private static int res(Activity a, String name, String type) {
        try {
            return a.getResources().getIdentifier(name, type, a.getPackageName());
        } catch (Throwable t) {
            return 0;
        }
    }

    private static LinearLayout.LayoutParams lp(Activity a) {
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        p.bottomMargin = dp(a, 8);
        return p;
    }

    private static LinearLayout card(Activity a, String icon, String title, String sub, String bg) {
        LinearLayout row = new LinearLayout(a);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
        int bgId = res(a, bg, "drawable");
        if (bgId != 0) {
            row.setBackgroundResource(bgId);
        }
        row.setPadding(dp(a, 12), dp(a, 10), dp(a, 12), dp(a, 10));

        int ic = res(a, icon, "drawable");
        if (ic != 0) {
            ImageView v = new ImageView(a);
            v.setImageResource(ic);
            LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(dp(a, 22), dp(a, 22));
            ilp.setMarginEnd(dp(a, 10));
            row.addView(v, ilp);
        }

        LinearLayout text = new LinearLayout(a);
        text.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        TextView t = new TextView(a);
        t.setText(title);
        t.setTextSize(14f);
        t.setTextColor(0xFFEDF5F4);
        try {
            t.setTypeface(Faces.face(a, true));
        } catch (Throwable x) {
        }
        TextView s = new TextView(a);
        s.setText(sub);
        s.setTextSize(11f);
        s.setTextColor(0xFFA1B4B6);
        s.setSingleLine(true);
        try {
            s.setTypeface(Faces.face(a, false));
        } catch (Throwable x) {
        }
        text.addView(t);
        text.addView(s);
        row.addView(text, tlp);
        return row;
    }

    private static String textOf(View v) {
        if (v == null) {
            return "";
        }
        if (v instanceof TextView) {
            CharSequence c = ((TextView) v).getText();
            return c == null ? "" : c.toString().trim();
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = g.getChildCount() - 1; i >= 0; i--) {
                String s = textOf(g.getChildAt(i));
                if (s.length() > 0) {
                    return s;
                }
            }
        }
        return "";
    }

    /** آخر رسالة في المحادثة نفسها، بعد ما تتحمّل */
    private static void fillLast(final Activity a, final LinearLayout host) {
        try {
            host.postDelayed(new Runnable() {
                public void run() {
                    try {
                        int id = res(a, "msgs", "id");
                        if (id == 0) {
                            return;
                        }
                        View msgs = a.findViewById(id);
                        if (!(msgs instanceof ViewGroup)) {
                            return;
                        }
                        ViewGroup g = (ViewGroup) msgs;
                        String last = "";
                        for (int i = g.getChildCount() - 1; i >= 0 && last.length() == 0; i--) {
                            last = textOf(g.getChildAt(i));
                        }
                        if (last.length() == 0) {
                            return;
                        }
                        if (last.length() > 40) {
                            last = last.substring(0, 40) + "…";
                        }
                        View first = host.getChildAt(0);
                        if (first instanceof ViewGroup) {
                            ViewGroup row = (ViewGroup) first;
                            View textCol = row.getChildCount() > 1 ? row.getChildAt(1) : null;
                            if (textCol instanceof ViewGroup) {
                                View sub = ((ViewGroup) textCol).getChildAt(1);
                                if (sub instanceof TextView) {
                                    ((TextView) sub).setText("أنت: " + last);
                                }
                            }
                        }
                    } catch (Throwable t) {
                    }
                }
            }, 900L);
        } catch (Throwable t) {
        }
    }

    public static void add(final Activity act) {
        try {
            final int id = res(act, "pinBlock", "id");
            if (id == 0) {
                return;
            }
            final View found = act.findViewById(id);
            if (!(found instanceof LinearLayout)) {
                return;
            }
            final LinearLayout host = (LinearLayout) found;
            host.removeAllViews();
            host.addView(card(act, "ic_mark_general", "الشات العام", "أنت: …", "card_glass_sm"), lp(act));
            host.addView(card(act, "ic_mark_ai", "Clover AI", "مساعدك الذكي", "row_ai_bg"), lp(act));
            fillLast(act, host);
        } catch (Throwable t) {
        }
    }
}
