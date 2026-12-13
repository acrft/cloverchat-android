package com.alamchat.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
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

    static JSONObject slot(Context c, int i) {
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
            o.put("idToken", s.getIdToken());
            o.put("refreshToken", s.getRefreshToken());
            JSONObject p = s.profile();
            if (p != null) {
                o.put("profile", p);
                o.put("phone", phoneOf(p));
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

    /* مسح التوكن على thread بره الـUI، والنتيجة بترجع بالcallback:
       أي HTTP أو انتظار على الـmain thread بيعلّق الواجهة وبيخلي المسح نفسه يفشل */
    interface TokenDone {
        void done(boolean ok);
    }

    /* التوكن المخزّن ممكن يكون منتهي: التجديد بيحصل جوه الـworker قبل المسح */
    static void removeTokenWithRefresh(final String uid, final String storedTok,
                                       final String refreshToken, final TokenDone cb) {
        new Thread(new Runnable() {
            public void run() {
                String tok = storedTok;
                try {
                    Fb.Sess sess = Fb.INSTANCE.refresh(refreshToken);
                    if (sess != null && sess.getIdToken() != null && sess.getIdToken().length() > 0) {
                        tok = sess.getIdToken();
                    }
                } catch (Throwable t) {
                }
                removeTokenAsync(uid, tok, cb);
            }
        }).start();
    }

    static void removeTokenAsync(final String uid, final String idToken, final TokenDone cb) {
        new Thread(new Runnable() {
            public void run() {
                boolean ok = false;
                try {
                    final java.util.concurrent.CountDownLatch latch = new java.util.concurrent.CountDownLatch(1);
                    final String[] got = new String[]{null};
                    com.google.firebase.messaging.FirebaseMessaging.getInstance().getToken()
                        .addOnCompleteListener(new com.google.android.gms.tasks.OnCompleteListener<String>() {
                            public void onComplete(com.google.android.gms.tasks.Task<String> t) {
                                try {
                                    if (t != null && t.isSuccessful() && t.getResult() != null) {
                                        got[0] = t.getResult();
                                    }
                                } catch (Throwable x) {
                                }
                                latch.countDown();
                            }
                        });
                    latch.await(8, java.util.concurrent.TimeUnit.SECONDS);
                    if (got[0] != null) {
                        String path = tokenPathFor(uid, got[0]);
                        if (path.length() > 0) {
                            ok = putChecked(RTDB + path, "null", idToken);
                        }
                    }
                } catch (Throwable t) {
                }
                try {
                    if (cb != null) {
                        cb.done(ok);
                    }
                } catch (Throwable t) {
                }
            }
        }).start();
    }

    private static boolean putChecked(String url, String body, String idToken) {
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
            try {
                if (code >= 400 && c.getErrorStream() != null) {
                    c.getErrorStream().close();
                } else if (c.getInputStream() != null) {
                    c.getInputStream().close();
                }
            } catch (Throwable t) {
            }
            return code >= 200 && code < 300;
        } catch (Throwable t) {
            return false;
        }
    }

    /* ملفات الحساب اللي على الجهاز: read/notify/contacts بنسختها اللي باسم الحساب */
    private static void dropAccountFiles(Context c, String uid) {
        try {
            if (uid == null || uid.length() == 0) {
                return;
            }
            String[] files = new String[]{"cloverchat_read", "cloverchat_notify", "cloverchat_contacts"};
            for (int i = 0; i < files.length; i++) {
                SharedPreferences sp = c.getSharedPreferences(files[i] + "@" + uid, Context.MODE_PRIVATE);
                sp.edit().clear().commit();
            }
            /* كاش الشاتس والبروفايلات والثريدز بتاع الحساب اللي بيتشال:
               filesDir/cache/<uid>. لو سيبناه، الحساب المتمسوح يفضل على الجهاز
               ولو رجع دخل تاني تطلعله قائمة قديمة. */
            try {
                Cache.INSTANCE.clearAccount(c, uid);
            } catch (Throwable t) {
            }
        } catch (Throwable t) {
        }
    }

    /* الخروج بيمسح توكن الحساب الشغال؛ الحساب المحفوظ التاني توكنه برضه لازم يمشي */
    static void cleanParkedTokens(final Context c, final String liveUid) {
        try {
            for (int i = 0; i < 2; i++) {
                final JSONObject o = slot(c, i);
                if (o == null) {
                    continue;
                }
                final String uid = o.optString("uid", "");
                if (uid.length() == 0 || uid.equals(liveUid)) {
                    continue;
                }
                final String stored = o.optString("idToken", "");
                final String refresh = o.optString("refreshToken", "");
                /* التجديد نفسه HTTP: بيتعمل جوه الـworker، مش على زرار الخروج */
                new Thread(new Runnable() {
                    public void run() {
                        String tok = stored;
                        try {
                            Fb.Sess sess = Fb.INSTANCE.refresh(refresh);
                            if (sess != null && sess.getIdToken() != null && sess.getIdToken().length() > 0) {
                                tok = sess.getIdToken();
                            }
                        } catch (Throwable t) {
                        }
                        removeTokenAsync(uid, tok, null);
                    }
                }).start();
            }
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
            /* اللي هو فيه مش محتاج يعرف اسم التاني على الزرار */
            String text = o == null ? "إضافة حساب تاني" : "تبديل الحسابات";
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

    /* رقم الحساب للعرض في الشيت. السلوتات القديمة مفيهاش الرقم، فبنرجع للـhandle،
       ولو مفيش ولا ده بنرجع فاضي من غير ما نقع */
    static String phoneOf(JSONObject profile) {
        try {
            if (profile == null) {
                return "";
            }
            String p = profile.optString("phone", "");
            if (p.length() > 0) {
                return p;
            }
            p = profile.optString("phoneNumber", "");
            if (p.length() > 0) {
                return p;
            }
            String u = profile.optString("username", "");
            if (u.length() > 0) {
                return u.startsWith("@") ? u : "@" + u;
            }
        } catch (Throwable t) {
        }
        return "";
    }

    /* السطر التاني في الشيت: اسم المستخدم @، ولو مفيش نرجع للرقم */
    static String secondaryOfSlot(JSONObject o) {
        try {
            JSONObject p = o == null ? null : o.optJSONObject("profile");
            String u = p == null ? "" : p.optString("username", "");
            if (u.length() > 0) {
                return u.startsWith("@") ? u : "@" + u;
            }
        } catch (Throwable t) {
        }
        return phoneOfSlot(o);
    }

    static String phoneOfSlot(JSONObject o) {
        try {
            if (o == null) {
                return "";
            }
            String p = o.optString("phone", "");
            if (p.length() > 0) {
                return p;
            }
            return phoneOf(o.optJSONObject("profile"));
        } catch (Throwable t) {
            return "";
        }
    }

    static String photoOfSlot(JSONObject o) {
        try {
            JSONObject p = o == null ? null : o.optJSONObject("profile");
            return p == null ? "" : p.optString("photo", "");
        } catch (Throwable t) {
            return "";
        }
    }

    private static android.app.Dialog sheet;

    private static void closeSheet() {
        try {
            if (sheet != null) {
                sheet.dismiss();
            }
        } catch (Throwable t) {
        }
        sheet = null;
    }

    static void choose(final Activity act) {
        try {
            final Store s = Store.Companion.get(act);
            final String me = s == null ? "" : s.getUid();
            final JSONObject o = other(act, me);

            android.app.Dialog d = new android.app.Dialog(act);
            d.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE);

            LinearLayout root = new LinearLayout(act);
            root.setOrientation(LinearLayout.VERTICAL);
            root.setPadding(dp(act, 12), dp(act, 8), dp(act, 12), dp(act, 18));
            android.graphics.drawable.GradientDrawable sheetBg = new android.graphics.drawable.GradientDrawable();
            sheetBg.setColor(0xff101c20);
            float r = dp(act, 15);
            sheetBg.setCornerRadii(new float[]{r, r, r, r, 0, 0, 0, 0});
            root.setBackground(sheetBg);

            View grab = new View(act);
            android.graphics.drawable.GradientDrawable gb = new android.graphics.drawable.GradientDrawable();
            gb.setColor(0x33ffffff);
            gb.setCornerRadius(dp(act, 2));
            grab.setBackground(gb);
            LinearLayout.LayoutParams glp = new LinearLayout.LayoutParams(dp(act, 34), dp(act, 4));
            glp.gravity = android.view.Gravity.CENTER_HORIZONTAL;
            glp.bottomMargin = dp(act, 12);
            root.addView(grab, glp);

            LinearLayout box = new LinearLayout(act);
            box.setOrientation(LinearLayout.VERTICAL);
            /* زي المرجع: مفيش إطار، والفرق عن الشيت في التعبئة بس */
            android.graphics.drawable.GradientDrawable boxBg = new android.graphics.drawable.GradientDrawable();
            boxBg.setColor(0x33000000);
            boxBg.setCornerRadius(dp(act, 13));
            box.setBackground(boxBg);

            /* ترتيب الصفوف ثابت زي ما هي محفوظة: اللي بيتغير هو علامة الصح بس */
            ensureLiveSlot(act);
            String liveUid = s == null ? "" : s.getUid();
            boolean firstRow = true;
            for (int i = 0; i < 2; i++) {
                final JSONObject rowJson = slot(act, i);
                if (rowJson == null) {
                    continue;
                }
                if (!firstRow) {
                    box.addView(divider(act), dividerParams(act));
                }
                boolean isLive = liveUid != null && liveUid.length() > 0
                        && liveUid.equals(rowJson.optString("uid", ""));
                box.addView(accountRow(act, rowJson, isLive, isLive ? null : new View.OnClickListener() {
                    public void onClick(View v) {
                        swap(act, s, rowJson);
                    }
                }), rowParams(act));
                firstRow = false;
            }
            /* حسابين خلاص: صف الإضافة بيتشال من الشيت، مفيش صف مقفول ولا شرح */
            boolean roomForMore = slot(act, 0) == null || slot(act, 1) == null;
            if (roomForMore) {
                if (!firstRow) {
                    box.addView(divider(act), dividerParams(act));
                }
                box.addView(addRow(act, new View.OnClickListener() {
                    public void onClick(View v) {
                        addSecond(act, s);
                    }
                }), rowParams(act));
            }

            root.addView(box, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));

            d.setContentView(root);
            android.view.Window w = d.getWindow();
            if (w != null) {
                w.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(0));
                w.setGravity(android.view.Gravity.BOTTOM);
                w.setLayout(android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                        android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
            }
            d.show();
            sheet = d;
        } catch (Throwable t) {
            toast(act, "مش قادر يفتح الحسابات");
        }
    }

    private static LinearLayout.LayoutParams rowParams(Context c) {
        /* زي المرجع: الصفوف أعلى من كده بكتير */
        /* الحجم النهائي على الجهاز: صف ٧٦dp عشان الشيت ما يبقاش صغير */
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(c, 76));
        return p;
    }

    private static LinearLayout.LayoutParams dividerParams(Context c) {
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Math.max(1, dp(c, 1)));
        p.leftMargin = dp(c, 12);
        p.rightMargin = dp(c, 12);
        return p;
    }

    private static View divider(Context c) {
        View v = new View(c);
        /* الفاصل في المرجع يكاد ما يتشافش */
        v.setBackgroundColor(0x0dffffff);
        return v;
    }

    private static View accountRow(final Activity act, final JSONObject o, boolean active,
                                   View.OnClickListener click) {
        boolean live = false;
        try {
            Store st = Store.Companion.get(act);
            live = st != null && o != null && st.getUid() != null && st.getUid().equals(o.optString("uid", ""));
        } catch (Throwable t) {
        }
        if (live) {
            /* الحساب اللي هو فيه خلاص: الضغط بيقفل الشيت وبس — مفيش تجديد ولا تبديل ولا رسالة */
            click = new View.OnClickListener() {
                public void onClick(View v) {
                    closeSheet();
                }
            };
            active = true;
        }
        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(android.view.Gravity.CENTER_VERTICAL);
        /* الشيت عربي دايماً: الاتجاه مثبت عشان ترتيب الصف ما يتوقفش على لغة الجهاز.
           في RTL أول عنصر بيقعد على اليمين: الأفاتار يمين، النص جنبه، الصح على الشمال */
        row.setLayoutDirection(android.view.View.LAYOUT_DIRECTION_RTL);
        row.setPaddingRelative(dp(act, 10), 0, dp(act, 15), 0);
        row.setClickable(true);
        if (click != null) {
            row.setOnClickListener(click);
        }
        LinearLayout texts = new LinearLayout(act);
        texts.setOrientation(LinearLayout.VERTICAL);
        /* النص ملزوق في الأفاتار: البلوك كله على اليمين بفاصل صغير، والفراغ على الشمال */
        texts.setGravity(android.view.Gravity.RIGHT);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0,
                LinearLayout.LayoutParams.WRAP_CONTENT, 1f);
        tlp.leftMargin = 0;
        tlp.rightMargin = dp(act, 10);

        TextView name = new TextView(act);
        name.setText(nameOf(o));
        name.setTextSize(17f);
        name.setTypeface(null, android.graphics.Typeface.BOLD);
        name.setTextColor(0xffe8f3ef);
        name.setSingleLine(true);
        name.setEllipsize(android.text.TextUtils.TruncateAt.END);
        name.setGravity(android.view.Gravity.RIGHT);

        TextView sub = new TextView(act);
        String ph = secondaryOfSlot(o);
        /* الرقم بيتعرض في isolate LTR: من غيرها الـ+ والأرقام بيتقلبوا في سياق RTL
           فيقرأ "17767147 12 20+" وده رقم غلط */
        sub.setText(ph.length() > 0 ? "\u2066" + ph + "\u2069" : "");
        sub.setTextSize(14f);
        sub.setTextColor(0xff8aa39c);
        sub.setSingleLine(true);
        sub.setEllipsize(android.text.TextUtils.TruncateAt.END);
        sub.setGravity(android.view.Gravity.RIGHT);
        sub.setVisibility(ph.length() > 0 ? View.VISIBLE : View.GONE);

        texts.addView(name);
        texts.addView(sub);
        /* الأفاتار ٣٦dp والصح ١٨dp من المرجع */
        row.addView(avatar(act, photoOfSlot(o), nameOf(o)), new LinearLayout.LayoutParams(dp(act, 48), dp(act, 48)));
        row.addView(texts, tlp);
        row.addView(checkCircle(act, active), new LinearLayout.LayoutParams(dp(act, 20), dp(act, 20)));

        if (!active) {
            row.setOnLongClickListener(new View.OnLongClickListener() {
                public boolean onLongClick(View v) {
                    confirmRemove(act, o);
                    return true;
                }
            });
        }
        return row;
    }

    private static View avatar(final Context c, final String url, final String name) {
        /* الأفاتار بيتحمّل بره الـUI thread: لو الصورة مش في الكاش، التحميل على
           الـmain thread بيرمي NetworkOnMainThread. الأول بنحط دايرة بالحرف */
        final ImageView iv = new ImageView(c);
        android.graphics.drawable.GradientDrawable g = new android.graphics.drawable.GradientDrawable();
        g.setShape(android.graphics.drawable.GradientDrawable.OVAL);
        g.setColor(0xff20363c);
        iv.setBackground(g);
        iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
        if (name != null && name.length() > 0) {
            try {
                android.graphics.Bitmap letter = android.graphics.Bitmap.createBitmap(
                        dp(c, 44), dp(c, 44), android.graphics.Bitmap.Config.ARGB_8888);
                android.graphics.Canvas cv = new android.graphics.Canvas(letter);
                android.graphics.Paint pt = new android.graphics.Paint();
                pt.setAntiAlias(true);
                pt.setColor(0xffffffff);
                pt.setTextSize(dp(c, 17));
                pt.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
                pt.setTextAlign(android.graphics.Paint.Align.CENTER);
                cv.drawText(name.substring(0, 1), letter.getWidth() / 2f,
                        letter.getHeight() / 2f - (pt.descent() + pt.ascent()) / 2f, pt);
                iv.setImageBitmap(letter);
            } catch (Throwable t) {
            }
        }
        if (url != null && url.length() > 0) {
            new Thread(new Runnable() {
                public void run() {
                    try {
                        final android.graphics.Bitmap b = Avatars.INSTANCE.build(c, url, name);
                        if (b != null && c instanceof Activity) {
                            ((Activity) c).runOnUiThread(new Runnable() {
                                public void run() {
                                    try {
                                        iv.setImageBitmap(b);
                                    } catch (Throwable t) {
                                    }
                                }
                            });
                        }
                    } catch (Throwable t) {
                    }
                }
            }).start();
        }
        return iv;
    }

    private static View checkCircle(Context c, boolean active) {
        TextView t = new TextView(c);
        t.setText(active ? "\u2713" : "");
        t.setTextSize(13f);
        t.setTypeface(null, android.graphics.Typeface.BOLD);
        t.setTextColor(0xffffffff);
        t.setGravity(android.view.Gravity.CENTER);
        android.graphics.drawable.GradientDrawable g = new android.graphics.drawable.GradientDrawable();
        g.setShape(android.graphics.drawable.GradientDrawable.OVAL);
        if (active) {
            g.setColor(0xff18cf79);
        } else {
            g.setColor(0x00000000);
        }
        t.setBackground(g);
        return t;
    }

    private static View addRow(final Activity act, View.OnClickListener click) {
        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(android.view.Gravity.CENTER_VERTICAL);
        row.setLayoutDirection(android.view.View.LAYOUT_DIRECTION_RTL);
        row.setPaddingRelative(dp(act, 10), 0, dp(act, 15), 0);
        row.setClickable(true);
        row.setOnClickListener(click);

        TextView plus = new TextView(act);
        plus.setText("+");
        plus.setTextSize(20f);
        plus.setTypeface(null, android.graphics.Typeface.BOLD);
        plus.setTextColor(0xff18cf79);
        plus.setGravity(android.view.Gravity.CENTER);
        android.graphics.drawable.GradientDrawable g = new android.graphics.drawable.GradientDrawable();
        g.setShape(android.graphics.drawable.GradientDrawable.OVAL);
        g.setColor(0xff20363c);
        plus.setBackground(g);
        row.addView(plus, new LinearLayout.LayoutParams(dp(act, 48), dp(act, 48)));

        TextView label = new TextView(act);
        label.setText("إضافة حساب تاني");
        label.setTextSize(15f);
        label.setTypeface(null, android.graphics.Typeface.BOLD);
        label.setTextColor(0xff18cf79);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.rightMargin = dp(act, 10);
        row.addView(label, lp);
        return row;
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
        /* ذاكرة القايمة الساكنة بتتمسح هنا كمان: الحساب الجديد ما يبذرش صفوف القديم */
        Rows.clearMem();
        toast(act, "الحساب اتحفظ. سجّل دخول الحساب التاني");
        Flow.INSTANCE.toLogin(act);
    }

    /* الحساب اللي داخل بيه لازم يكون له سلوت. من غيره التبديل بيكتب فوق سلوت
       الحساب المحفوظ وبعدها يمسحه، فالحسابين يضيعوا */
    static void ensureLiveSlot(Activity act) {
        try {
            Store s = Store.Companion.get(act);
            if (s == null || !s.signedIn()) {
                return;
            }
            String uid = s.getUid();
            if (uid == null || uid.length() == 0 || slotOf(act, uid) >= 0) {
                return;
            }
            JSONObject cur = capture(s);
            if (cur == null) {
                return;
            }
            for (int i = 0; i < 2; i++) {
                if (slot(act, i) == null) {
                    putSlot(act, i, cur);
                    return;
                }
            }
        } catch (Throwable t) {
        }
    }


    /** بعد التبديل: بنطبع الuid وهل قراءة واحدة بتنجح بالتوكن الجديد */
    static void probe(final Activity act, final String uid) {
        try {
            new Thread(new Runnable() {
                public void run() {
                    String token = "";
                    boolean signedIn = false;
                    try {
                        Store s = Store.Companion.get(act);
                        token = s.token();
                        signedIn = s.signedIn();
                    } catch (Throwable t) {
                    }
                    boolean ok = false;
                    String why = "";
                    try {
                        String body = Rtdb.INSTANCE.get("users/" + uid + "/name", token, "");
                        ok = body != null && body.length() > 0;
                    } catch (Throwable t) {
                        why = " " + t.getClass().getSimpleName();
                    }
                    final String msg = "uid=" + (uid.length() > 0 ? uid.substring(0, Math.min(6, uid.length())) : "-")
                            + " · داخل=" + (signedIn ? "أيوه" : "لأ")
                            + " · توكن=" + (token.length() > 0 ? "موجود" : "فاضي")
                            + " · قراءة=" + (ok ? "تمام" : "فشلت") + why;
                    try {
                        act.runOnUiThread(new Runnable() {
                            public void run() {
                                try {
                                    UiKt.toast(act, msg);
                                } catch (Throwable t) {
                                }
                            }
                        });
                    } catch (Throwable t) {
                    }
                }
            }).start();
        } catch (Throwable t) {
        }
    }

    private static void swap(final Activity act, final Store s, final JSONObject target) {
        try {
            if (s != null && target != null && s.getUid() != null
                    && s.getUid().equals(target.optString("uid", ""))) {
                closeSheet();
                return;
            }
        } catch (Throwable t) {
        }
        ensureLiveSlot(act);
        final JSONObject cur = capture(s);
        if (cur == null) {
            toast(act, s != null && s.signedIn() ? "مش قادر أقرا جلسة الحساب دلوقتي. جرّب تاني"
                    : "مفيش حساب داخل بيه دلوقتي");
            return;
        }
        final int from = slotOf(act, cur.optString("uid", ""));
        final int to = slotOf(act, target.optString("uid", ""));
        /* مفيش سلوت للحسابين: بنرفض بدل ما نكتب فوق حساب محفوظ */
        if (from < 0 || to < 0 || from == to) {
            toast(act, "الحساب ده مش محفوظ في مكانه. افتح الشيت وجرّب تاني");
            return;
        }
        /* التجديد HTTP: بيتعمل على thread، والنتيجة بترجع للواجهة */
        new Thread(new Runnable() {
            public void run() {
                Fb.Sess sess;
                try {
                    sess = Fb.INSTANCE.refresh(target.optString("refreshToken", ""));
                } catch (Throwable t) {
                    sess = null;
                }
                final Fb.Sess use = sess;
                act.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            if (use == null) {
                                toast(act, "الحساب ده محتاج تسجيل دخول تاني");
                                return;
                            }
                            /* الجلسة الجديدة الأول: أي قراءة بعد كده بتيجي بتوكن الحساب الجديد */
                            Switching.start();
                            /* ذاكرة القايمة الساكنة بتتمسح قبل أي قراءة: الأكتيفيتي الجديد
                               ما يبذرش صفوف الحساب القديم ويقراش شاتاته بالتوكن الجديد */
                            Rows.clearMem();
                            s.save(use);
                            /* دليل التبديل: الuid اللي الجلسة بقت عليه، وهل قراءة واحدة بتنجح بعده */
                            probe(act, target.optString("uid", ""));
                            /* كاش الحساب الجديد قبل الـrecreate: أول frame فيه صفوفه */
                            Rows.preload(act, target.optString("uid", ""));
                            store(act).edit().putString(ACTIVE, target.optString("uid", "")).apply();
                            moveState(act, cur.optString("uid", ""), target.optString("uid", ""));
                            putSlot(act, from, cur);
                            putSlot(act, to, null);
                            registerToken(act, target.optString("uid", ""), use.getIdToken());
                            closeSheet();
                            restart(act);
                        } catch (Throwable t) {
                        }
                    }
                });
            }
        }).start();
    }

    private static void remove(final Activity act, Store s, JSONObject o) {
        final String uid = o.optString("uid", "");
        final int idx = slotOf(act, uid);
        final String storedTok = o.optString("idToken", "");
        final String refreshTok = o.optString("refreshToken", "");
        if (uid.length() == 0 || (s != null && uid.equals(s.getUid()))) {
            /* الحساب الشغال بيتشال من تسجيل الخروج مش من هنا */
            closeSheet();
            return;
        }
        /* السلوت بيفضل مشغول لحد ما المسح يخلص: كده مفيش إعادة إضافة في نص الطريق
           تقع تحتها DELETE متأخرة تمسح التوكن الجديد */
        removeTokenWithRefresh(uid, storedTok, refreshTok, new TokenDone() {
            public void done(final boolean ok) {
                try {
                    act.runOnUiThread(new Runnable() {
                        public void run() {
                            try {
                                if (idx >= 0) {
                                    putSlot(act, idx, null);
                                }
                                dropAccountFiles(act, uid);
                                closeSheet();
                                toast(act, ok ? "اتشال الحساب التاني"
                                        : "اتشال من الموبايل، بس الإشعارات ممكن تفضل توصل لحد ما تسجّل دخول وتخرج تاني");
                            } catch (Throwable t) {
                            }
                        }
                    });
                } catch (Throwable t) {
                }
            }
        });
    }

    private static void confirmRemove(final Activity act, final JSONObject o) {
        try {
            android.app.AlertDialog.Builder b = new android.app.AlertDialog.Builder(act);
            b.setTitle("شيل " + nameOf(o) + "؟");
            b.setMessage("الحساب هيتشال من الموبايل، وهيتوقف إنه يوصله إشعار. تقدر تضيفه تاني بتسجيل الدخول.");
            b.setPositiveButton("شيل", new DialogInterface.OnClickListener() {
                public void onClick(DialogInterface d, int w) {
                    Store s = Store.Companion.get(act);
                    remove(act, s, o);
                }
            });
            b.setNegativeButton("إلغاء", null);
            b.show();
        } catch (Throwable t) {
        }
    }

    private static int dp(Context c, int v) {
        try {
            return (int) (v * c.getResources().getDisplayMetrics().density + 0.5f);
        } catch (Throwable t) {
            return v;
        }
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
