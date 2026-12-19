package com.alamchat.app;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;

/**
 * اللي بيتفتح لما يدوس على إشعار التحديث. مش بيعرض شاشة: بيكمّل التثبيت على طول.
 *
 * لو الملف اتحمّل واتأكد قبل كده، بيدخل على المثبّت بالملف اللي موجود (نفس مسار
 * Install اللي الشاشة بتستخدمه). ولو لسه، بيبدأ نفس التحميل اللي زر التثبيت بيبدأه
 * (Updater.install) وبعدها المثبّت. مفيش أي خطوة زيادة على المستخدم.
 */
public final class UpdateTapActivity extends Activity {

    private boolean downloading;

    protected void onCreate(Bundle b) {
        super.onCreate(b);
        try {
            String tag = getIntent() == null ? null : getIntent().getStringExtra("tag");
            if (tag == null || tag.length() == 0) {
                tag = getSharedPreferences("cloverchat_ui", 0).getString("upd_tag", "");
            }
            if (Install.hasFile(this)) {
                /* الملف جاهز ومتأكد منه: على المثبّت مباشرة */
                Install.installNow(this);
                return;
            }
            if (tag != null && tag.length() > 0) {
                downloading = true;
                Updater.install(this, tag);
                return;
            }
            /* مفيش معلومة تحديث محفوظة: بنرجع لشاشة التطبيق زي الأول */
            startActivity(new Intent(this, SettingsActivity.class));
            finish();
        } catch (Throwable t) {
            finish();
        }
    }

    protected void onPause() {
        super.onPause();
        /* التثبيت المباشر خلص أو المثبّت بقى قدام: الشاشة الشفافة مالهاش لازمة.
           في حالة التحميل بنسيبها عشان الثريد يفضل شغال. */
        if (!downloading) {
            finish();
        }
    }
}
