package com.alamchat.app;

import android.app.Activity;

import java.lang.reflect.Field;

/**
 * "لسه مفيش محادثات" تظهر بس لما تحميل القايمة يخلص فعلاً.
 * loadedOnce بيتحط في hydrate قبل ما أي بيانات توصل، فلو اعتمدنا عليه لوحده
 * النص بيظهر أثناء التحميل — وده اللي بيشوفه المستخدم بعد التبديل.
 */
public final class EmptyState {

    private EmptyState() {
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

    public static boolean done(Activity act) {
        try {
            Object loaded = field(act, "loadedOnce");
            if (!(loaded instanceof Boolean) || !((Boolean) loaded)) {
                return false;
            }
            return PollStat.INSTANCE.getListOkAt() > 0L;
        } catch (Throwable t) {
            return false;
        }
    }
}
