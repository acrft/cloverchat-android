package com.alamchat.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.SharedPreferences;

/**
 * "الجديد في هذا التحديث": بيظهر مرة واحدة لكل إصدار فعلي، وبالنص اللي اتكتب للإصدار
 * اللي اتنزّل (ملاحظة update.json اللي المحرّك خزّنها في upd_body)، مش نص ثابت في الشاشة.
 */
public final class WhatsNew {

    private WhatsNew() {
    }

    public static void show(final Activity a) {
        try {
            if (a == null || a.isFinishing()) {
                return;
            }
            int vc = 0;
            try {
                vc = a.getPackageManager().getPackageInfo(a.getPackageName(), 0).versionCode;
            } catch (Throwable t) {
            }
            if (vc <= 0) {
                return;
            }
            SharedPreferences p = a.getSharedPreferences("cloverchat_ui", 0);
            int seen = p.getInt("seen_ver", 0);
            if (seen >= vc) {
                return;
            }
            String note = "";
            try {
                note = p.getString("upd_body", "");
            } catch (Throwable t) {
            }
            if (note == null) {
                note = "";
            }
            note = note.trim();
            String body = note.length() > 0 ? note : "التحديث ده مفيهوش ملاحظات.";
            new AlertDialog.Builder(a)
                    .setTitle("الجديد في هذا التحديث")
                    .setMessage(body)
                    .setPositiveButton("تمام", null)
                    .show();
            p.edit().putInt("seen_ver", vc).apply();
        } catch (Throwable t) {
        }
    }
}
