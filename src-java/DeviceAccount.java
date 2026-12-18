package com.alamchat.app;

import android.app.Activity;
import android.accounts.Account;
import android.accounts.AccountManagerCallback;
import android.accounts.AccountManagerFuture;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.accounts.AccountManager;
import android.content.Context;
import android.content.Intent;
import android.provider.Settings;
import android.util.Log;

/**
 * تسجيل حساب CloverChat في قائمة حسابات الجهاز.
 * كل خطوة بتتسجل في اللوج، وأي استثناء بيظهر بدل ما يتبلع،
 * عشان لو الصف مش ظاهر نعرف السبب من logcat مش بالتخمين.
 */
public final class DeviceAccount {

    public static final String TYPE = "com.alamchat.app";
    private static final String TAG = "AcctRow";

    private DeviceAccount() {
    }

    /** الاسم اللي هنظهر بيه: من البروفايل، وإلا اسم المستخدم، وإلا الرقم */
    private static String nameOf(Context c) {
        try {
            Store s = Store.Companion.get(c);
            if (s != null) {
                org.json.JSONObject p = s.profile();
                if (p != null) {
                    String n = p.optString("name", "");
                    if (n == null || n.trim().length() == 0) {
                        n = p.optString("username", "");
                    }
                    if (n != null && n.trim().length() > 0) {
                        return n.trim();
                    }
                }
                String uid = s.getUid();
                if (uid != null && uid.trim().length() > 0) {
                    return uid.trim();
                }
            }
        } catch (Throwable t) {
            Log.e(TAG, "nameOf failed: " + t.getClass().getName() + ": " + t.getMessage(), t);
        }
        return "";
    }

    public static String accountName(Context c) {
        return nameOf(c);
    }

    public static boolean ensure(Context c) {
        return ensure(c, nameOf(c));
    }

    public static boolean ensure(Context c, String name) {
        if (c == null) {
            Log.w(TAG, "no context");
            return false;
        }
        String n = name == null ? "" : name.trim();
        if (n.length() == 0) {
            Log.w(TAG, "skip: no account name");
            return false;
        }
        try {
            AccountManager am = AccountManager.get(c);
            Account[] before = am.getAccountsByType(TYPE);
            Log.i(TAG, "before=" + before.length + " type=" + TYPE + " name=" + n);
            for (int i = 0; i < before.length; i++) {
                if (n.equals(before[i].name)) {
                    Log.i(TAG, "already present");
                    return true;
                }
            }
            boolean ok = false;
            try {
                ok = am.addAccountExplicitly(new Account(n, TYPE), null, null);
                Log.i(TAG, "addAccountExplicitly -> " + ok);
            } catch (Throwable t) {
                Log.e(TAG, "addAccountExplicitly threw " + t.getClass().getName() + ": " + t.getMessage(), t);
            }
            Account[] after = am.getAccountsByType(TYPE);
            Log.i(TAG, "after=" + after.length);
            return ok || after.length > 0;
        } catch (Throwable t) {
            Log.e(TAG, "ensure failed " + t.getClass().getName() + ": " + t.getMessage(), t);
            return false;
        }
    }

    /** شاشة حسابات النظام نفسها، مش شاشة التطبيق */
    public static void openSystemAccounts(Context c) {
        try {
            Intent i = new Intent(Settings.ACTION_SYNC_SETTINGS);
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(i);
        } catch (Throwable t) {
            Log.e(TAG, "cannot open the system accounts screen: " + t, t);
        }
    }

