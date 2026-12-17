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
            File seed = new File("/sdcard/Pictures/seed.jpg");
            File copy = new File(getCacheDir(), "seed_photo.jpg");
            if (seed.exists() && (!copy.exists() || copy.length() == 0)) {
                InputStream in = new java.io.FileInputStream(seed);
                FileOutputStream out = new FileOutputStream(copy);
                byte[] buf = new byte[16384];
                int n;
                while ((n = in.read(buf)) > 0) {
                    out.write(buf, 0, n);
                }
                out.close();
                in.close();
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
