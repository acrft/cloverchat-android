package com.alamchat.app;

import android.app.Activity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.reflect.Field;
import java.util.LinkedHashMap;

/**
 * سطر تشخيص مؤقت على قايمة الشاتس: بيقول القايمة شايفة إيه بالظبط،
 * عشان نتأكد من سبب القايمة الفاضية من صورة واحدة بدل التخمين.
 */
public final class Diag {

    private Diag() {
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

    private static String tail(Object uid) {
        String s = uid == null ? "" : String.valueOf(uid);
        if (s.length() == 0 || s.equals("null")) {
            return "-";
        }
        return s.length() <= 6 ? s : s.substring(s.length() - 6);
    }

    private static String shortErr(String e) {
        if (e == null || e.length() == 0 || e.equals("null")) {
            return "";
        }
        String s = e.replace('\n', ' ');
        return s.length() > 28 ? s.substring(0, 28) : s;
    }

    public static void show(Activity act) {
        try {
            int id = act.getResources().getIdentifier("diagLine", "id", act.getPackageName());
            if (id == 0) {
                return;
            }
            TextView tv = (TextView) act.findViewById(id);
            if (tv == null) {
                return;
            }
            String live = "-";
            Object store = field(act, "store");
            if (store != null) {
                try {
                    live = String.valueOf(store.getClass().getMethod("getUid").invoke(store));
                } catch (Throwable t) {
                }
            }
            String rowsUid = tail(field(act, "rowsUid"));
            String gen = String.valueOf(field(act, "rowsGen"));

            int mapRows = 0;
            Object chats = field(act, "chats");
            if (chats instanceof LinkedHashMap) {
                synchronized (chats) {
                    mapRows = ((LinkedHashMap) chats).size();
                }
            }
            int shown = 0;
            Object listChats = field(act, "listChats");
            if (listChats instanceof LinearLayout) {
                shown = ((LinearLayout) listChats).getChildCount();
            }

            String err = "";
            try {
                err = shortErr(PollStat.INSTANCE.getListErr());
            } catch (Throwable t) {
            }
            String load = err.length() > 0 ? ("err " + err) : (mapRows == 0 ? "empty" : "ok");

            tv.setText("uid " + tail(live) + " · rows " + rowsUid + " · g " + gen
                    + " · map " + mapRows + " · shown " + shown + " · load " + load);
            tv.setVisibility(View.VISIBLE);
        } catch (Throwable t) {
        }
    }
}
