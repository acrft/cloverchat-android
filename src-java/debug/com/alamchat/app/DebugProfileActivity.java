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
            /* صورة حقيقية مش مربعة: الهارنس بيرسمها بنفسه في الكاش، مفيش خطوة من الـCI */
            try {
                java.io.File copy = new java.io.File(getCacheDir(), "harness_avatar.jpg");
                if (!copy.exists() || copy.length() == 0) {
                    android.graphics.Bitmap bmp = android.graphics.Bitmap.createBitmap(
                            900, 600, android.graphics.Bitmap.Config.ARGB_8888);
                    android.graphics.Canvas cv = new android.graphics.Canvas(bmp);
                    cv.drawColor(0xFF6B4A2F);
                    android.graphics.Paint pt = new android.graphics.Paint();
                    pt.setColor(0xFFFFD9A0);
                    cv.drawRect(120, 180, 780, 560, pt);
                    pt.setColor(0xFF2ECC71);
                    cv.drawRect(200, 240, 330, 420, pt);
                    pt.setColor(0xFFFFE066);
                    cv.drawRect(560, 240, 690, 420, pt);
                    java.io.FileOutputStream out = new java.io.FileOutputStream(copy);
                    bmp.compress(android.graphics.Bitmap.CompressFormat.JPEG, 92, out);
                    out.close();
                }
                int idAv = getResources().getIdentifier("pAv", "id", getPackageName());
                android.view.View av = idAv == 0 ? null : findViewById(idAv);
                if (av instanceof android.widget.ImageView) {
                    /* زي التطبيق: الصورة بتتقص دايرة جوه الحلقة */
                    android.widget.ImageView iv = (android.widget.ImageView) av;
                    iv.setScaleType(android.widget.ImageView.ScaleType.CENTER_CROP);
                    iv.setClipToOutline(true);
                    iv.setOutlineProvider(new android.view.ViewOutlineProvider() {
                        public void getOutline(android.view.View v, android.graphics.Outline o) {
                            o.setOval(0, 0, v.getWidth(), v.getHeight());
                        }
                    });
                    FullPhoto.load(iv, copy.getAbsolutePath());
                }
            } catch (Throwable t) {
            }
            /* نفس الصورة للتاب: نخليها باسم بيبدأ بـavatar_ عشان شريط التنقل يقراها،
               وبعدين نحدّث الشريط زي ما التطبيق بيعمل بعد تغيير الصورة */
            try {
                java.io.File big = new java.io.File(getCacheDir(), "harness_avatar.jpg");
                java.io.File tab = new java.io.File(getCacheDir(), "avatar_harness.jpg");
                if (big.exists() && (!tab.exists() || tab.length() == 0L)) {
                    java.io.FileInputStream in = new java.io.FileInputStream(big);
                    java.io.FileOutputStream out = new java.io.FileOutputStream(tab);
                    byte[] buf = new byte[8192];
                    int n;
                    while ((n = in.read(buf)) > 0) {
                        out.write(buf, 0, n);
                    }
                    out.close();
                    in.close();
                }
            } catch (Throwable t) {
            }
            BadgeMenu.controls(this);
            try {
                Nav.refresh(this);
            } catch (Throwable t) {
            }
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
