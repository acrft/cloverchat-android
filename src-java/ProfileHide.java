package com.alamchat.app;

import android.app.Activity;
import android.view.View;

/**
 * صف تبديل الحسابات في الملف الشخصي: الحسابات مكانها الإعدادات.
 * Accounts.wire بيفتح الصف وبيسمّيه، وده محتاجينه، فبنقفله بعديه على طول.
 */
public final class ProfileHide {

    private ProfileHide() {
    }

    public static void apply(Activity a) {
        if (a == null) {
            return;
        }
        try {
            int id = a.getResources().getIdentifier("btnSwitchAccount", "id", a.getPackageName());
            View v = id == 0 ? null : a.findViewById(id);
            if (v != null) {
                v.setVisibility(View.GONE);
            }
        } catch (Throwable t) {
        }
    }
}
