package com.alamchat.app;

import android.content.Context;

/**
 * الضغط على إشعار: لو الإشعار جاي من حساب مش هو اللي داخل بيه دلوقتي،
 * ما ينفعش يفتح شات الحساب التاني — الشات ده مش بتاعه وهيفشل.
 */
public final class AccountTapGuard {

    public static boolean parked(Context c) {
        try {
            String acct = NotifyTags.currentAccount();
            if (acct == null || acct.length() == 0) {
                return false;
            }
            Store s = Store.Companion.get(c);
            String live = s == null ? "" : s.getUid();
            return live == null || live.length() == 0 || !acct.equals(live);
        } catch (Throwable t) {
            return false;
        }
    }
}
