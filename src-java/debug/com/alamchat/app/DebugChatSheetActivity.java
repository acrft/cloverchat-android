package com.alamchat.app;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;

/**
 * نسخة التطوير بس: بتفتح شيت المرفقات من غير أي جلسة، عشان الشيت يتجرّب على المحاكي.
 * الكلاس ده مش بيدخل نسخة النشر خالص، والبناء بيفشل لو ظهر فيها.
 */
public class DebugChatSheetActivity extends Activity {

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        FrameLayout root = new FrameLayout(this);
        root.setBackgroundColor(0xFF0D1916);
        setContentView(root);
        root.post(new Runnable() {
            public void run() {
                AttachSheet.openChat(DebugChatSheetActivity.this);
            }
        });
    }
}
