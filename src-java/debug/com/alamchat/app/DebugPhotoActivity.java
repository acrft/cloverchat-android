package com.alamchat.app;

import android.app.Activity;
import android.os.Bundle;

import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;

/** نسخة التطوير بس: بتفتح شاشة صورة الملف الشخصي بصورة حقيقية عشان تتشوف وتتصوّر. */
public class DebugPhotoActivity extends Activity {

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        try {
            File copy = new File(getCacheDir(), "viewer_photo.jpg");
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
            JSONObject prof = new JSONObject();
            prof.put("photo", copy.getAbsolutePath());
            prof.put("name", "أحمد");
            prof.put("username", "ahmed");
            Store.Companion.get(this).saveProfile(prof);
        } catch (Throwable t) {
        }
        try {
            ProfilePhoto.open(this);
        } catch (Throwable t) {
        }
    }
}
