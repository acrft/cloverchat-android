package com.alamchat.app;

import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Build;

/**
 * Fires when the persistent notification is dismissed, and asks the service to
 * put it back straight away.
 */
public final class NotifyReturn extends BroadcastReceiver {

    public static PendingIntent pending(Context c) {
        Intent i = new Intent(c, NotifyReturn.class);
        i.setPackage(c.getPackageName());
        i.setAction("com.alamchat.app.RETURN");
        int flags = 0x08000000; // FLAG_UPDATE_CURRENT
        if (Build.VERSION.SDK_INT >= 23) {
            flags |= 0x04000000; // FLAG_IMMUTABLE
        }
        return PendingIntent.getBroadcast(c, 0x1070, i, flags);
    }

    public void onReceive(Context c, Intent intent) {
        try {
            Intent s = new Intent(c, KeepAliveService.class);
            s.putExtra("repost", true);
            if (Build.VERSION.SDK_INT >= 26) {
                c.startForegroundService(s);
            } else {
                c.startService(s);
            }
        } catch (Throwable t) {
        }
    }
}
