package com.alamchat.app;

import android.app.Activity;
import android.view.View;

/**
 * لما حفظ البروفايل يفشل في الشبكة: بيوقف الشاشة على حالها، بيخفي مؤشر الانتظار،
 * بيرجّع زرار الحفظ، وبيقول للمستخدم بالعربي إن التغييرات ما اتحفظتش.
 * من غير ده كان الفشل بيعدي ويطلّع "تم الحفظ" وهو ما حفظش.
 */
public final class SaveFail {

    private SaveFail() {
    }

    public static void handle(final Activity a) {
        if (a == null) {
            return;
        }
        try {
            Fail.save();
        } catch (Throwable t) {
        }
        try {
            int id = a.getResources().getIdentifier("progress", "id", a.getPackageName());
            View p = id == 0 ? null : a.findViewById(id);
            if (p != null) {
                p.setVisibility(View.GONE);
            }
        } catch (Throwable t) {
        }
        try {
            int id = a.getResources().getIdentifier("btnSave", "id", a.getPackageName());
            View b = id == 0 ? null : a.findViewById(id);
            if (b != null) {
                b.setEnabled(true);
            }
        } catch (Throwable t) {
        }
        try {
            UiKt.toast(a, "مفيش نت. التغييرات ما اتحفظتش، جرّب تاني");
        } catch (Throwable t) {
        }
    }
}
