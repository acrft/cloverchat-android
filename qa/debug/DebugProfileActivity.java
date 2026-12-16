package com.alamchat.app;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.widget.EditText;

/** نسخة التطوير بس: بتفتح شاشة الملف الشخصي ببيانات وهمية عشان تتشوف وتتصوّر. */
public class DebugProfileActivity extends Activity {

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        try {
            int layout = getResources().getIdentifier("activity_profile", "layout", getPackageName());
            setContentView(layout);
            fill("pName", "أحمد");
            fill("pBio", "بشتغل على تطبيقات الويب");
            fill("pUserIn", "ahmed");
            ProfileFace.apply(this);
        } catch (Throwable t) {
        }
    }

    private void fill(String id, String text) {
        try {
            int i = getResources().getIdentifier(id, "id", getPackageName());
            View v = i == 0 ? null : findViewById(i);
            if (v instanceof EditText) {
                ((EditText) v).setText(text);
            }
        } catch (Throwable t) {
        }
    }
}
