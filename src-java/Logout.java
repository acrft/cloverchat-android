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
        try {
            Accounts.cleanParkedTokens(c, s == null ? null : s.getUid());
        } catch (Throwable t) {
        }
        try {
            final String uid = s == null ? null : s.getUid();
            final String idToken = s == null ? null : s.token();
            if (uid == null || uid.length() == 0 || idToken == null || idToken.length() == 0) {
                return;
            }
            FirebaseMessaging.getInstance().getToken().addOnCompleteListener(new OnCompleteListener<String>() {
                public void onComplete(Task<String> t) {
                    try {
                        if (t == null || !t.isSuccessful() || t.getResult() == null) {
                            return;
                        }
                        String tok = t.getResult();
                        String tail = tok.length() > 24 ? tok.substring(tok.length() - 24) : tok;
                        String key = "android_" + tail.replaceAll("[^A-Za-z0-9_-]", "");
                        Rtdb.INSTANCE.put("pushTokens/" + uid + "/" + key, idToken, "null");
                    } catch (Throwable x) {
                    }
                }
            });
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
