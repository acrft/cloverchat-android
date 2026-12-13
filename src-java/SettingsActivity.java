package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;

/**
 * شاشة الإعدادات: الحسابات والتبديل، الإشعارات، تحديث التطبيق، حول التطبيق، وتسجيل الخروج.
 * كل صف بيعمل حاجة موجودة في التطبيق أصلاً — مفيش حاجة جديدة مخترعة هنا.
 * الشاشة مبنية بالكود بنفس ألوان التطبيق، مش layout جديد.
 */
public class SettingsActivity extends Activity {

    private static final int INK = 0xffedf5f4;
    private static final int MUTED = 0xffa1b4b6;
    private static final int ACCENT = 0xff18cf79;
    private static final int ACCENT_SOFT = 0xff55e99d;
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

    private View hair() {
        View v = new View(this);
        v.setBackgroundColor(HAIR);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(1));
        lp.leftMargin = dp(16);
        lp.rightMargin = dp(16);
        v.setLayoutParams(lp);
        return v;
    }

    private TextView sectionTitle(String text) {
        TextView t = label(text, 12, MUTED, true);
        t.setPadding(dp(4), dp(22), dp(4), dp(6));
        return t;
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

        root.addView(label("الإعدادات", 22, INK, true));

        root.addView(sectionTitle("الحساب"));
        LinearLayout acc = card();
        acc.addView(row("الحسابات", accountsLine(), new View.OnClickListener() {
            public void onClick(View v) {
                try {
                    Accounts.choose(SettingsActivity.this);
                } catch (Throwable t) {
                }
            }
        }));
        acc.addView(hair());
        final TextView notifyState = label("", 12, MUTED, false);
        LinearLayout nrow = new LinearLayout(this);
        nrow.setOrientation(LinearLayout.HORIZONTAL);
        nrow.setGravity(Gravity.CENTER_VERTICAL);
        nrow.setPadding(dp(16), dp(14), dp(16), dp(14));
        LinearLayout ntx = new LinearLayout(this);
        ntx.setOrientation(LinearLayout.VERTICAL);
        ntx.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        ntx.addView(label("الإشعارات", 15, INK, true));
        ntx.addView(notifyState);
        nrow.addView(ntx);
        final Switch sw = new Switch(this);
        boolean on = false;
        boolean allowed = true;
        try {
            on = Notifier.INSTANCE.enabled(this);
            allowed = Notifier.INSTANCE.permitted(this);
        } catch (Throwable t) {
        }
        sw.setChecked(on);
        nrow.addView(sw);
        notifyState.setText(on ? (allowed ? "إشعار لكل رسالة جديدة" : "الإشعارات مقفولة من إعدادات النظام")
                : "الإشعارات مقفولة");
        notifyState.setTextColor(on && !allowed ? 0xffffb4a2 : MUTED);
        final boolean perm = allowed;
        sw.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            public void onCheckedChanged(CompoundButton cb, boolean checked) {
                try {
                    Notifier.INSTANCE.setEnabled(SettingsActivity.this, checked);
                } catch (Throwable t) {
                }
                if (checked && !perm) {
                    notifyState.setText("الإشعارات مقفولة من إعدادات النظام");
                    notifyState.setTextColor(0xffffb4a2);
                } else {
                    notifyState.setText(checked ? "إشعار لكل رسالة جديدة" : "الإشعارات مقفولة");
                    notifyState.setTextColor(MUTED);
                }
            }
        });
        acc.addView(hair());
        acc.addView(nrow);
        root.addView(acc);

        root.addView(sectionTitle("التطبيق"));
        LinearLayout app = card();
        final TextView updStatus = label("لسه ما اتحققناش من التحديث", 12, MUTED, false);
        updStatus.setPadding(0, dp(3), 0, 0);
        final TextView updLast = label("", 11, MUTED, false);
        updLast.setPadding(0, dp(2), 0, 0);
        LinearLayout urow = new LinearLayout(this);
        urow.setOrientation(LinearLayout.HORIZONTAL);
        urow.setGravity(Gravity.CENTER_VERTICAL);
        urow.setPadding(dp(16), dp(14), dp(16), dp(14));
        LinearLayout utx = new LinearLayout(this);
        utx.setOrientation(LinearLayout.VERTICAL);
        utx.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        utx.addView(label("تحديث التطبيق", 15, INK, true));
        utx.addView(updStatus);
        utx.addView(updLast);
        urow.addView(utx);
        final TextView updBtn = label("تحقق", 13, ACCENT_SOFT, true);
        updBtn.setPadding(dp(14), dp(8), dp(14), dp(8));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0x1f20d887);
        bg.setCornerRadius(dp(12));
        bg.setStroke(dp(1), 0x3320d887);
        updBtn.setBackground(bg);
        urow.addView(updBtn);
        app.addView(urow);
        app.addView(hair());
        app.addView(row("حول التطبيق", about(), null));
        root.addView(app);

        root.addView(sectionTitle(""));
        LinearLayout out = card();
        out.addView(row("تسجيل الخروج", "هيتشال جهازك من الإشعارات", new View.OnClickListener() {
            public void onClick(View v) {
                signOut();
            }
        }));
        root.addView(out);

        try {
            UpdateRow.start(this, updStatus, updLast, updBtn);
        } catch (Throwable t) {
        }
    }

    private String about() {
        try {
            android.content.pm.PackageInfo pi = getPackageManager().getPackageInfo(getPackageName(), 0);
            return "CloverChat " + pi.versionName + " (" + pi.versionCode + ") • دردشة عربية تجمعك بأصدقائك";
        } catch (Throwable t) {
            return "CloverChat";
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
            Flow.INSTANCE.toLogin(this);
            finish();
        } catch (Throwable t) {
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        try {
            Nav.install(this);
        } catch (Throwable t) {
        }
    }
}
