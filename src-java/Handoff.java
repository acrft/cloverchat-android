package com.alamchat.app;

import android.app.Activity;
import android.content.Intent;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;
import org.json.JSONObject;

/**
 * Links that carry a one-time code instead of a session. The code is redeemed once at the
 * handoff worker and burned there, so a link that leaks is worth nothing after one use and
 * nothing at all after sixty seconds.
 */
public final class Handoff {

    private static final String REDEEM = "https://cloverchat-handoff.eldinalam91.workers.dev/redeem";

    /* كل nonce بيتجرّب مرة واحدة بس في عمر التطبيق: الرابط بيتحرق من أول استعمال،
       فإعادة المحاولة بنفس الرابط هي اللي كانت بتطلع "الرابط ده مش صالح خلاص". */
    private static final Set<String> TRIED = Collections.synchronizedSet(new HashSet<String>());

    public static void start(final Activity act, final String nonce) {
        if (act == null) {
            return;
        }
        /* الطول مش شرط من عندنا: السيرفر هو اللي يقرر الكود صالح ولا لأ.
           الشرط القديم (36 بالحرف) كان بيرمي أي كود بطول تاني على شاشة الدخول
           من غير أي رسالة، فمكانش يبان سبب الفشل. */
        if (nonce == null || nonce.trim().length() == 0) {
            SessionGuard.log(act, "handoff: empty nonce");
            Flow.INSTANCE.toLogin(act);
            return;
        }
        SessionGuard.log(act, "handoff: nonce len=" + nonce.length());
        if (!TRIED.add(nonce)) {
            /* جرّبناه قبل كده: مفيش فايدة نحرقه تاني، بنقول له ياخد رابط جديد */
            fail(act, "الرابط ده استعملناه قبل كده — اضغط الدخول عبر الموقع وهات رابط جديد");
            return;
        }
        Thread t = new Thread(new Runnable() {
            public void run() {
                work(act, nonce);
            }
        });
        t.setDaemon(true);
        t.start();
    }

    private static void work(final Activity act, String nonce) {
        try {
            String custom = redeem(nonce);
            if (custom == null || custom.length() == 0) {
                SessionGuard.log(act, "handoff: redeem returned no custom token");
                /* رابط جديد كل محاولة: مش بنعيد نفس الرابط، وبنطلب واحد طازة من الموقع */
                fail(act, "الرابط ده مش صالح خلاص — اضغط الدخول عبر الموقع وهات رابط جديد");
                return;
            }
            Fb.Sess sess = Fb.INSTANCE.signInCustomToken(custom);
            if (sess == null) {
                fail(act, "تعذر إكمال الدخول من الموقع");
                return;
            }
            String su = "";
            String st = "";
            try {
                su = sess.getUid();
                st = sess.getIdToken();
            } catch (Throwable t) {
            }
            boolean noUid = su == null || su.trim().length() == 0;
            boolean noTok = st == null || st.trim().length() == 0;
            SessionGuard.log(act, "handoff uid=[" + (su == null ? "" : su) + "] tokenLen="
                    + (st == null ? 0 : st.length()));
            if (noUid || noTok) {
                /* جلسة من غير معرّف أو من غير توكن مش جلسة: مانفتحش التطبيق على حساب فاضي */
                fail(act, "الدخول مكتملش من ناحية الحساب — اضغط الدخول عبر الموقع تاني");
                return;
            }
            final Store store = Store.Companion.get(act);
            if (store == null) {
                fail(act, "تعذر حفظ الجلسة على الجهاز — جرّب تاني");
                return;
            }
            /* جلسة جديدة: بتتكتب كلها زي ما هي، مش بتخضع لحماية القيم الفاضية */
            store.saveFresh(sess);
            if (!SessionGuard.ok(act)) {
                /* الحفظ مشي على طول: بنقول للمستخدم بدل ما الشاشة تفضل على السبينر */
                SessionGuard.log(act, "handoff: save did not stick");
                fail(act, "الدخول اتأكد بس الجلسة ماتحفظتش على الجهاز — جرّب تاني");
                return;
            }
            SessionGuard.pastLogin(act);
            try {
                SessionGuard.log(act, "saved uid=[" + (store.getUid() == null ? "" : store.getUid())
                        + "] tokenLen=" + (store.token() == null ? 0 : store.token().length()));
            } catch (Throwable t) {
            }
            try {
                Fs.INSTANCE.profile(store.getUid(), store.token());
            } catch (Throwable ignored) {
            }
            act.runOnUiThread(new Runnable() {
                public void run() {
                    try {
                        UiKt.toast(act, "تم تسجيل الدخول");
                        Intent i = new Intent(act, ChatsActivity.class);
                        i.addFlags(0x10008000);
                        act.startActivity(i);
                    } catch (Throwable ignored) {
                    }
                    act.finish();
                }
            });
        } catch (Throwable t) {
            String m = t == null ? null : t.getMessage();
            fail(act, m == null || m.length() == 0 ? "تعذر إكمال الدخول من الموقع" : m);
        }
    }

    private static void fail(final Activity act, final String message) {
        act.runOnUiThread(new Runnable() {
            public void run() {
                UiKt.toast(act, message);
                /* لو الجلسة سليمة (رابط تاني وانا داخل مثلًا) مفيش معنى لشاشة الدخول */
                if (SessionGuard.ok(act)) {
                    try {
                        SessionGuard.pastLogin(act);
                        Intent i = new Intent(act, ChatsActivity.class);
                        i.addFlags(0x10008000);
                        act.startActivity(i);
                    } catch (Throwable ignored) {
                    }
                    act.finish();
                    return;
                }
                Flow.INSTANCE.toLogin(act);
            }
        });
    }

    /* null means the code is used, expired or unknown: the caller falls back to signing in */
    private static String redeem(String nonce) throws Exception {
        JSONObject body = new JSONObject();
        body.put("nonce", nonce);
        HttpURLConnection c = (HttpURLConnection) new URL(REDEEM).openConnection();
        c.setRequestMethod("POST");
        c.setConnectTimeout(15000);
        c.setReadTimeout(15000);
        c.setDoOutput(true);
        c.setRequestProperty("content-type", "text/plain");
        OutputStream os = c.getOutputStream();
        os.write(body.toString().getBytes("UTF-8"));
        os.close();
        int code = c.getResponseCode();
        InputStream is = code >= 200 && code < 300 ? c.getInputStream() : c.getErrorStream();
        String text = read(is);
        if (code != 200) {
            return null;
        }
        JSONObject o = new JSONObject(text);
        String token = o.optString("customToken", "");
        return token.length() == 0 ? null : token;
    }

    private static String read(InputStream is) throws Exception {
        if (is == null) {
            return "";
        }
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        byte[] buf = new byte[4096];
        int n;
        while ((n = is.read(buf)) > 0) {
            bos.write(buf, 0, n);
        }
        is.close();
        return new String(bos.toByteArray(), "UTF-8");
    }
}
