package com.alamchat.app;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;

/** هارنس اختبار فقط: بيزرع الحالة ويفتح الملف الشخصي */
public class TestProfile extends Activity {
    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        TestSeed.seed(this);
        try {
            startActivity(new Intent(this, ProfileActivity.class));
        } catch (Throwable t) {
        }
        finish();
    }
}
