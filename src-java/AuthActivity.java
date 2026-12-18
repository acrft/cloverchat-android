package com.alamchat.app;

import android.os.Bundle;

/**
 * نشاط المصادقة: النظام (وخصوصًا سامسونج) بيدوّر على نشاط بالفلتر ده
 * عشان يعرض نوع الحساب في إدارة الحسابات. بيسجّل الحساب لو مش موجود وبعدها يقفل.
 */
public class AuthActivity extends android.accounts.AccountAuthenticatorActivity {

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        String name = "";
        try {
            name = DeviceAccount.accountName(this);
            DeviceAccount.ensure(this, name);
        } catch (Throwable t) {
        }
        /* عقد AccountManager: من غير setAccountAuthenticatorResult الحساب مابيتسجلش في الإعدادات */
        try {
            android.os.Bundle out = new android.os.Bundle();
            out.putString(android.accounts.AccountManager.KEY_ACCOUNT_NAME, name);
            out.putString(android.accounts.AccountManager.KEY_ACCOUNT_TYPE, DeviceAccount.TYPE);
            setAccountAuthenticatorResult(out);
            android.content.Intent res = new android.content.Intent();
            res.putExtras(out);
            setResult(RESULT_OK, res);
        } catch (Throwable t) {
        }
        finish();
    }
}
