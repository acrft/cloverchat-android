package com.alamchat.app;

import android.content.Context;
import android.net.Uri;
import android.view.View;
import android.view.ViewGroup;

import androidx.photopicker.embedded.EmbeddedPhotoPickerView;

import java.util.List;

/**
 * شبكة معرض الصور المدمجة (نفس اللي جوجل ماسدجز بتستخدمها).
 * الكلاس ده مايتحمّلش غير على جهاز فيه أندرويد 14 + SDK Ext 15،
 * عشان كده أي كلام على android.widget.photopicker عايش هنا وبس.
 */
public final class EmbeddedGrid {

    private EmbeddedGrid() {
    }

    public static View make(Context c, final GridSink sink) {
        EmbeddedPhotoPickerView v = new EmbeddedPhotoPickerView(c);
        v.setLayoutParams(new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        v.addEmbeddedPhotoPickerStateChangeListener(
                new EmbeddedPhotoPickerView.EmbeddedPhotoPickerStateChangeListener() {
                    public void onSessionOpened(android.widget.photopicker.EmbeddedPhotoPickerSession s) {
                        sink.onReady();
                    }

                    public void onSessionError(Throwable t) {
                        sink.onError(t == null ? "" : String.valueOf(t.getMessage()));
                    }

                    public void onUriPermissionGranted(List<? extends Uri> uris) {
                        if (uris != null && !uris.isEmpty()) {
                            sink.onPicked(uris.get(0));
                        }
                    }

                    public void onUriPermissionRevoked(List<? extends Uri> uris) {
                    }

                    public void onSelectionComplete() {
                        sink.onComplete();
                    }
                });
        return v;
    }
}
