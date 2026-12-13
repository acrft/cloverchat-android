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

    /** علامة على صفوف الـskeleton عشان تفرق عن الصفوف الحقيقية وقت عدّ الصفوف */
    private static final String SKEL_TAG = "skel";

    private ListState() {
    }

    private static void clearSkeleton(LinearLayout list) {
        if (list == null) {
            return;
        }
        for (int i = list.getChildCount() - 1; i >= 0; i--) {
            View c = list.getChildAt(i);
            if (c != null && SKEL_TAG.equals(c.getTag())) {
                list.removeViewAt(i);
            }
        }
    }

    private static int realRows(LinearLayout list) {
        if (list == null) {
            return 0;
        }
        int n = 0;
        for (int i = 0; i < list.getChildCount(); i++) {
            View c = list.getChildAt(i);
            if (c != null && !SKEL_TAG.equals(c.getTag())) {
                n++;
            }
        }
        return n;
    }

    private static boolean spinner(Activity act) {
        Object p = field(act, "progress");
        return p instanceof View && ((View) p).getVisibility() == View.VISIBLE;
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

    /** صفوف هيكلية بنفس شكل المرجع: دايرة على اليمين، شريطين في النص، وحبة صغيرة على الشمال */
    private static void skeleton(Activity act, LinearLayout list) {
        if (list == null || list.getChildCount() > 0) {
            return;
        }
        android.util.DisplayMetrics dm = act.getResources().getDisplayMetrics();
        float scale = Math.min(1.35f, dm.widthPixels / (dm.density * 360f));
        int rowH = dp(act, 65);
        int avail = list.getHeight();
        if (avail <= 0) {
            avail = dm.heightPixels - dp(act, 260);
        }
        int count = Math.max(8, avail / Math.max(1, rowH) + 1);
        int nameW = Math.round(dp(act, 231) * scale);
        int subW = Math.round(dp(act, 201) * scale);
        int pillW = Math.round(dp(act, 27) * scale);
        int grey = 0xff2c3134;
        for (int i = 0; i < count; i++) {
            LinearLayout row = new LinearLayout(act);
            row.setTag(SKEL_TAG);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(android.view.Gravity.CENTER_VERTICAL);
            row.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
            row.setPaddingRelative(dp(act, 10), 0, dp(act, 10), 0);

            View av = block(act, 41, 41, grey, 21);
            row.addView(av, new LinearLayout.LayoutParams(dp(act, 41), dp(act, 41)));

            LinearLayout tx = new LinearLayout(act);
            tx.setOrientation(LinearLayout.VERTICAL);
            tx.setGravity(android.view.Gravity.RIGHT);
            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(nameW,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            tlp.rightMargin = dp(act, 10);
            View name = block(act, nameW, 14, grey, 4);
            tx.addView(name, new LinearLayout.LayoutParams(nameW, dp(act, 14)));
            View sub = block(act, subW, 10, grey, 3);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(subW, dp(act, 10));
            slp.topMargin = dp(act, 8);
            tx.addView(sub, slp);
            row.addView(tx, tlp);

            View spacer = new View(act);
            row.addView(spacer, new LinearLayout.LayoutParams(0, 1, 1f));

            LinearLayout pillBox = new LinearLayout(act);
            pillBox.setOrientation(LinearLayout.VERTICAL);
            pillBox.setGravity(android.view.Gravity.TOP);
            pillBox.setPadding(0, dp(act, 18), 0, 0);
            View pill = block(act, pillW, 10, grey, 5);
            pillBox.addView(pill, new LinearLayout.LayoutParams(pillW, dp(act, 10)));
            row.addView(pillBox, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.MATCH_PARENT));

            list.addView(row, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, rowH));
        }
    }

    public static void apply(Activity act) {
        try {
            Nav.install(act);
            Fail.drain(act);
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

            int real = realRows(list);

            // في صفوف على الشاشة (حقيقية أو من الكاش): النص ما يظهرش أبداً
            if (rows > 0 || real > 0) {
                if (empty != null) {
                    empty.setVisibility(View.GONE);
                }
                clearSkeleton(list);
                return;
            }

            // لسه بيحمّل أو بيعمل refresh: مفيش نص، والـskeleton بيغطي التحميل البارد
            boolean loading = !EmptyState.done(act) || spinner(act);
            if (loading) {
                if (empty != null) {
                    empty.setVisibility(View.GONE);
                }
                skeleton(act, list);
                return;
            }

            // تحميل خلص فعلاً ومفيش ولا صف
            clearSkeleton(list);
            if (empty != null) {
                empty.setVisibility(View.VISIBLE);
            }
        } catch (Throwable t) {
        }
    }
}
