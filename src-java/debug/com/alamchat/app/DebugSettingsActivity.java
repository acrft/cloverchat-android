package com.alamchat.app;

import android.app.Activity;
import android.os.Bundle;
import android.widget.ProgressBar;
import android.widget.TextView;

/** نسخة التطوير بس: بتعرض سطور شاشة الإعدادات زي ما التطبيق بيكتبها بالظبط. */
public class DebugSettingsActivity extends Activity {

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        try {
            int layout = getResources().getIdentifier("activity_settings", "layout", getPackageName());
            setContentView(layout);
        } catch (Throwable t) {
            return;
        }
        try {
            /* حالة مستقرة: مفيش تنزيل شغال. السطور دي هي نفس اللي UpdateRow بيكتبها
               لما الفحص يخلص ويبقى مفيش نسخة أحدث. */
            String ver = "";
            try {
                ver = getPackageManager().getPackageInfo(getPackageName(), 0).versionName;
            } catch (Throwable t) {
            }
            ProgressBar bar = (ProgressBar) byId("updBar");
            if (bar != null) {
                bar.setVisibility(android.view.View.GONE);
            }
            TextView status = (TextView) byId("updStatus");
            if (status != null) {
                status.setText("أنت على أحدث إصدار (" + ver + ")");
            }
            TextView last = (TextView) byId("updLast");
            if (last != null) {
                last.setText("آخر تحقق ناجح: 10:42 م");
            }
            TextView pct = (TextView) byId("updPct");
            if (pct != null) {
                pct.setVisibility(android.view.View.GONE);
            }
            TextView check = (TextView) byId("updCheck");
            if (check != null) {
                check.setText("تحقق");
            }
            TextView svc = (TextView) byId("svcState");
            if (svc != null) {
                svc.setText("شغالة – بتستقبل الرسائل وهي مقفولة");
            }
            /* المفتاحين مفتوحين: ده اللي التطبيق بيبقى عليه بعد ما المستخدم يشغّلهم */
            try {
                android.widget.Switch n = (android.widget.Switch) byId("swNotify");
                if (n != null) {
                    n.setChecked(true);
                }
            } catch (Throwable t) {
            }
            try {
                android.widget.Switch bg = (android.widget.Switch) byId("swBackground");
                if (bg != null) {
                    bg.setChecked(true);
                }
            } catch (Throwable t) {
            }
        } catch (Throwable t) {
        }
        try {
            Nav.install(this);
        } catch (Throwable t) {
        }
        /* التطبيق بيعمل كده في SettingsActivity نفسها: تاب الإعدادات هو النشط */
        try {
            java.lang.reflect.Method m = Nav.class.getDeclaredMethod("style", Activity.class,
                    boolean.class, boolean.class, boolean.class, boolean.class);
            m.setAccessible(true);
            m.invoke(null, this, false, false, true, false);
        } catch (Throwable t) {
        }
    }

    private android.view.View byId(String id) {
        try {
            int i = getResources().getIdentifier(id, "id", getPackageName());
            return i == 0 ? null : findViewById(i);
        } catch (Throwable t) {
            return null;
        }
    }
}
