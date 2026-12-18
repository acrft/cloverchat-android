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

}