    /** تقرير مقروء على الشاشة: نفس اللي في اللوج، بس يتصوّر */
    public static String report(Context c) {
        StringBuilder b = new StringBuilder();
        b.append("type=").append(TYPE).append('\n');
        try {
            AccountManager am = AccountManager.get(c);
            int before = am.getAccountsByType(TYPE).length;
            boolean has = false;
            try {
                android.accounts.AuthenticatorDescription[] ts = am.getAuthenticatorTypes();
                for (int i = 0; i < ts.length; i++) {
                    if (TYPE.equals(ts[i].type)) {
                        has = true;
                        String label = "";
                        try {
                            label = c.getPackageManager().getResourcesForApplication(ts[i].packageName)
                                    .getString(ts[i].labelId);
                        } catch (Throwable t) {
                            label = "(unresolved)";
                        }
                        b.append("desc labelId=").append(ts[i].labelId)
                                .append(" label=").append(label)
                                .append(" pkg=").append(ts[i].packageName).append('\n');
                    }
                }
            } catch (Throwable t) {
                b.append("getAuthenticatorTypes threw ").append(t.getClass().getSimpleName()).append('\n');
            }
            b.append("authType=").append(has ? "yes" : "no").append('\n');
            b.append("before=").append(before).append('\n');
            String n = nameOf(c);
            b.append("name=").append(n.length() == 0 ? "(empty)" : n).append('\n');
            boolean ok = false;
            String err = "";
            try {
                ok = am.addAccountExplicitly(new Account(n, TYPE), null, null);
            } catch (Throwable t) {
                err = t.getClass().getName() + ": " + t.getMessage();
            }
            b.append("add=").append(ok).append('\n');
            if (err.length() > 0) {
                b.append("throw=").append(err).append('\n');
            }
            b.append("after=").append(am.getAccountsByType(TYPE).length);
        } catch (Throwable t) {
            b.append("report failed ").append(t.getClass().getName()).append(": ").append(t.getMessage());
        }
        return b.toString();
    }

    /** مسار الإضافة بتاع النظام نفسه: بيخلي نوع الحساب يتسجل صح عند الشركات */
    public static void addViaSystem(final Activity a) {
        try {
            AccountManager am = AccountManager.get(a);
            am.addAccount(TYPE, null, null, null, a, new AccountManagerCallback<Bundle>() {
                public void run(AccountManagerFuture<Bundle> f) {
                    try {
                        Bundle r = f.getResult();
                        Log.i(TAG, "system addAccount result=" + (r == null ? "null" : r.keySet().toString()));
                    } catch (Throwable t) {
                        Log.e(TAG, "system addAccount failed " + t.getClass().getName() + ": " + t.getMessage(), t);
                    }
                }
            }, null);
        } catch (Throwable t) {
            Log.e(TAG, "addAccount call failed " + t.getClass().getName() + ": " + t.getMessage(), t);
        }
    }

    /** لوحة على شاشة الإعدادات: النتيجة بالنص الكبير + زرار يفتح مسار النظام */
    public static void panel(final Activity a) {
        try {
            ViewGroup root = (ViewGroup) a.findViewById(android.R.id.content);
            if (root == null || a.findViewById(0x0f1d0001) != null) {
                return;
            }
            LinearLayout box = new LinearLayout(a);
            box.setOrientation(LinearLayout.VERTICAL);
            box.setId(0x0f1d0001);
            int pad = (int) (12 * a.getResources().getDisplayMetrics().density + 0.5f);
            box.setPadding(pad, pad, pad, pad);
            TextView t = new TextView(a);
            t.setText("حالة حساب الجهاز\n" + report(a));
            t.setTextSize(13f);
            t.setTextColor(0xFFD4E2E0);
            t.setTextIsSelectable(true);
            box.addView(t);
            TextView btn = new TextView(a);
            btn.setText("أضف الحساب من النظام");
            btn.setTextSize(15f);
            btn.setGravity(android.view.Gravity.CENTER);
            btn.setPadding(pad, pad, pad, pad);
            btn.setTextColor(0xFF0D1916);
            android.graphics.drawable.GradientDrawable bg = new android.graphics.drawable.GradientDrawable();
            bg.setColor(0xFF36E99E);
            bg.setCornerRadius(pad);
            btn.setBackground(bg);
            btn.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    addViaSystem(a);
                }
            });
            box.addView(btn);
            root.addView(box, new ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        } catch (Throwable t) {
        }
    }
}
