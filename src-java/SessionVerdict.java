package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;

/**
 * قاعدة واحدة للخروج التلقائي: مفيش نت معناها حالة توكن مجهولة، مش توكن بايظ.
 * الخروج مسموح بس لما السيرفر يرد رد قاطع إن الجلسة ميتة (401 أو 403) والجهاز أونلاين.
 * أي فشل شبكة أو مفيش شبكة: التطبيق بيفضل مفتوح على المحادثات زي ما هو.
 */
public final class SessionVerdict {

    private SessionVerdict() {
    }

    /** true لو الجهاز شايف شبكة. لو مش عارفين، بنفترض إن فيه شبكة (مش بنخرج من غير دليل). */
    public static boolean hasNetwork(Context c) {
        try {
            if (c == null) {
                return true;
            }
            ConnectivityManager cm = (ConnectivityManager) c.getSystemService(Context.CONNECTIVITY_SERVICE);
            if (cm == null) {
                return true;
            }
            NetworkInfo n = cm.getActiveNetworkInfo();
            return n != null && n.isConnected();
        } catch (Throwable t) {
            return true;
        }
    }

    /** اللي بيحصل بعد ما الطلب بيرجع بكود: 401/403 أونلاين بس هما اللي بيخرجوه. */
    public static void afterRoute(int status, Store store, Activity act) {
        if (act == null) {
            return;
        }
        boolean dead = (status == 401 || status == 403) && hasNetwork(act);
        if (dead && store != null) {
            SessionGuard.log(act, "signout: definitive " + status);
            try {
                store.clear();
            } catch (Throwable t) {
            }
            try {
                Rows.clearMem();
            } catch (Throwable t) {
            }
            try {
                /* الجلسة خلصت فعلًا: دي الحالة الوحيدة اللي بترجّع شاشة الدخول
                   من غير ما المستخدم يسجّل خروج بنفسه */
                SessionGuard.signedOut(act);
            } catch (Throwable t) {
            }
            try {
                Flow.INSTANCE.toLogin(act);
            } catch (Throwable t) {
            }
            return;
        }
        if (status == 401 || status == 403) {
            SessionGuard.log(act, "stay: " + status + " with no network, unknown not invalid");
        }
        try {
            act.startActivity(new Intent(act, ChatsActivity.class));
        } catch (Throwable t) {
        }
        try {
            act.finish();
        } catch (Throwable t) {
        }
    }
}
