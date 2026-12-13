package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.view.View;
import android.view.inputmethod.InputMethodManager;

/**
 * صندوق البحث ماياخدش فوكس لوحده أبدًا: لا أول ما الشاشة تفتح، ولا لما ترجع لها من صفحة تانية.
 * الفوكس والكيبورد بييجوا بس لما هو يدوس عليه. النص اللي كتبه بيفضل زي ما هو.
 */
public final class SearchFocus {

    private SearchFocus() {
    }

    public static void quiet(final Activity a) {
        if (a == null) {
            return;
        }
        try {
            a.getWindow().getDecorView().post(new Runnable() {
                public void run() {
                    try {
                        apply(a);
                    } catch (Throwable t) {
                    }
                }
            });
        } catch (Throwable t) {
        }
    }

    private static void apply(Activity a) {
        View box = null;
        try {
            int id = a.getResources().getIdentifier("searchInput", "id", a.getPackageName());
            if (id != 0) {
                box = a.findViewById(id);
            }
        } catch (Throwable t) {
        }
        View focus = null;
        try {
            focus = a.getCurrentFocus();
        } catch (Throwable t) {
        }
        if (box != null && focus == box) {
            try {
                box.clearFocus();
            } catch (Throwable t) {
            }
        }
        try {
            View root = a.findViewById(android.R.id.content);
            if (root != null) {
                root.setFocusableInTouchMode(true);
                root.requestFocus();
            }
        } catch (Throwable t) {
        }
        try {
            if (box != null && box.getWindowToken() != null) {
                InputMethodManager imm =
                        (InputMethodManager) a.getSystemService(Context.INPUT_METHOD_SERVICE);
                if (imm != null) {
                    imm.hideSoftInputFromWindow(box.getWindowToken(), 0);
                }
            }
        } catch (Throwable t) {
        }
    }
}
