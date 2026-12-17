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
            ProgressBar bar = (ProgressBar) byId("updBar");
            if (bar != null) {
                bar.setIndeterminate(false);
                bar.setProgress(42);
                bar.setVisibility(android.view.View.VISIBLE);
            }
            TextView status = (TextView) byId("updStatus");
            if (status != null) {
                status.setText("جارٍ تنزيل التحديث…");
            }
            TextView last = (TextView) byId("updLast");
            if (last != null) {
                last.setText("آخر تحقق ناجح: 10:42 م");
            }
            TextView pct = (TextView) byId("updPct");
            if (pct != null) {
                long read = 3565158L;
                long all = 10485760L;
                pct.setText(Install.iso("34%") + " · " + Install.bytesText(read)
                        + " من " + Install.bytesText(all));
                pct.setVisibility(android.view.View.VISIBLE);
            }
            TextView svc = (TextView) byId("svcState");
            if (svc != null) {
                svc.setText("شغالة – بتستقبل الرسائل وهي مقفولة");
            }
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
