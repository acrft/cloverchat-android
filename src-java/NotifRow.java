package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;
import android.view.Gravity;
import android.view.View;
import android.widget.TextView;

/**
 * صف الإشعارات المقفولة: بيظهر بس لما الإشعارات تكون مقفولة (سواء إذن النظام على أندرويد 13+
 * أو مفتاح التطبيق نفسه)، وبيفتح إعدادات إشعارات التطبيق على النظام مباشرة. مفيش نافذة ومفيش
 * طلب إذن من هنا: بياخده عند المكان اللي بيفتحها بنفسه. لما الإشعارات تكون شغالة الصف مش موجود.
 */
public final class NotifRow {

    private static final String TEXT = "الإشعارات مقفولة — اضغط لفتح إعدادات الإشعارات";

    private NotifRow() {
    }

    public static void bind(final Activity a) {
        try {
            TextView t = row(a);
            if (t == null) {
                return;
            }
            t.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    open(a);
                }
            });
            refresh(a);
        } catch (Throwable t) {
        }
    }

    private static TextView row(Activity a) {
        try {
            int id = a.getResources().getIdentifier("notifyState", "id", a.getPackageName());
            View v = id == 0 ? null : a.findViewById(id);
            return v instanceof TextView ? (TextView) v : null;
        } catch (Throwable t) {
            return null;
        }
    }

    /** إذن النظام للإشعارات بس (أندرويد 13+)، والباقي بيبقى true على النسخ الأقدم */
    public static boolean granted(Context c) {
        if (Build.VERSION.SDK_INT < 33) {
            return true;
        }
        try {
            return c.checkSelfPermission("android.permission.POST_NOTIFICATIONS")
                    == PackageManager.PERMISSION_GRANTED;
        } catch (Throwable t) {
            return false;
        }
    }

    /** الإشعارات شغالة؟ لازم الاتنين: إذن النظام على 13+، ومفتاح الإشعارات في النظام للتطبيق */
    static boolean on(Context c) {
        boolean enabled = false;
        boolean permitted = false;
        try {
            enabled = Notifier.INSTANCE.enabled(c);
        } catch (Throwable t) {
        }
        try {
            permitted = Notifier.INSTANCE.permitted(c);
        } catch (Throwable t) {
        }
        return enabled && permitted && granted(c);
    }

    /** بيتنادى في onResume عشان الصف يختفي أول ما يرجع والإشعارات مفتوحة */
    public static void refresh(Activity a) {
        try {
            TextView t = row(a);
            if (t == null) {
                return;
            }
            if (on(a)) {
                t.setVisibility(View.GONE);
                return;
            }
            float d = a.getResources().getDisplayMetrics().density;
            int padV = Math.round(12 * d);
            int padH = Math.round(14 * d);
            t.setText(TEXT);
            t.setTextSize(13f);
            t.setTextColor(0xff55e99d);
            t.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
            t.setPadding(padH, padV, padH, padV);
            try {
                int bg = a.getResources().getIdentifier("btn_soft_green", "drawable", a.getPackageName());
                if (bg != 0) {
                    t.setBackgroundResource(bg);
                }
            } catch (Throwable x) {
            }
            t.setClickable(true);
            t.setFocusable(true);
            t.setVisibility(View.VISIBLE);
        } catch (Throwable t) {
        }
    }

    /** إعدادات إشعارات التطبيق نفسها، ومعاها بديل لو الجهاز مش عارفها */
    static void open(Activity a) {
        try {
            Intent i = new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS);
            i.putExtra("android.provider.extra.APP_PACKAGE", a.getPackageName());
            i.putExtra("app_package", a.getPackageName());
            try {
                i.putExtra("app_uid", a.getApplicationInfo().uid);
            } catch (Throwable t) {
            }
            if (i.resolveActivity(a.getPackageManager()) == null) {
                i = new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS);
                i.setData(Uri.parse("package:" + a.getPackageName()));
            }
            if (i.resolveActivity(a.getPackageManager()) == null) {
                return;
            }
            a.startActivity(i);
        } catch (Throwable t) {
        }
    }
}
