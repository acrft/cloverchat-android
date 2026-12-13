package com.alamchat.app;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONObject;

/**
 * طبقة الجلسات المزدوجة: جلسة لكل حساب، وحساب شغال واحد.
 * مبنية ورا علم (dual_enabled) ومش بتغيّر أي سلوك لحد ما العلم يتفتح.
 */
public final class Sessions {

    private static final String PREFS = "cloverchat_sessions";
    private static final String FLAG = "dual_enabled";
    private static final String ACTIVE = "active_uid";

    private Sessions() {
    }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static boolean dualEnabled(Context c) {
        try {
            return prefs(c).getBoolean(FLAG, false);
        } catch (Throwable t) {
            return false;
        }
    }

    public static void setDualEnabled(Context c, boolean on) {
        try {
            prefs(c).edit().putBoolean(FLAG, on).apply();
        } catch (Throwable t) {
        }
    }

    public static String activeUid(Context c) {
        try {
            return prefs(c).getString(ACTIVE, "");
        } catch (Throwable t) {
            return "";
        }
    }

    public static void setActiveUid(Context c, String uid) {
        try {
            prefs(c).edit().putString(ACTIVE, uid == null ? "" : uid).apply();
        } catch (Throwable t) {
        }
    }

    public static JSONObject sessionFor(Context c, String uid) {
        try {
            if (uid == null || uid.length() == 0) {
                return null;
            }
            String raw = prefs(c).getString("s:" + uid, "");
            if (raw == null || raw.length() == 0) {
                return null;
            }
            return new JSONObject(raw);
        } catch (Throwable t) {
            return null;
        }
    }

    public static void saveSession(Context c, String uid, String idToken, String refreshToken, long expiresAt) {
        try {
            JSONObject o = sessionFor(c, uid);
            if (o == null) {
                o = new JSONObject();
            }
            o.put("uid", uid);
            if (idToken != null && idToken.length() > 0) {
                o.put("idToken", idToken);
            }
            if (refreshToken != null && refreshToken.length() > 0) {
                o.put("refreshToken", refreshToken);
            }
            if (expiresAt > 0) {
                o.put("expiresAt", expiresAt);
            }
            prefs(c).edit().putString("s:" + uid, o.toString()).apply();
        } catch (Throwable t) {
        }
    }

    /**
     * الترحيل: الجلسة الموجودة في التطبيق بتتاخد كأول جلسة من غير ما نطلب منه
     * يسجّل دخول تاني. لو فيه جلسة محفوظة لنفس الحساب، بنكمّلها ومبنكتبش فوق
     * توكن أحدث بتوكن أقدم.
     */
    public static JSONObject adoptIfEmpty(JSONObject existing, String uid,
                                          String idToken, String refreshToken, long expiresAt) {
        if (uid == null || uid.length() == 0) {
            return existing;
        }
        if (existing != null && existing.optString("uid", "").equals(uid)) {
            JSONObject merged = new JSONObject();
            try {
                java.util.Iterator<String> it = existing.keys();
                while (it.hasNext()) {
                    String k = it.next();
                    merged.put(k, existing.opt(k));
                }
                if ((merged.optString("idToken", "").length() == 0) && idToken != null && idToken.length() > 0) {
                    merged.put("idToken", idToken);
                }
                if ((merged.optString("refreshToken", "").length() == 0) && refreshToken != null && refreshToken.length() > 0) {
                    merged.put("refreshToken", refreshToken);
                }
                if (merged.optLong("expiresAt", 0L) <= 0L && expiresAt > 0L) {
                    merged.put("expiresAt", expiresAt);
                }
            } catch (Throwable t) {
                return existing;
            }
            return merged;
        }
        try {
            JSONObject o = new JSONObject();
            o.put("uid", uid);
            o.put("idToken", idToken == null ? "" : idToken);
            o.put("refreshToken", refreshToken == null ? "" : refreshToken);
            o.put("expiresAt", Math.max(0L, expiresAt));
            o.put("adopted", true);
            return o;
        } catch (Throwable t) {
            return existing;
        }
    }
}
