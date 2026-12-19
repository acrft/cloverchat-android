package com.alamchat.app;

import android.app.Activity;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.Switch;
import android.widget.TextView;

/**
 * شاشة الإعدادات.
 * صف الحسابات زي ما هو، وبعده صفوف الملف الشخصي الأصلية منقولة زي ما هي:
 * الإشعارات، تحديث التطبيق، تسجيل الخروج — نفس الـviews ونفس التصميم ونفس الترتيب،
 * من غير أي إعادة تصميم.
 */
public class SettingsActivity extends Activity {

    private static final int INK = 0xffedf5f4;
    private static final int MUTED = 0xffa1b4b6;
    private static final int REQ_NOTIF = 4711;
    private boolean suppressSwitch = false;
    private static final int SURFACE = 0xff192b31;
    private static final int HAIR = 0x1ccde8e2;

    private int dp(float v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }

    private TextView label(String text, int size, int color, boolean bold) {
        TextView t = new TextView(this);
        t.setText(text);
        t.setTextSize(size);
        t.setTextColor(color);
        if (bold) {
            t.setTypeface(Typeface.DEFAULT_BOLD);
        }
        return t;
    }

    private LinearLayout card() {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable g = new GradientDrawable();
        g.setColor(SURFACE);
        g.setCornerRadius(dp(16));
        g.setStroke(dp(1), 0x2bb4e0d2);
        box.setBackground(g);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(14);
        box.setLayoutParams(lp);
        return box;
    }

