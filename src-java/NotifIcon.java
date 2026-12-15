package com.alamchat.app;

import android.app.Notification;
import android.content.Context;
import android.graphics.Bitmap;
import org.json.JSONObject;
import java.util.HashSet;

public final class NotifIcon {
    private static final HashSet<String> warming = new HashSet<String>();

    public static void apply(Notification.Builder b, Context c, String uid, String name) {
        try {
            if (b == null || c == null || uid == null) {
                return;
            }
            String url = photo(c, uid);
            if (url == null) {
                url = "";
            }
            Bitmap bmp = url.length() == 0 ? null : ImgCache.INSTANCE.get(c, url);
            if (bmp != null) {
                b.setLargeIcon(Avatars.INSTANCE.circle(bmp));
                return;
            }
            if (url.length() > 0) {
                warm(c, url, name);
            }
            /* مفيش صورة أو لسه ما وصلتش: الحرف الأول في دايرة خضرا زي القائمة،
               مش الأيقونة الافتراضية ومش فراغ. */
            Bitmap letter = Avatars.INSTANCE.build(c, "", name);
            if (letter != null) {
                b.setLargeIcon(Avatars.INSTANCE.circle(letter));
            }
        } catch (Throwable t) {
        }
    }

    static String photo(Context c, String uid) {
        try {
            JSONObject p = Users.INSTANCE.cached(uid);
            if (p != null) {
                return p.optString("photo", "");
            }
            Store s = Store.Companion.get(c);
            String me = s == null ? null : s.getUid();
            if (me == null || me.length() == 0) {
                return "";
            }
            java.util.Map<String, JSONObject> all = Cache.INSTANCE.loadProfiles(c, me);
            if (all == null) {
                return "";
            }
            JSONObject o = all.get(uid);
            if (o == null) {
                return "";
            }
            return o.optString("photo", "");
        } catch (Throwable t) {
            return "";
        }
    }

    static void warm(Context c, String url, String name) {
        try {
            synchronized (warming) {
                if (warming.contains(url)) {
                    return;
                }
                warming.add(url);
            }
            new Thread(new Runnable() {
                public void run() {
                    try {
                        Avatars.INSTANCE.build(c, url, name);
                    } catch (Throwable t) {
                    }
                }
            }).start();
        } catch (Throwable t) {
        }
    }
}
