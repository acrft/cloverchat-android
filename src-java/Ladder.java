package com.alamchat.app;

import android.app.Activity;
import android.app.Dialog;
import android.content.ContentValues;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.provider.Settings;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.io.FileInputStream;
import java.io.OutputStream;
import java.util.List;

/**
 * سلم التثبيت: بنجهّز الملف في مكان النظام نفسه بيقدر يقراه (مجلد التنزيلات)،
 * وبنفتح المثبّت عليه. لو الإصدار ما اتغيرش بعد الرجوع، بنعرض شاشة واحدة فيها
 * ثلاث حلول وسطر تشخيص يتنسخ. ومهما فشل، الملف بيفضل في التنزيلات يتفتح من
 * تطبيق الملفات من غير أي حاجة من كودنا.
 */
public final class Ladder {

    private Ladder() { }

    static volatile Uri lastUri = null;
    static volatile String lastWhere = "none";
    static volatile int asked = 0;
    static volatile long askedAt = 0L;
    private static volatile boolean awaitingPermission = false;
    private static volatile boolean recoveryShown = false;
    private static volatile Dialog recovery = null;

    static int versionCodeOf(Activity a, File apk) {
        try {
            PackageInfo pi = a.getPackageManager().getPackageArchiveInfo(apk.getAbsolutePath(), 0);
            return pi == null ? 0 : pi.versionCode;
        } catch (Throwable t) {
            return 0;
        }
    }

