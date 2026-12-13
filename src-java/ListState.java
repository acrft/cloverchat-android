package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.reflect.Field;
import java.util.LinkedHashMap;

/**
 * حالة القايمة: صفوف حقيقية، أو skeleton أثناء التحميل، أو "مفيش محادثات" بعد ما
 * التحميل يخلص فعلاً. التلاتة مش بيظهروا مع بعض أبداً.
 */
public final class ListState {

    private ListState() {
    }

    private static Object field(Object o, String name) {
        try {
            Field f = o.getClass().getDeclaredField(name);
            f.setAccessible(true);
            return f.get(o);
        } catch (Throwable t) {
            return null;
        }
    }

    private static int dp(Context c, int v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    private static View block(Context c, int w, int h, int color, int radius) {
        View v = new View(c);
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(dp(c, radius));
        v.setBackground(g);
        return v;
    }

    /** صفوف هيكلية بنفس شكل صف الشات: دايرة على اليمين وشريطين مكان الاسم وآخر رسالة */
    private static void skeleton(Activity act, LinearLayout list) {
        if (list == null || list.getChildCount() > 0) {
            return;
        }
        for (int i = 0; i < 6; i++) {
            LinearLayout row = new LinearLayout(act);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(android.view.Gravity.CENTER_VERTICAL);
            row.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
            row.setPaddingRelative(dp(act, 10), 0, dp(act, 15), 0);

            View av = block(act, 36, 36, 0xff20363c, 18);
            row.addView(av, new LinearLayout.LayoutParams(dp(act, 36), dp(act, 36)));

            LinearLayout tx = new LinearLayout(act);
            tx.setOrientation(LinearLayout.VERTICAL);
            tx.setGravity(android.view.Gravity.RIGHT);
            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            tlp.rightMargin = dp(act, 10);
            View name = block(act, 120, 12, 0xff233a40, 6);
            tx.addView(name, new LinearLayout.LayoutParams(dp(act, 120), dp(act, 12)));
            View sub = block(act, 86, 10, 0xff1d3137, 5);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(dp(act, 86), dp(act, 10));
            slp.topMargin = dp(act, 7);
            tx.addView(sub, slp);
            row.addView(tx, tlp);

            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(act, 62));
            list.addView(row, lp);
        }
    }

    public static void apply(Activity act) {
        try {
            int rows = 0;
            Object chats = field(act, "chats");
            if (chats instanceof LinkedHashMap) {
                synchronized (chats) {
                    rows = ((LinkedHashMap) chats).size();
                }
            }
            int id = act.getResources().getIdentifier("emptyState", "id", act.getPackageName());
            TextView empty = id == 0 ? null : (TextView) act.findViewById(id);
            Object listObj = field(act, "listChats");
            LinearLayout list = listObj instanceof LinearLayout ? (LinearLayout) listObj : null;

            if (rows > 0) {
                if (empty != null) {
                    empty.setVisibility(View.GONE);
                }
                return;
            }
            if (EmptyState.done(act)) {
                if (empty != null) {
                    empty.setVisibility(View.VISIBLE);
                }
                return;
            }
            if (empty != null) {
                empty.setVisibility(View.GONE);
            }
            skeleton(act, list);
        } catch (Throwable t) {
        }
    }
}
