package com.alamchat.app;

import android.accounts.Account;
import android.accounts.AccountManager;
import android.content.Context;
import android.util.Log;

/**
 * حساب CloverChat في قائمة حسابات الموبايل: بيتضاف لما يسجّل الدخول، وبيتشال لما يخرج.
 * مفيش باسورد هنا: الجلسة بتفضل في التطبيق زي ما هي، والحساب مجرد اسم وهوية.
 */
public final class CloverAccount {
    public static final String TYPE = "com.alamchat.app";
    private static final String TAG = "CloverAccount";

    private CloverAccount() {
    }

    /** بيتنادى في كل فتحة للتطبيق: بيوفّق الحساب مع حالة الدخول. */
    public static void sync(Context c) {
        if (c == null) {
            return;
        }
        try {
            AccountManager am = AccountManager.get(c.getApplicationContext());
            if (am == null) {
                return;
            }
            boolean signed = false;
            String label = "";
            try {
                Store st = Store.Companion.get(c);
                signed = st != null && st.signedIn();
                if (st != null) {
                    org.json.JSONObject p = st.profile();
                    if (p != null) {
                        String user = p.optString("username", "");
                        String name = p.optString("name", "");
                        label = user.length() > 0 ? user : name;
                    }
                    if (label.length() == 0) {
                        label = st.getUid();
                    }
                }
            } catch (Throwable t) {
            }
            Account[] mine = am.getAccountsByType(TYPE);
            if (!signed) {
                for (int i = 0; i < mine.length; i++) {
                    try {
                        am.removeAccount(mine[i], null, null);
                    } catch (Throwable t) {
                    }
                }
                return;
            }
            if (label == null || label.length() == 0) {
                label = "CloverChat";
            }
            for (int i = 0; i < mine.length; i++) {
                if (mine[i].name.equals(label)) {
                    return;
                }
            }
            /* مفيش حساب بالاسم ده: نضيفه، ونشيل أي اسم قديم عشان مايبقاش فيه اتنين */
            for (int i = 0; i < mine.length; i++) {
                try {
                    am.removeAccount(mine[i], null, null);
                } catch (Throwable t) {
                }
            }
            Account a = new Account(label, TYPE);
            boolean ok = am.addAccountExplicitly(a, null, null);
            Log.i(TAG, ok ? "added" : "exists");
        } catch (Throwable t) {
            Log.i(TAG, "skip");
        }
    }
}