    /** نسخة الملف في مجلد التنزيلات العام: المكان اللي تطبيق الملفات بيلاقيه فيه */
    static Uri publish(Activity a, File apk, String display) {
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                ContentValues v = new ContentValues();
                v.put(MediaStore.Downloads.DISPLAY_NAME, display);
                v.put(MediaStore.Downloads.MIME_TYPE, "application/vnd.android.package-archive");
                v.put(MediaStore.Downloads.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS);
                v.put(MediaStore.Downloads.IS_PENDING, 1);
                Uri uri = a.getContentResolver().insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, v);
                if (uri == null) {
                    return null;
                }
                OutputStream os = a.getContentResolver().openOutputStream(uri);
                if (os == null) {
                    return null;
                }
                FileInputStream in = new FileInputStream(apk);
                byte[] buf = new byte[65536];
                int n;
                while ((n = in.read(buf)) > 0) {
                    os.write(buf, 0, n);
                }
                os.flush();
                os.close();
                in.close();
                ContentValues done = new ContentValues();
                done.put(MediaStore.Downloads.IS_PENDING, 0);
                a.getContentResolver().update(uri, done, null, null);
                return uri;
            }
            File dir = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
            if (dir == null) {
                return null;
            }
            if (!dir.exists()) {
                dir.mkdirs();
            }
            File out = new File(dir, display);
            FileInputStream in = new FileInputStream(apk);
            java.io.FileOutputStream fos = new java.io.FileOutputStream(out);
            byte[] buf = new byte[65536];
            int n;
            while ((n = in.read(buf)) > 0) {
                fos.write(buf, 0, n);
            }
            fos.flush();
            fos.close();
            in.close();
            return Uri.fromFile(out);
        } catch (Throwable t) {
            return null;
        }
    }

    static void grant(Activity a, Uri uri) {
        String[] pk = new String[] {
                "com.android.packageinstaller",
                "com.google.android.packageinstaller",
                "com.samsung.android.packageinstaller"};
        for (int i = 0; i < pk.length; i++) {
            try {
                a.grantUriPermission(pk[i], uri, Intent.FLAG_GRANT_READ_URI_PERMISSION);
            } catch (Throwable t) {
            }
        }
    }

    static String installerPackage(Activity a) {
        try {
            Intent probe = new Intent(Intent.ACTION_VIEW);
            probe.setType("application/vnd.android.package-archive");
            ResolveInfo ri = a.getPackageManager().resolveActivity(probe, 0);
            if (ri != null && ri.activityInfo != null && ri.activityInfo.packageName != null) {
                return ri.activityInfo.packageName;
            }
        } catch (Throwable t) {
        }
        return "-";
    }

    static boolean hasAutoBlocker(Activity a) {
        try {
            a.getPackageManager().getPackageInfo("com.samsung.android.rajaampat", 0);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /** سطر واحد يتنسخ: كل اللي محتاجينه عشان نعرف وقف ليه */
    static String diag(Activity a) {
        try {
            return "INSTALL can=" + (Install.canInstall(a) ? 1 : 0)
                    + " pkg=" + installerPackage(a)
                    + " autoblock=" + (hasAutoBlocker(a) ? "yes" : "no")
                    + " asked=" + asked
                    + " now=" + UpdateRow.versionCode(a)
                    + " where=" + lastWhere;
        } catch (Throwable t) {
            return "INSTALL diag-failed";
        }
    }

    /** المحاولة: صلاحية، نسخة في التنزيلات، فتح المثبّت */
    static void run(Activity a) {
        try {
            recoveryShown = false;
            File out = Prefetch.ready(a);
            if (out == null || !out.exists() || out.length() == 0L) {
                UpdateRow.noteInstallFailed(a, "الملف مش موجود — نزّل تاني");
                return;
            }
            int mine = UpdateRow.versionCode(a);
            int theirs = versionCodeOf(a, out);
            if (theirs > 0 && theirs <= mine) {
                UpdateRow.noteInstallFailed(a, "الملف اللي نزل نسخته " + theirs + " واللي عندك " + mine + " — مش هيتثبّت");
                return;
            }
            if (!Install.canInstall(a)) {
                awaitingPermission = true;
                UpdateRow.noteInstallFailed(a, "الجهاز مش سامح للتطبيق يثبّت — بنفتحلك شاشة السماح");
                Install.openInstallSettings(a);
                return;
            }
            awaitingPermission = false;
            String name = "CloverChat-" + theirs + ".apk";
            Uri uri = publish(a, out, name);
            lastWhere = uri == null ? "copy-failed" : (Build.VERSION.SDK_INT >= 29 ? "downloads" : "downloads-legacy");
            if (uri == null) {
                try {
                    uri = androidx.core.content.FileProvider.getUriForFile(a, "com.alamchat.app.fileprovider", out);
                    lastWhere = "cache";
                } catch (Throwable t) {
                    uri = null;
                }
            }
            if (uri == null) {
                UpdateRow.noteInstallFailed(a, "مش قادر أجهّز الملف للتثبيت");
                showRecovery(a);
                return;
            }
            lastUri = uri;
            Intent i = new Intent(Intent.ACTION_VIEW);
            i.setDataAndType(uri, "application/vnd.android.package-archive");
            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            try {
                i.setClipData(android.content.ClipData.newRawUri("apk", uri));
            } catch (Throwable t) {
            }
            grant(a, uri);
            asked = theirs;
            askedAt = System.currentTimeMillis();
            a.startActivity(i);
            UpdateRow.noteInstallLaunched(a, theirs);
        } catch (Throwable t) {
            UpdateRow.noteInstallFailed(a, "مش قادر أفتح المثبّت");
            showRecovery(a);
        }
    }

    /** بعد ما يرجع من شاشة السماح: نكمل لوحده من غير ما يدوس تاني */
    static void afterPermission(Activity a) {
        if (!awaitingPermission) {
            return;
        }
        if (Install.canInstall(a)) {
            awaitingPermission = false;
            run(a);
        }
    }

    static void openFromFiles(Activity a) {
        try {
            Uri uri = lastUri;
            if (uri != null) {
                Intent i = new Intent(Intent.ACTION_VIEW);
                i.setDataAndType(uri, "application/vnd.android.package-archive");
                i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                if (a.getPackageManager().resolveActivity(i, 0) != null) {
                    a.startActivity(i);
                    return;
                }
            }
            Intent d = new Intent(android.app.DownloadManager.ACTION_VIEW_DOWNLOADS);
            d.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            if (a.getPackageManager().resolveActivity(d, 0) != null) {
                a.startActivity(d);
                return;
            }
            a.startActivity(new Intent(Settings.ACTION_SETTINGS));
        } catch (Throwable t) {
        }
    }

    static Intent autoBlockerIntent(Activity a) {
        try {
            Intent i = new Intent();
            i.setComponent(new android.content.ComponentName("com.samsung.android.rajaampat",
                    "com.samsung.android.rajaampat.ui.MainActivity"));
            if (a.getPackageManager().resolveActivity(i, 0) != null) {
                return i;
            }
        } catch (Throwable t) {
        }
        try {
            Intent i = new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                    Uri.parse("package:com.samsung.android.rajaampat"));
            if (a.getPackageManager().resolveActivity(i, 0) != null) {
                return i;
            }
        } catch (Throwable t) {
        }
        return new Intent(Settings.ACTION_SECURITY_SETTINGS);
    }

    /** شاشة واحدة: سبب، سطر تشخيص يتنسخ، وتلات حلول */
    static void showRecovery(final Activity a) {
        if (a == null || a.isFinishing() || recoveryShown) {
            return;
        }
        recoveryShown = true;
        try {
            final Dialog d = new Dialog(a);
            recovery = d;
            LinearLayout box = new LinearLayout(a);
            box.setOrientation(LinearLayout.VERTICAL);
            int pad = (int) (18 * a.getResources().getDisplayMetrics().density);
            box.setPadding(pad, pad, pad, pad);
            TextView title = new TextView(a);
            title.setText("التثبيت ما تمّ");
            title.setTextSize(16);
            title.setGravity(Gravity.START);
            box.addView(title);
            TextView line = new TextView(a);
            line.setText(diag(a));
            line.setTextSize(11);
            line.setTextIsSelectable(true);
            line.setPadding(0, pad / 2, 0, pad / 2);
            box.addView(line);
            box.addView(btn(a, "السماح بالتثبيت للتطبيق", new View.OnClickListener() {
                public void onClick(View v) {
                    Install.openInstallSettings(a);
                    d.dismiss();
                }
            }));
            box.addView(btn(a, "إيقاف حماية التثبيت (Auto Blocker)", new View.OnClickListener() {
                public void onClick(View v) {
                    try {
                        a.startActivity(autoBlockerIntent(a));
                    } catch (Throwable t) {
                    }
                    d.dismiss();
                }
            }));
            box.addView(btn(a, "افتح الملف من تطبيق الملفات", new View.OnClickListener() {
                public void onClick(View v) {
                    openFromFiles(a);
                    d.dismiss();
                }
            }));
            box.addView(btn(a, "نسخ سطر التشخيص", new View.OnClickListener() {
                public void onClick(View v) {
                    try {
                        android.content.ClipboardManager cm = (android.content.ClipboardManager)
                                a.getSystemService(Activity.CLIPBOARD_SERVICE);
                        cm.setPrimaryClip(android.content.ClipData.newPlainText("cloverchat", diag(a)));
                        Toast.makeText(a, "اتنسخ", Toast.LENGTH_SHORT).show();
                    } catch (Throwable t) {
                    }
                }
            }));
            d.setContentView(box, new ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            d.show();
            Dlg.fix(d);
        } catch (Throwable t) {
        }
    }

    private static TextView btn(Activity a, String text, View.OnClickListener l) {
        TextView t = new TextView(a);
        t.setText(text);
        t.setTextSize(14);
        t.setGravity(Gravity.CENTER);
        int pad = (int) (12 * a.getResources().getDisplayMetrics().density);
        t.setPadding(pad, pad, pad, pad);
        t.setOnClickListener(l);
        return t;
    }
}
