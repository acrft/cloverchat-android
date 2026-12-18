package com.alamchat.app;

import android.app.Activity;
import android.content.Intent;

/** مسار الصورة الشخصية: كاميرا النظام، ولو اتلغت أو مفيش كاميرا نروح للمعرض. */
public final class AvatarFlow {

    static volatile boolean cameraPending = false;

    private AvatarFlow() {
    }

    static void cameraStarted() {
        cameraPending = true;
    }

    /** بيتنادى لما الكاميرا ترجع ملغية: بنفتح المعرض مرة واحدة بس، مش في لوب */
    public static void galleryAfterCancel(Activity a) {
        if (!cameraPending) {
            return;
        }
        cameraPending = false;
        try {
            Intent i = new Intent("android.provider.action.PICK_IMAGES");
            i.setType("image/*");
            if (android.os.Build.VERSION.SDK_INT < 33
                    || a.getPackageManager().resolveActivity(i, 0) == null) {
                i = new Intent(Intent.ACTION_GET_CONTENT);
                i.setType("image/*");
                i.addCategory(Intent.CATEGORY_OPENABLE);
            }
            a.startActivityForResult(i, ProfilePhoto.REQ_AVATAR);
        } catch (Throwable t) {
        }
    }
}
