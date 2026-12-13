package com.alamchat.app;

import android.app.Activity;
import android.widget.LinearLayout;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.LinkedHashMap;

/**
 * عرض القايمة لازم يحصل على الـUI thread، والعلامة اللي بتقول "اتعرضت خلاص"
 * مش دليل إن اللي على الشاشة فيه صفوف فعلاً.
 */
public final class Render implements Runnable {

    private final Activity act;

    public Render(Activity a) {
        act = a;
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

    public void run() {
        try {
            Method m = act.getClass().getDeclaredMethod("renderList");
            m.setAccessible(true);
            m.invoke(act);
        } catch (Throwable t) {
        }
    }

    /** الصفوف في الذاكرة بس مش على الشاشة: لازم نعيد الرسم مهما كانت البصمة */
    public static boolean force(Activity act) {
        try {
            Object chats = field(act, "chats");
            int rows = 0;
            if (chats instanceof LinkedHashMap) {
                synchronized (chats) {
                    rows = ((LinkedHashMap) chats).size();
                }
            }
            if (rows == 0) {
                return false;
            }
            Object list = field(act, "listChats");
            if (list instanceof LinearLayout) {
                return ((LinearLayout) list).getChildCount() == 0;
            }
        } catch (Throwable t) {
        }
        return false;
    }
}
