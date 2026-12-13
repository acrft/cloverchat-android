package com.alamchat.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.view.View;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.Map;
import org.json.JSONObject;

/**
 * Two accounts on one install.
 *
 * The saved session lives in its own preferences file, never in the one Store.clear() wipes. Each
 * account's read map, notification state and contacts cache are kept apart by moving them into a
 * per-uid file when the active account changes, so nothing leaks between the two and nothing is
 * thrown away either: coming back to an account finds its own state.
 */
public final class Accounts {

    private static final String PREFS = "cloverchat_accounts";
    private static final String SLOT = "slot_";
    private static final String ACTIVE = "active";
    private static final String RTDB = "https://alamchat1-default-rtdb.firebaseio.com/";
    private static final String[] PER_ACCOUNT = {"cloverchat_read", "cloverchat_notify", "cloverchat_contacts"};

    /* ---------- storage ---------- */

    private static SharedPreferences store(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    private static JSONObject slot(Context c, int i) {
        try {
            String raw = store(c).getString(SLOT + i, "");
            if (raw == null || raw.length() == 0) {
                return null;
            }
            JSONObject o = new JSONObject(raw);
            if (o.optString("uid", "").length() == 0 || o.optString("refreshToken", "").length() == 0) {
                return null;
            }
            return o;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void putSlot(Context c, int i, JSONObject o) {
        try {
            SharedPreferences.Editor e = store(c).edit();
            if (o == null) {
                e.remove(SLOT + i);
            } else {
                e.putString(SLOT + i, o.toString());
            }
            e.apply();
        } catch (Throwable t) {
        }
    }

    private static int slotOf(Context c, String uid) {
        for (int i = 0; i < 2; i++) {
            JSONObject o = slot(c, i);
            if (o != null && uid != null && uid.equals(o.optString("uid", ""))) {
                return i;
            }
        }
        return -1;
    }

    private static JSONObject other(Context c, String meUid) {
        for (int i = 0; i < 2; i++) {
            JSONObject o = slot(c, i);
            if (o != null && meUid != null && !meUid.equals(o.optString("uid", ""))) {
                return o;
            }
        }
        return null;
    }

    private static JSONObject capture(Store s) {
        try {
            if (s == null || !s.signedIn()) {
                return null;
            }
            JSONObject o = new JSONObject();
            o.put("uid", s.getUid());
            o.put("idToken", s.token());
            o.put("refreshToken", s.getRefreshToken());
            JSONObject p = s.profile();
            if (p != null) {
                o.put("profile", p);
            }
            return o;
        } catch (Throwable t) {
            return null;
        }
    }

    private static String nameOf(JSONObject o) {
        try {
            JSONObject p = o == null ? null : o.optJSONObject("profile");
            String n = p == null ? "" : p.optString("name", "");
            if (n.length() > 0) {
                return n;
            }
        } catch (Throwable t) {
        }
        return "حساب تاني";
    }

    /* ---------- per-account state, moved with the account ---------- */

    /* keeps each account's read map, notification state and contacts apart without losing them */
    static void moveState(Context c, String fromUid, String toUid) {
        for (int i = 0; i < PER_ACCOUNT.length; i++) {
            try {
                moveFile(c, PER_ACCOUNT[i], fromUid, toUid);
            } catch (Throwable t) {
            }
        }
    }

    /* copied verbatim into the backup file; types are preserved on purpose */
    static java.util.Map<String, Object> copyOf(java.util.Map<String, ?> in) {
        java.util.Map<String, Object> out = new java.util.HashMap<String, Object>();
        if (in == null) {
            return out;
        }
        for (Map.Entry<String, ?> e : in.entrySet()) {
            if (e.getKey() != null && e.getValue() != null) {
                out.put(e.getKey(), e.getValue());
            }
        }
        return out;
    }

    static String encode(JSONObject o) {
        return o == null ? "" : o.toString();
    }

    static JSONObject decode(String raw) {
        try {
            if (raw == null || raw.length() == 0) {
                return null;
            }
            JSONObject o = new JSONObject(raw);
            if (o.optString("uid", "").length() == 0 || o.optString("refreshToken", "").length() == 0) {
                return null;
            }
            return o;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void moveFile(Context c, String file, String fromUid, String toUid) {
        SharedPreferences live = c.getSharedPreferences(file, Context.MODE_PRIVATE);
        if (fromUid != null && fromUid.length() > 0) {
            SharedPreferences back = c.getSharedPreferences(file + "@" + fromUid, Context.MODE_PRIVATE);
            SharedPreferences.Editor e = back.edit();
            e.clear();
            for (Map.Entry<String, Object> en : copyOf(live.getAll()).entrySet()) {
                put(e, en.getKey(), en.getValue());
            }
            e.apply();
        }
        SharedPreferences.Editor clear = live.edit();
        clear.clear();
        clear.apply();
        if (toUid != null && toUid.length() > 0) {
            SharedPreferences in = c.getSharedPreferences(file + "@" + toUid, Context.MODE_PRIVATE);
            SharedPreferences.Editor e = live.edit();
            for (Map.Entry<String, Object> en : copyOf(in.getAll()).entrySet()) {
                put(e, en.getKey(), en.getValue());
            }
            e.apply();
        }
    }

    private static void put(SharedPreferences.Editor e, String k, Object v) {
        if (v instanceof String) {
            e.putString(k, (String) v);
        } else if (v instanceof Integer) {
            e.putInt(k, (Integer) v);
        } else if (v instanceof Long) {
            e.putLong(k, (Long) v);
        } else if (v instanceof Boolean) {
            e.putBoolean(k, (Boolean) v);
        } else if (v instanceof Float) {
            e.putFloat(k, (Float) v);
        } else if (v != null) {
            e.putString(k, v.toString());
        }
    }

    /* ---------- push token ---------- */

    /* both accounts get the device token, so both notify; the token is per device, not per account */
    private static void registerToken(final Context c, final String uid, final String idToken) {
        try {
            if (uid == null || uid.length() == 0 || idToken == null || idToken.length() == 0) {
                return;
            }
            com.google.firebase.messaging.FirebaseMessaging.getInstance().getToken()
                .addOnCompleteListener(new com.google.android.gms.tasks.OnCompleteListener<String>() {
                    public void onComplete(com.google.android.gms.tasks.Task<String> t) {
                        try {
                            if (t == null || !t.isSuccessful() || t.getResult() == null) {
                                return;
                            }
                            writeToken(uid, idToken, t.getResult());
                        } catch (Throwable ignored) {
                        }
                    }
                });
        } catch (Throwable t) {
        }
    }

    /* نفس مفتاح PushService.save بالحرف: android_ + آخر 24 حرف من التوكن، منقّى */
    static String tokenKeyFor(String token) {
        if (token == null) {
            return "";
        }
        String tail = token.length() > 24 ? token.substring(token.length() - 24) : token;
        return "android_" + tail.replaceAll("[^A-Za-z0-9_-]", "");
    }

    static String tokenPathFor(String uid, String token) {
        if (uid == null || uid.length() == 0) {
            return "";
        }
        String key = tokenKeyFor(token);
        if (key.length() <= 8) {
            return "";
        }
        return "pushTokens/" + uid + "/" + key;
    }

    private static void writeToken(String uid, String idToken, String token) {
        try {
            String path = tokenPathFor(uid, token);
            if (path.length() == 0) {
                return;
            }
            JSONObject o = new JSONObject();
            o.put("token", token);
            o.put("platform", "android");
            o.put("at", System.currentTimeMillis());
            put(RTDB + path, o.toString(), idToken);
        } catch (Throwable t) {
        }
    }

    private static void removeToken(String uid, String idToken) {
        try {
            if (uid == null || idToken == null) {
                return;
            }
            com.google.firebase.messaging.FirebaseMessaging.getInstance().getToken()
                .addOnCompleteListener(new com.google.android.gms.tasks.OnCompleteListener<String>() {
                    public void onComplete(com.google.android.gms.tasks.Task<String> t) {
                        try {
                            if (t == null || !t.isSuccessful() || t.getResult() == null) {
                                return;
                            }
                            String path = tokenPathFor(uid, t.getResult());
                            if (path.length() == 0) {
                                return;
                            }
                            put(RTDB + path, "null", idToken);
                        } catch (Throwable ignored) {
                        }
                    }
                });
        } catch (Throwable t) {
        }
    }

    private static void put(String url, String body, String idToken) {
        try {
            HttpURLConnection c = (HttpURLConnection) new URL(url + ".json?auth=" + idToken).openConnection();
            c.setRequestMethod("PUT");
            c.setConnectTimeout(15000);
            c.setReadTimeout(15000);
            c.setDoOutput(true);
            c.setRequestProperty("content-type", "application/json");
            OutputStream os = c.getOutputStream();
            os.write(body.getBytes("UTF-8"));
            os.close();
            int code = c.getResponseCode();
            if (code >= 400 && c.getErrorStream() != null) {
                c.getErrorStream().close();
            } else if (c.getInputStream() != null) {
                c.getInputStream().close();
            }
        } catch (Throwable t) {
        }
    }

    /* ---------- UI ---------- */

    private static int id(Context c, String name) {
        try {
            return c.getResources().getIdentifier(name, "id", c.getPackageName());
        } catch (Throwable t) {
            return 0;
        }
    }

    public static void wire(final ProfileActivity act) {
        try {
            int vid = id(act, "btnSwitchAccount");
            if (vid == 0) {
                return;
            }
            final View row = act.findViewById(vid);
            if (row == null) {
                return;
            }
            row.setVisibility(View.VISIBLE);
            setLabel(act, row);
            row.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    choose(act);
                }
            });
        } catch (Throwable t) {
        }
    }

    private static void setLabel(Activity act, View row) {
        try {
            Store s = Store.Companion.get(act);
            String me = s == null ? "" : s.getUid();
            JSONObject o = other(act, me);
            String text = o == null ? "إضافة حساب تاني" : "الحساب التاني: " + nameOf(o);
            if (row instanceof android.view.ViewGroup) {
                android.view.ViewGroup g = (android.view.ViewGroup) row;
                for (int i = 0; i < g.getChildCount(); i++) {
                    View child = g.getChildAt(i);
                    if (child instanceof android.widget.TextView) {
                        ((android.widget.TextView) child).setText(text);
                        return;
                    }
                }
            }
        } catch (Throwable t) {
        }
    }

    private static void choose(final Activity act) {
        try {
            final Store s = Store.Companion.get(act);
            final String me = s == null ? "" : s.getUid();
            final JSONObject o = other(act, me);
            AlertDialog.Builder b = new AlertDialog.Builder(act);
            if (o == null) {
                b.setTitle("إضافة حساب تاني");
                b.setMessage("الحساب الحالي هيتحفظ على الموبايل، وبعدها تسجّل دخول الحساب التاني. تقدر ترجع للأول من هنا في أي وقت.");
                b.setPositiveButton("تمام", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        addSecond(act, s);
                    }
                });
            } else {
                b.setTitle("الحساب التاني: " + nameOf(o));
                b.setMessage("التبديل بيسيب الحساب الحالي محفوظ، والإشعارات بتوصل للحسابين.");
                b.setPositiveButton("تبديل", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        swap(act, s, o);
                    }
                });
                b.setNeutralButton("إزالة", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        remove(act, s, o);
                    }
                });
            }
            b.setNegativeButton("إلغاء", null);
            b.show();
        } catch (Throwable t) {
        }
    }

    private static void addSecond(Activity act, Store s) {
        JSONObject cur = capture(s);
        if (cur == null) {
            toast(act, "مفيش حساب داخل بيه دلوقتي");
            return;
        }
        putSlot(act, 0, cur);
        try {
            Logout.clean(act, s);
        } catch (Throwable t) {
        }
        s.clear();
        toast(act, "الحساب اتحفظ. سجّل دخول الحساب التاني");
        Flow.INSTANCE.toLogin(act);
    }

    private static void swap(Activity act, Store s, JSONObject target) {
        JSONObject cur = capture(s);
        if (cur == null) {
            toast(act, "مفيش حساب داخل بيه دلوقتي");
            return;
        }
        Fb.Sess sess;
        try {
            sess = Fb.INSTANCE.refresh(target.optString("refreshToken", ""));
        } catch (Throwable t) {
            sess = null;
        }
        if (sess == null) {
            toast(act, "الحساب المحفوظ انتهت صلاحيته. سجّل الدخول تاني");
            return;
        }
        int from = slotOf(act, cur.optString("uid", ""));
        int to = slotOf(act, target.optString("uid", ""));
        moveState(act, cur.optString("uid", ""), target.optString("uid", ""));
        putSlot(act, from >= 0 ? from : 0, cur);
        putSlot(act, to >= 0 ? to : 1, null);
        s.save(sess);
        store(act).edit().putString(ACTIVE, target.optString("uid", "")).apply();
        /* التوكن بيتسجل للحسابين، فاللي مش نشط برضه بيوصله إشعار */
        registerToken(act, target.optString("uid", ""), sess.getIdToken());
        restart(act);
    }

    private static void remove(Activity act, Store s, JSONObject o) {
        String uid = o.optString("uid", "");
        int i = slotOf(act, uid);
        if (i >= 0) {
            putSlot(act, i, null);
        }
        /* التوكن بيتشال بتوكن الحساب اللي بيتشال هو: القواعد بتسمح للحساب بمسارحه بس،
           والتوكن المخزّن في السلوت بيموت بعد ساعة، فبنجيب واحد جديد بتوكن التجديد */
        String tok = o.optString("idToken", "");
        try {
            Fb.Sess sess = Fb.INSTANCE.refresh(o.optString("refreshToken", ""));
            if (sess != null && sess.getIdToken() != null && sess.getIdToken().length() > 0) {
                tok = sess.getIdToken();
            }
        } catch (Throwable t) {
        }
        /* لو اللي بيتشال هو الحساب الشغال، التوكن لسه مستخدم: ده مسار الخروج مش مسار الشيل */
        if (uid.length() > 0 && !uid.equals(s.getUid())) {
            removeToken(uid, tok);
        }
        toast(act, "اتشال الحساب التاني");
    }

    private static void restart(Activity act) {
        try {
            Intent i = new Intent(act, ChatsActivity.class);
            i.addFlags(0x10008000 | 0x04000000);
            act.startActivity(i);
        } catch (Throwable t) {
        }
        try {
            act.finish();
        } catch (Throwable t) {
        }
    }

    private static void toast(Activity act, String m) {
        try {
            UiKt.toast(act, m);
        } catch (Throwable t) {
        }
    }
}
