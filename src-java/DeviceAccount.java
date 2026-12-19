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
                /* ممنوع الـuid يبقى اسم الحساب: ده اللي عمل صف اسمه py8zTWvR... في إدارة الحسابات */
                String phone = s.cachedPhone();
                if (phone != null && phone.trim().length() > 0) {
                    return phone.trim();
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
        repair(c);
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
                    syncable(before[i]);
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
            if (after.length > 0) {
                syncable(after[after.length - 1]);
            }
            return ok || after.length > 0;
        } catch (Throwable t) {
            Log.e(TAG, "ensure failed " + t.getClass().getName() + ": " + t.getMessage(), t);
            return false;
        }
    }

    /**
     * مزامنة جهات الاتصال تحت الحساب: بنفعّلها مرة واحدة بس لما أندرويد لسه مش عارف
     * حالتها، عشان بعد كده مفتاح جهات الاتصال في إعدادات أندرويد هو اللي يحكم،
     * وما نرجعش نفتحه غصب عن المستخدم كل مرة.
     */
    private static void syncable(Account a) {
        try {
            if (android.content.ContentResolver.getIsSyncable(a, ContactSync.AUTHORITY) < 0) {
                android.content.ContentResolver.setIsSyncable(a, ContactSync.AUTHORITY, 1);
                android.content.ContentResolver.setSyncAutomatically(a, ContactSync.AUTHORITY, true);
                Log.i(TAG, "contacts sync enabled for " + a.name);
            }
        } catch (Throwable t) {
            Log.e(TAG, "syncable failed " + t.getClass().getName() + ": " + t.getMessage(), t);
        }
    }

    /** اسم الحساب في النظام لو لسه الـuid أو اسم قديم: بيتظبط لاسم البروفايل/اليوزر */
    public static void repair(Context c) {
        try {
            AccountManager am = AccountManager.get(c);
            Account[] all = am.getAccountsByType(TYPE);
            if (all == null || all.length == 0) {
                return;
            }
            Store s = Store.Companion.get(c);
            String meUid = s == null ? "" : s.getUid();
            String meName = nameOf(c);
            for (int i = 0; i < all.length; i++) {
                Account a = all[i];
                String target = "";
                if (a.name.equals(meUid) && meName.length() > 0) {
                    target = meName;
                } else if (looksLikeUid(a.name)) {
                    target = nameFromSlot(c, a.name);
                }
                if (target.length() == 0 || target.equals(a.name)) {
                    continue;
                }
                boolean taken = false;
                for (int j = 0; j < all.length; j++) {
                    if (j != i && target.equals(all[j].name)) {
                        taken = true;
                    }
                }
                if (taken) {
                    continue;
                }
                try {
                    am.renameAccount(a, target, null, null);
                    Log.i(TAG, "renamed " + a.name + " -> " + target);
                } catch (Throwable t) {
                    Log.e(TAG, "renameAccount failed " + t.getClass().getName() + ": " + t.getMessage(), t);
                }
            }
        } catch (Throwable t) {
            Log.e(TAG, "repair failed " + t.getClass().getName() + ": " + t.getMessage(), t);
        }
    }

    /** uid فايربيز: حروف وأرقام بس، من غير مسافات ولا @ */
    private static boolean looksLikeUid(String n) {
        try {
            return n != null && n.matches("[A-Za-z0-9]{18,}");
        } catch (Throwable t) {
            return false;
        }
    }

    /** اسم الحساب المحفوظ في سلوت التبديل، لو الاسم اللي في النظام طلع uid */
    private static String nameFromSlot(Context c, String uid) {
        try {
            for (int i = 0; i < 2; i++) {
                org.json.JSONObject o = Accounts.slot(c, i);
                if (o == null || uid == null || !uid.equals(o.optString("uid", ""))) {
                    continue;
                }
                org.json.JSONObject p = o.optJSONObject("profile");
                if (p == null) {
                    return "";
                }
                String n = p.optString("name", "").trim();
                if (n.length() == 0) {
                    n = p.optString("username", "").trim();
                }
                return n;
            }
        } catch (Throwable t) {
        }
        return "";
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
