package com.alamchat.app;

import android.app.Activity;
import android.os.Bundle;

/**
 * نشاط المصادقة: النظام (وخصوصًا سامسونج) بيدوّر على نشاط بالفلتر ده
 * عشان يعرض نوع الحساب في إدارة الحسابات. بيسجّل الحساب لو مش موجود وبعدها يقفل.
 */
public class AuthActivity extends Activity {

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        try {
            DeviceAccount.ensure(this);
        } catch (Throwable t) {
        }
        finish();
    }
}
