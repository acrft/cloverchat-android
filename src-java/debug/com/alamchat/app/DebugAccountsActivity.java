package com.alamchat.app;

import android.app.Activity;
import android.os.Bundle;
import android.util.Log;

/** نسخة التطوير بس: تسجّل حساب الجهاز وتفتح شاشة حسابات النظام عشان تتصوّر. */
public class DebugAccountsActivity extends Activity {

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        try {
            boolean ok = DeviceAccount.ensure(this, "+201217767147");
            Log.i("AcctRow", "harness ensure -> " + ok);
        } catch (Throwable t) {
            Log.e("AcctRow", "harness ensure failed", t);
        }
        try {
            DeviceAccount.openSystemAccounts(this);
        } catch (Throwable t) {
        }
    }
}
