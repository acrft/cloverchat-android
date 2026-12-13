package com.alamchat.app;

import android.content.Context;
import android.graphics.Bitmap;
import android.os.Looper;

/**
 * صور الأفاتار: ImgCache.get بيفكّ الصورة من القرص (BitmapFactory.decodeFile)،
 * ولو اتنادى على الـmain thread بيوقّف القايمة وهو بيفكّ. الحارس ده بيرجّع null
 * على الـmain thread بدل ما يفكّ، فالصورة بتيجي بعدين من المسار اللي بره الـUI
 * (Avatars.load بيحمّلها في executor، وdownload بيسأل الكاش الأول قبل الشبكة).
 */
public final class AvatarGuard {

    public static Bitmap get(Context c, String url) {
        try {
            if (Looper.myLooper() == Looper.getMainLooper()) {
                return null;
            }
        } catch (Throwable t) {
        }
        try {
            return ImgCache.INSTANCE.get(c, url);
        } catch (Throwable t) {
            return null;
        }
    }
}
