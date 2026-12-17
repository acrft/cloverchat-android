package com.alamchat.app;

import android.accounts.Account;
import android.accounts.AccountManager;
import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;

/** نسخة التطوير بس: بتحط حساب CloverChat وتفتح قائمة حسابات الموبايل عشان تتشوف وتتصوّر. */
public class DebugAccountActivity extends Activity {

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        try {
            AccountManager am = AccountManager.get(this);
            Account a = new Account("ahmad", "com.alamchat.app");
            am.addAccountExplicitly(a, null, null);
        } catch (Throwable t) {
        }
        try {
            startActivity(new Intent("android.settings.SYNC_SETTINGS"));
        } catch (Throwable t) {
        }
    }
}
