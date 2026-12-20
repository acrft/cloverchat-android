package com.alamchat.app;

import android.content.Context;
import org.json.JSONObject;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * كاش محادثة Clover AI على الجهاز، بنفس طريقة باقي المحادثات.
 *
 * ai.json فيه خريطة: id الرسالة -> {role, content, time, replyTo} — نفس شكل
 * اللي Cache.saveAi بيكتبه من السيرفر.
 *
 * القاعدة اللي مالهاش استثناء: نسخة الجهاز ما بتتمسحش. أي تحميل — ناجح، فاضي،
 * أو فاشل — بيدي اتحاد اللي على الجهاز واللي من السيرفر، واللي على الجهاز
 * بيفضل موجود حتى لو السيرفر رجّع ولا حاجة أو الطلب وقع.
 */
public final class AiCache {

    /** أقصى عدد رسايل محفوظة على الجهاز، زي ما الموقع بيعمل. */
    private static final int KEEP = 500;

    private static ExecutorService work;

    private AiCache() {
    }

    private static synchronized ExecutorService work() {
        if (work == null) {
            work = Executors.newSingleThreadExecutor();
        }
        return work;
    }

    private static Context app(Context c) {
        if (c == null) {
            return null;
        }
        Context a = c.getApplicationContext();
        return a == null ? c : a;
    }

    /** رسالة اتضافت في المحادثة (user أو assistant) بتتخزن على طول. */
    public static void saveBubble(Context ctx, String uid, String role, JSONObject bubble) {
        final Context app = app(ctx);
        if (app == null || uid == null || uid.length() == 0 || bubble == null) {
            return;
        }
        final String key = keyOf(bubble);
        final JSONObject entry = entry(role, bubble);
        if (entry == null) {
            return;
        }
        work().execute(new Runnable() {
            public void run() {
                try {
                    JSONObject cached = Cache.INSTANCE.loadAi(app, uid);
                    JSONObject node = cached == null ? new JSONObject() : cached;
                    node.put(key, entry);
                    Cache.INSTANCE.saveAi(app, uid, cap(node));
                } catch (Throwable t) {
                    // الكاش مش حرج: أي فشل هنا ما يوقفش الإرسال ولا يعرض خطأ
                }
            }
        });
    }

    /**
     * تحميل تاريخ المحادثة: اتحاد اللي على الجهاز واللي من السيرفر.
     * بتشتغل على thread الخلفية (بتقرا ملف وتعمل طلب شبكة).
     * عمرها ما بترجع null، وعمرها ما بتمسح نسخة الجهاز.
     */
    public static JSONObject load(Context ctx, String uid, String token) {
        final Context app = app(ctx);
        JSONObject remote = null;
        try {
            remote = Fs.INSTANCE.listObject("aiChats/" + uid, "messages", token, 300);
        } catch (Throwable t) {
            // طلب واقع أو مرفوض: نسخة الجهاز هي اللي هتتعرض
            remote = null;
        }
        JSONObject cached = null;
        try {
            cached = Cache.INSTANCE.loadAi(app, uid);
        } catch (Throwable t) {
            cached = null;
        }
        JSONObject merged = merge(cached, remote);
        try {
            Cache.INSTANCE.saveAi(app, uid, cap(merged));
        } catch (Throwable t) {
        }
        return merged;
    }

    /** شكل الرسالة في ai.json من الفقاعة اللي على الشاشة. */
    public static JSONObject entry(String role, JSONObject bubble) {
        try {
            String content = bubble.optString("text", "");
            if (content.length() == 0) {
                content = bubble.optString("content", "");
            }
            if (content.length() == 0) {
                return null;
            }
            JSONObject e = new JSONObject();
            e.put("role", role == null ? "user" : role);
            e.put("content", content);
            e.put("time", bubble.optLong("time", System.currentTimeMillis()));
            JSONObject q = bubble.optJSONObject("replyTo");
            if (q != null) {
                e.put("replyTo", q);
            }
            return e;
        } catch (Throwable t) {
            return null;
        }
    }

    public static String keyOf(JSONObject bubble) {
        try {
            String k = bubble.optString("_key", "");
            if (k.length() != 0) {
                return k;
            }
            return "local-" + bubble.optLong("time", System.currentTimeMillis());
        } catch (Throwable t) {
            return "local-" + System.currentTimeMillis();
        }
    }

    /** اتحاد المحفوظ والجاي من السيرفر؛ اللي من السيرفر بيكسب عند نفس الـid. */
    public static JSONObject merge(JSONObject cached, JSONObject remote) {
        JSONObject out = new JSONObject();
        try {
            copy(cached, out);
            copy(remote, out);
        } catch (Throwable t) {
        }
        return out;
    }

    private static void copy(JSONObject from, JSONObject to) {
        if (from == null) {
            return;
        }
        try {
            Iterator<String> it = from.keys();
            while (it.hasNext()) {
                String k = it.next();
                JSONObject v = from.optJSONObject(k);
                if (v != null) {
                    to.put(k, v);
                }
            }
        } catch (Throwable t) {
        }
    }

    /** أقدم الرسايل بتتشال لما العدد يعدّي الحد. */
    public static JSONObject cap(final JSONObject node) {
        try {
            if (node == null || node.length() <= KEEP) {
                return node;
            }
            List<String> keys = new ArrayList<String>();
            Iterator<String> it = node.keys();
            while (it.hasNext()) {
                keys.add(it.next());
            }
            Collections.sort(keys, new Comparator<String>() {
                public int compare(String a, String b) {
                    long ta = node.optJSONObject(a) == null ? 0 : node.optJSONObject(a).optLong("time", 0);
                    long tb = node.optJSONObject(b) == null ? 0 : node.optJSONObject(b).optLong("time", 0);
                    return ta < tb ? -1 : (ta > tb ? 1 : 0);
                }
            });
            JSONObject out = new JSONObject();
            for (int i = Math.max(0, keys.size() - KEEP); i < keys.size(); i++) {
                JSONObject v = node.optJSONObject(keys.get(i));
                if (v != null) {
                    out.put(keys.get(i), v);
                }
            }
            return out;
        } catch (Throwable t) {
            return node;
        }
    }
}