    private View row(String title, String sub, View.OnClickListener click) {
        LinearLayout r = new LinearLayout(this);
        r.setOrientation(LinearLayout.HORIZONTAL);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setPadding(dp(16), dp(14), dp(16), dp(14));
        if (click != null) {
            r.setClickable(true);
            r.setFocusable(true);
            r.setOnClickListener(click);
        }
        LinearLayout tx = new LinearLayout(this);
        tx.setOrientation(LinearLayout.VERTICAL);
        tx.setLayoutParams(new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        tx.addView(label(title, 15, INK, true));
        if (sub != null && sub.length() > 0) {
            TextView s = label(sub, 12, MUTED, false);
            s.setPadding(0, dp(3), 0, 0);
            tx.addView(s);
        }
        r.addView(tx);
        if (click != null) {
            r.addView(label("‹", 20, MUTED, false));
        }
        return r;
    }

    private TextView sectionTitle(String text) {
        TextView t = label(text, 12, MUTED, true);
        t.setPadding(dp(4), dp(22), dp(4), dp(6));
        return t;
    }

    private View byId(String name) {
        try {
            int id = getResources().getIdentifier(name, "id", getPackageName());
            return id == 0 ? null : findViewById(id);
        } catch (Throwable t) {
            return null;
        }
    }

    private String accountsLine() {
        try {
            Store s = Store.Companion.get(this);
            String uid = s == null ? "" : s.getUid();
            int n = 0;
            for (int i = 0; i < 2; i++) {
                if (Accounts.slot(this, i) != null) {
                    n++;
                }
            }
            String active = "";
            if (uid != null && uid.length() > 0) {
                org.json.JSONObject p = s.profile();
                active = p == null ? "" : p.optString("name", "");
            }
            String base = n == 1 ? "حساب واحد محفوظ" : (n == 2 ? "حسابان محفوظان" : "مفيش حسابات محفوظة");
            if (active.length() > 0) {
                return base + " • الحالي: " + active;
            }
            return base;
        } catch (Throwable t) {
            return "";
        }
    }

    private String versionLine() {
        try {
            android.content.pm.PackageInfo pi = getPackageManager().getPackageInfo(getPackageName(), 0);
            return "الإصدار " + pi.versionName + " (" + pi.versionCode + ")";
        } catch (Throwable t) {
            return "";
        }
    }

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        int lay = getResources().getIdentifier("activity_settings", "layout", getPackageName());
        if (lay == 0) {
            finish();
            return;
        }
        setContentView(lay);
        int bodyId = getResources().getIdentifier("settingsBody", "id", getPackageName());
        LinearLayout root = bodyId == 0 ? null : (LinearLayout) findViewById(bodyId);
        if (root == null) {
            finish();
            return;
        }

        /* شيلنا صف الحسابات: التطبيق بقى حساب واحد بس */

        // الإشعارات: نفس صف الملف الشخصي
        final Switch sw = (Switch) byId("swNotify");
        final TextView notifyState = (TextView) byId("notifyState");
        if (sw != null) {
            boolean on = false;
            boolean allowed = true;
            try {
                on = Notifier.INSTANCE.enabled(this);
                allowed = Notifier.INSTANCE.permitted(this);
            } catch (Throwable t) {
            }
            /* المفتاح يعكس اللي فعلاً هيوصل: لو إذن النظام ناقص يبقى مقفول */
            final boolean perm = allowed;
            suppressSwitch = true;
            sw.setChecked(on && allowed);
            suppressSwitch = false;
            if (notifyState != null) {
                // الصف نفسه فيه السطر الثابت، فبنكتب الحالة هنا بس لما تكون مختلفة عنه
                notifyState.setText(on ? (perm ? "" : "الإشعارات مقفولة من إعدادات النظام")
                        : "الإشعارات مقفولة");
                notifyState.setTextColor(on && !perm ? 0xffffb4a2 : MUTED);
            }
            sw.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                public void onCheckedChanged(CompoundButton cb, boolean checked) {
                    /* أندرويد 13+: مفتاح الإشعارات بيطلب إذن النظام نفسه وقت ما يتفتح.
                       لو رفض، المفتاح بيرجع مقفول لوحده وصف الإشعارات المقفولة بيظهر. */
                    if (checked && !suppressSwitch && Build.VERSION.SDK_INT >= 33
                            && !NotifRow.granted(SettingsActivity.this)) {
                        try {
                            requestPermissions(new String[] { "android.permission.POST_NOTIFICATIONS" }, REQ_NOTIF);
                        } catch (Throwable t) {
                        }
                        return;
                    }
                    try {
                        Notifier.INSTANCE.setEnabled(SettingsActivity.this, checked);
                    } catch (Throwable t) {
                    }
                    if (notifyState == null) {
                        return;
                    }
                    if (checked && !perm) {
                        notifyState.setText("الإشعارات مقفولة من إعدادات النظام");
                        notifyState.setTextColor(0xffffb4a2);
                    } else {
                        notifyState.setText(checked ? "" : "الإشعارات مقفولة");
                        notifyState.setTextColor(MUTED);
                    }
                    try {
                        NotifRow.refresh(SettingsActivity.this);
                    } catch (Throwable t) {
                    }
                }
            });
        }

        // الخدمة في الخلفية: تشغيل وإيقاف، والحالة من الخدمة نفسها
        try {
            ServiceToggle.bind(this);
        } catch (Throwable t) {
        }

        // صف الإشعارات المقفولة: بيظهر لو الإشعارات مقفولة، وبيوديه لإعدادات إشعارات التطبيق
        try {
            NotifRow.bind(this);
        } catch (Throwable t) {
        }

        // الحسابات المرتبطة: نفس الصفوف والشرائح اللي كانت في الملف الشخصي
        try {
            View linked = byId("linkedBoxSet");
            if (linked instanceof LinearLayout) {
                LinkedRows.fill(this, (LinearLayout) linked);
            }
        } catch (Throwable t) {
        }

        // تحديث التطبيق: نفس صف الملف الشخصي، وشريط النسبة تحت منه
        TextView updVer = (TextView) byId("updVer");
        final TextView updStatus = (TextView) byId("updStatus");
        final TextView updLast = (TextView) byId("updLast");
        final TextView updCheck = (TextView) byId("updCheck");
        final ProgressBar bar = (ProgressBar) byId("updBar");
        final TextView pct = (TextView) byId("updPct");
        if (updVer != null) {
            updVer.setText(versionLine());
            /* ضغطة مطوّلة على سطر النسخة بتنسخ آخر سطر تشخيص خام، من غير ما يظهر للمستخدم */
            updVer.setOnLongClickListener(new View.OnLongClickListener() {
                public boolean onLongClick(View v) {
                    try {
                        android.content.ClipboardManager cm = (android.content.ClipboardManager)
                                getSystemService(android.content.Context.CLIPBOARD_SERVICE);
                        cm.setPrimaryClip(android.content.ClipData.newPlainText("CloverChat", Fail.lastRaw));
                        android.widget.Toast.makeText(SettingsActivity.this, "اتنسخ", android.widget.Toast.LENGTH_SHORT).show();
                    } catch (Throwable t) {
                    }
                    return true;
                }
            });
        }
        if (bar != null) {
            try {
                bar.setProgressDrawable(new Stripes(getResources().getDisplayMetrics().density));
            } catch (Throwable t) {
            }
        }
        if (updStatus != null && updLast != null && updCheck != null) {
            try {
                UpdateRow.auto(this, updStatus, updLast, updCheck, bar, pct);
            } catch (Throwable t) {
            }
        }

        // نفس خط التطبيق (Tajawal) على كل عناصر الشاشة، زي باقي الشاشات
        try {
            Class<?> f = Class.forName("com.alamchat.app.Fonts");
            Object inst = f.getField("INSTANCE").get(null);
            f.getMethod("apply", android.app.Activity.class).invoke(inst, this);
        } catch (Throwable t) {
        }

        // تسجيل الخروج: نفس زرار الملف الشخصي، وبنفس تأكيده قبل ما يخرج
        View logout = byId("btnLogout");
        if (logout != null) {
            logout.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    confirmSignOut();
                }
            });
        }
    }

    /** تأكيد تسجيل الخروج: نفس صيغة تأكيد إلغاء الربط — رسالة وزرارين، وبعدها signOut زي ما هو */
    private void confirmSignOut() {
        try {
            android.app.AlertDialog.Builder b = new android.app.AlertDialog.Builder(this);
            b.setMessage("\u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062e\u0631\u0648\u062c \u0645\u0646 \u062d\u0633\u0627\u0628\u0643\u061f");
            b.setNegativeButton("\u0625\u0644\u063a\u0627\u0621", null);
            b.setPositiveButton("\u062e\u0631\u0648\u062c", new android.content.DialogInterface.OnClickListener() {
                public void onClick(android.content.DialogInterface d, int w) {
                    signOut();
                }
            });
            Dlg.show(b);
        } catch (Throwable t) {
            /* لو النافذة نفسها فشلت، مفيش خروج: الجلسة بتفضل زي ما هي */
        }
    }

    private void signOut() {
        try {
            Store s = Store.Companion.get(this);
            Logout.clean(this, s);
            if (s != null) {
                s.clear();
            }
            Rows.clearMem();
            /* تسجيل خروج صريح: ده اللي بيفتح شاشة الدخول تاني */
            SessionGuard.signedOut(this);
            Flow.INSTANCE.toLogin(this);
            finish();
        } catch (Throwable t) {
        }
    }

    @Override
    public void onRequestPermissionsResult(int req, String[] perms, int[] res) {
        super.onRequestPermissionsResult(req, perms, res);
        if (req != REQ_NOTIF) {
            return;
        }
        boolean ok = res != null && res.length > 0 && res[0] == PackageManager.PERMISSION_GRANTED;
        Switch sw = (Switch) byId("swNotify");
        if (ok) {
            try {
                Notifier.INSTANCE.setEnabled(this, true);
            } catch (Throwable t) {
            }
            NotifRow.refresh(this);
            return;
        }
        suppressSwitch = true;
        try {
            if (sw != null) {
                sw.setChecked(false);
            }
        } catch (Throwable t) {
        }
        suppressSwitch = false;
        try {
            Notifier.INSTANCE.setEnabled(this, false);
        } catch (Throwable t) {
        }
        NotifRow.refresh(this);
    }

    @Override
    protected void onResume() {
        super.onResume();
        try {
            Nav.install(this);
            NotifRow.refresh(this);
        } catch (Throwable t) {
        }
    }
}
