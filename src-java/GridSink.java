package com.alamchat.app;

import android.net.Uri;

/** الواجهة اللي الشبكة بترجّع منها للشيت: صورة اتاختارت، خلص، أو حصل خطأ. */
public interface GridSink {
    void onReady();

    void onPicked(Uri uri);

    void onComplete();

    void onError(String why);
}
