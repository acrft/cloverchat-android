package com.alamchat.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/**
 * بعد ما التطبيق يتحدّث (أو يتثبّت) النظام بيقفل العملية، فالخدمة بتقف معاها.
 * الريسيفر ده بيرجّعها لو المستخدم كان مشغّلها، من غير ما نستنى يفتح المحادثات.
 */
public final class WakeOnUpdate extends BroadcastReceiver {

    public void onReceive(Context context, Intent intent) {
        try {
            if (context == null) {
                return;
            }
            final Context c = context.getApplicationContext() == null
                    ? context : context.getApplicationContext();
            String action = intent == null ? "" : String.valueOf(intent.getAction());
            Store s = Store.Companion.get(c);
            boolean in = s != null && s.signedIn();
            boolean allowed = Background.allowed(c);
            android.util.Log.i("CloverChat", "update wake: action=" + action + " signedIn=" + in + " allowed=" + allowed);
            if (!in || !allowed) {
                return;
            }
            KeepAliveService.Companion.schedule(c);
            KeepAliveService.Companion.start(c);
        } catch (Throwable t) {
        }
    }
}
