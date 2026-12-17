package com.alamchat.app;

import android.app.Activity;
import android.os.Bundle;

/** نسخة التطوير بس: بتفتح مثبّت الحزم على نفس الـapk عشان نتأكد إن مفيش شوّس. */
public class DebugInstallActivity extends Activity {

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        try {
            java.io.File out = new java.io.File(getCacheDir(), "update.apk");
            java.io.File src = new java.io.File(getPackageCodePath());
            java.io.InputStream in = new java.io.FileInputStream(src);
            java.io.FileOutputStream fos = new java.io.FileOutputStream(out);
            byte[] buf = new byte[65536];
            int n;
            while ((n = in.read(buf)) > 0) {
                fos.write(buf, 0, n);
            }
            fos.close();
            in.close();
        } catch (Throwable t) {
        }
        try {
            Install.installNow(this);
        } catch (Throwable t) {
        }
    }
}
