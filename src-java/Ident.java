package com.alamchat.app;

import android.content.Context;
import org.json.JSONObject;

/** هوية الجهاز نفسه: بنقرا الإيميل من توكن الجلسة، وبنكتبه على الحساب لو مش موجود */
public final class Ident {

    private Ident() {
    }

    /** الإيميل اللي الجهاز داخل بيه، من غير أي شبكة: التوكن جواه الإيميل */
    public static String email(Context c) {
        try {
            Store s = Store.Companion.get(c);
            String tok = s == null ? null : s.getIdToken();
            return fromToken(tok);
        } catch (Throwable t) {
            return "";
        }
    }

    static String fromToken(String jwt) {
        try {
            if (jwt == null) {
                return "";
            }
            int a = jwt.indexOf('.');
            int b = jwt.indexOf('.', a + 1);
            if (a < 0 || b < 0) {
                return "";
            }
            String body = jwt.substring(a + 1, b);
            byte[] raw = android.util.Base64.decode(body, android.util.Base64.URL_SAFE
                    | android.util.Base64.NO_WRAP | android.util.Base64.NO_PADDING);
            JSONObject o = new JSONObject(new String(raw, "UTF-8"));
            String e = o.optString("email", "");
            return e == null ? "" : e.trim();
        } catch (Throwable t) {
            return "";
        }
    }

    /** بيكتب الإيميل على حساب المستخدم لو الحقل ناقص، عشان أي جهاز يشوفه بعد كده */
    public static void save(final Context c) {
        try {
            final Store s = Store.Companion.get(c);
            if (s == null || s.getUid() == null || s.getUid().length() == 0) {
                return;
            }
            final String uid = s.getUid();
            final String tok = s.getIdToken();
            final String mail = fromToken(tok);
            if (mail.length() == 0) {
                return;
            }
            new Thread(new Runnable() {
                public void run() {
                    try {
                        JSONObject o = Rtdb.INSTANCE.getObject("users/" + uid, tok, null);
                        if (o != null && o.optString("email", "").length() > 0) {
                            return;
                        }
                        JSONObject patch = new JSONObject();
                        patch.put("email", mail);
                        Rtdb.INSTANCE.patch("users/" + uid, tok, patch.toString());
                    } catch (Throwable t) {
                    }
                }
            }).start();
        } catch (Throwable t) {
        }
    }
}
