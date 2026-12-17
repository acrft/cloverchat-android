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
            /* صورة حقيقية مش مربعة، بتيجي في كاش التطبيق من الـCI */
            try {
                java.io.File copy = new java.io.File(getCacheDir(), "harness_avatar.png");
                int idAv = getResources().getIdentifier("pAv", "id", getPackageName());
                android.view.View av = idAv == 0 ? null : findViewById(idAv);
                if (av instanceof android.widget.ImageView && copy.exists() && copy.length() > 0) {
                    FullPhoto.load((android.widget.ImageView) av, copy.getAbsolutePath());
                }
            } catch (Throwable t) {
            }
            try {
                java.io.File copy = new java.io.File(getCacheDir(), "harness_avatar.png");
                android.widget.TextView dbg = new android.widget.TextView(this);
                dbg.setText("HARNESS avatar=" + (copy.exists() ? copy.length() + "B" : "missing"));
                dbg.setTextColor(0xFFFFCC00);
                dbg.setTextSize(11f);
                android.view.ViewGroup root = (android.view.ViewGroup) findViewById(android.R.id.content);
                if (root != null) {
                    root.addView(dbg, new android.view.ViewGroup.LayoutParams(
                            android.view.ViewGroup.LayoutParams.WRAP_CONTENT,
                            android.view.ViewGroup.LayoutParams.WRAP_CONTENT));
                }
            } catch (Throwable t) {
            }
            BadgeMenu.controls(this);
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
