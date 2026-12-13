package com.alamchat.app;

import android.app.NotificationManager;
import android.content.Context;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;
import com.google.firebase.messaging.FirebaseMessaging;

/**
 * What signing out has to undo on this device: the push token this phone registered, so the
 * account stops pushing to a phone nobody is signed in on, and the notifications already in
 * the shade, so an old one cannot be tapped back into a chat.
 */
public final class Logout {

    public static void clean(Context c, Store s) {
        cancelNotifications(c);
        /* الخروج بيفتح جيل جديد: صفوف الحساب اللي خرج ميتنقلوش للحساب اللي بعده */
        try {
            ChatRows.bump();
        } catch (Throwable t) {
        }
        try {
            Accounts.cleanParkedTokens(c, s == null ? null : s.getUid());
        } catch (Throwable t) {
        }
        /* توكن الحساب الشغال: على thread، مش جوه callback على الـmain thread */
        try {
            final String uid = s == null ? null : s.getUid();
            final String idToken = s == null ? null : s.getIdToken();
            if (uid == null || uid.length() == 0 || idToken == null || idToken.length() == 0) {
                return;
            }
            final String refreshToken = s == null ? null : s.getRefreshToken();
            Accounts.removeTokenWithRefresh(uid, idToken, refreshToken, null);
        } catch (Throwable t) {
        }
    }

    private static void cancelNotifications(Context c) {
        try {
            NotificationManager nm = (NotificationManager) c.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm != null) {
                nm.cancelAll();
            }
        } catch (Throwable t) {
        }
    }
}
