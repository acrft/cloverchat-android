package com.alamchat.app;

import android.content.Context;
import java.util.Collections;
import java.util.Map;
import org.json.JSONObject;

/**
 * تحميل كاش البروفايلات في الخلفية بدل الـUI thread.
 *
 * شاشة المحادثة كانت بتنادي Cache.loadProfiles على الـmain thread قبل ما ترسم أي حاجة،
 * وده قراءة من القرص. الاسم والصورة اللي في الهيدر جايين من الـintent أصلًا، فأول رسم
 * مش محتاج الكاش ده: بنرجّع خريطة فاضية على طول، والتحميل الحقيقي بيكمّل في ثريد ويحط
 * البروفايلات في Users، فالرسايل اللي بعدها بتلاقيها جاهزة.
 */
public final class ProfileWarm {

    private static volatile boolean running;

    private ProfileWarm() {
    }

    /** نفس توقيع Cache.loadProfiles بالظبط، بس بيرجع على طول والتحميل في الخلفية. */
    @SuppressWarnings({"rawtypes", "unchecked"})
    public static Map load(final Context c, final String uid) {
        try {
            if (c == null || uid == null || uid.length() == 0) {
                return Collections.emptyMap();
            }
            if (running) {
                return Collections.emptyMap();
            }
            running = true;
            final Context app = c.getApplicationContext();
            Thread t = new Thread(new Runnable() {
                public void run() {
                    try {
                        Map m = Cache.INSTANCE.loadProfiles(app, uid);
                        if (m == null) {
                            return;
                        }
                        for (Object o : m.entrySet()) {
                            try {
                                Map.Entry e = (Map.Entry) o;
                                Users.INSTANCE.put((String) e.getKey(), (JSONObject) e.getValue());
                            } catch (Throwable t2) {
                            }
                        }
                    } catch (Throwable t2) {
                    } finally {
                        running = false;
                    }
                }
            });
            t.setPriority(Thread.MIN_PRIORITY);
            t.start();
        } catch (Throwable t) {
        }
        return Collections.emptyMap();
    }

    /** نفس التسخين، وبيجيب الـuid من الـStore بنفسه عشان النداء من الـsmali يبقى بدون ريجسترات. */
    public static void warmOutboxFrom(final android.app.Activity a) {
        try {
            if (a == null) {
                return;
            }
            Store st = Store.Companion.get(a);
            warmOutbox(a, st == null ? "" : st.getUid());
        } catch (Throwable t) {
        }
    }

    /** تسخين الـoutbox في الخلفية: أول getSharedPreferences هو اللي بيقرا من القرص. */
    public static void warmOutbox(final Context c, final String uid) {
        try {
            if (c == null || uid == null || uid.length() == 0) {
                return;
            }
            final Context app = c.getApplicationContext();
            Thread t = new Thread(new Runnable() {
                public void run() {
                    try {
                        Outbox.INSTANCE.items(app, uid, "");
                    } catch (Throwable t2) {
                    }
                }
            });
            t.setPriority(Thread.MIN_PRIORITY);
            t.start();
        } catch (Throwable t) {
        }
    }
}
