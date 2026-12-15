package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.graphics.Typeface;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

/**
 * صفوف الحسابات المرتبطة: الاسم، الحساب بين قوسين، أيقونة الخدمة، وعلامة صح خضرا في الآخر.
 * الصف الأصلي TextView واحد، فبنستبدله بصف فيه الأربعة بالترتيب من اليمين للشمال.
 */
public final class LinkedRows {

    private static volatile String email = "";
    private static volatile String ghLogin = "";
    private static boolean fetching;
    private static TextView googleText;
    private static TextView googleValue;
    private static TextView githubValue;
    private static TextView githubText;

    private LinkedRows() {
    }

    private static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    private static int res(Context c, String name, String type) {
        try {
            return c.getResources().getIdentifier(name, type, c.getPackageName());
        } catch (Throwable t) {
            return 0;
        }
    }

    private static JSONObject profile(Context c) {
        try {
            Store s = Store.Companion.get(c);
            JSONObject p = s == null ? null : s.profile();
            return p == null ? new JSONObject() : p;
        } catch (Throwable t) {
            return new JSONObject();
        }
    }

    private static final String PREFS = "cloverchat_linked";

    /** القيمة اللي اتحفظت آخر مرة على الجهاز: دي مش بتفشل أبداً */
    private static String lastUid = "";

    /** تبديل الحساب بيمسح أي قيمة قديمة من الذاكرة، مش بس من التخزين */
    public static void reset() {
        email = "";
        ghLogin = "";
        phone = "";
        authKnown = false;
        googleLinked = false;
        githubLinked = false;
        tgKnown = false;
        tgLinked = false;
        freshToken = null;
        fetching = false;
        tries = 0;
        googleText = null;
        githubText = null;
        googleValue = null;
        githubValue = null;
    }

    private static String uidOf(Context c) {
        try {
            Store s = Store.Companion.get(c);
            String u = s == null ? null : s.getUid();
            return u == null ? "" : u;
        } catch (Throwable t) {
            return "";
        }
    }

    /** الخروج بيمسح القيم المحفوظة للحساب اللي بيخرج */
    public static void forget(Context c) {
        try {
            String uid = uidOf(c);
            android.content.SharedPreferences.Editor e =
                    c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit();
            if (uid.length() > 0) {
                e.remove("email:" + uid).remove("gh:" + uid);
            }
            e.remove("email").remove("gh");
            e.apply();
        } catch (Throwable t) {
        }
        reset();
    }

    private static String keyOf(Context c, String base) {
        try {
            Store s = Store.Companion.get(c);
            String uid = s == null ? "" : s.getUid();
            return uid == null || uid.length() == 0 ? base : base + ":" + uid;
        } catch (Throwable t) {
            return base;
        }
    }

    private static String stored(Context c, String key) {
        try {
            return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getString(keyOf(c, key), "");
        } catch (Throwable t) {
            return "";
        }
    }

    private static void remember(Context c, String key, String value) {
        try {
            if (value != null && value.length() > 0) {
                c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putString(keyOf(c, key), value).apply();
            }
        } catch (Throwable t) {
        }
    }

    private static String paren(String value) {
        String v = value == null ? "" : value.trim();
        return v.length() == 0 ? "" : " (\u2066" + v + "\u2069)";
    }

    private static String phoneOf(String label) {
        try {
            int i = label.indexOf('+');
            if (i < 0) {
                return "";
            }
            StringBuilder sb = new StringBuilder();
            for (int k = i; k < label.length(); k++) {
                char ch = label.charAt(k);
                if (ch == '+' || (ch >= '0' && ch <= '9') || ch == ' ') {
                    sb.append(ch);
                } else {
                    break;
                }
            }
            return sb.toString().trim();
        } catch (Throwable t) {
            return "";
        }
    }

    /** قراءة ملف المستخدم مرة واحدة في الخلفية لو الإيميل أو اسم جيت هب مش موجودين محلياً */
    private static int tries;

    private static void fetchOnce(final Activity act) {
        if (fetching) {
            return;
        }
        fetching = true;
        try {
            final Store s = Store.Companion.get(act);
            if (s == null || s.getUid() == null || s.getUid().length() == 0) {
                fetching = false;
                return;
            }
            final String uid = s.getUid();
            final String token = s.getIdToken();
            new Thread(new Runnable() {
                public void run() {
                    boolean got = false;
                    /* 1) مستند المستخدم من Fs، وده نفس المصدر اللي شاشة الملف بتقرا منه */
                    try {
                        JSONObject o = Fs.INSTANCE.profile(uid, token);
                        got = take(o, act);
                    } catch (Throwable t) {
                    }
                    /* 2) نسخة الريلتايم لو المستند مكنش فيه الحقول */
                    if (!got) {
                        try {
                            JSONObject o = Rtdb.INSTANCE.getObject("users/" + uid, token, null);
                            got = take(o, act);
                        } catch (Throwable t) {
                        }
                    }
                    fetching = false;
                    apply();
                    /* التوكن ممكن ميكونش جاهز أول ما الشاشة تفتح، فبنعيد بدل ما الصف يفضل من غير قيمة */
                    if (!got && tries < 4) {
                        tries++;
                        try {
                            act.runOnUiThread(new Runnable() {
                                public void run() {
                                    new android.os.Handler(android.os.Looper.getMainLooper())
                                            .postDelayed(new Runnable() {
                                                public void run() {
                                                    fetchOnce(act);
                                                }
                                            }, 1500L);
                                }
                            });
                        } catch (Throwable t) {
                        }
                    }
                }
            }).start();
        } catch (Throwable t) {
        }
    }


    /* القسم مفتوح: بنعيد بناء صفوفه بعد ما السيرفر يرد */
    private static LinearLayout hostRef;
    private static boolean refilling;
    private static boolean syncing;

    /* حالة الربط من Auth، والقيم اللي بتتعرض */
    private static volatile boolean authKnown;
    private static volatile boolean googleLinked;
    private static volatile boolean githubLinked;
    private static volatile boolean tgKnown;
    private static volatile boolean tgLinked;
    private static volatile String phone = "";
    private static volatile String freshToken;

    private static final String LOOKUP =
            "https://identitytoolkit.googleapis.com/v1/accounts:lookup?key=";
    private static final String API_KEY = "AIzaSyABGafeXJFbW3ARrU6MJ7MNhsfj4ML-k-Y";

    /**
     * لما القسم يفتح: Auth هو الحقيقة لحالة الربط (providerUserInfo)،
     * والمستند fallback للعرض بس - حقلاً بحقل: فايرستور وبعده الريلتايم للحقل الناقص.
     * والتليجرام من الباك-إند (/phone/me).
     * أي فشل شبكة بيسيب اللي متخزّن زي ما هو: الفشل مش إلغاء ربط.
     */
    private static void sync(final Activity act) {
        if (syncing || act == null) {
            return;
        }
        syncing = true;
        try {
            final Store s = Store.Companion.get(act);
            final String uid = s == null || s.getUid() == null ? "" : s.getUid();
            if (uid.length() == 0) {
                syncing = false;
                retry(act);
                return;
            }
            /* التوكن بيتجاب في الخلفية: Store.token() بيجدده لو منتهي، ومينفعش يتنادى على الـmain */
            new Thread(new Runnable() {
                public void run() {
                    String token = "";
                    try {
                        token = s == null || s.token() == null ? "" : s.token();
                    } catch (Throwable t) {
                        token = "";
                    }
                    if (token == null || token.length() == 0) {
                        syncing = false;
                        retry(act);
                        return;
                    }
                    final String tok = token;
                    /* التلات قراءات بتبدأ مع بعض: كل صف بيتحط أول ما مصدره يرد، مش بعد التلاتة */
                    final java.util.concurrent.atomic.AtomicInteger left =
                            new java.util.concurrent.atomic.AtomicInteger(3);
                    final java.util.concurrent.atomic.AtomicBoolean anyOk =
                            new java.util.concurrent.atomic.AtomicBoolean(false);
                    final Runnable finish = new Runnable() {
                        public void run() {
                            if (left.decrementAndGet() == 0) {
                                syncing = false;
                                if (!anyOk.get()) {
                                    retry(act);
                                }
                            }
                        }
                    };

                    /* (1) التليجرام: أسرع مصدر، وبيبدأ الأول */
                    new Thread(new Runnable() {
                        public void run() {
                            try {
                                JSONObject body = new JSONObject();
                                body.put("idToken", tok);
                                JSONObject r = Worker.INSTANCE.post("/phone/me", body);
                                if (r != null) {
                                    anyOk.set(true);
                                    String ph = r.optString("phone", "");
                                    tgKnown = true;
                                    tgLinked = ph.length() > 0;
                                    if (phoneTruth(act, ph)) {
                                        refillUi(act);
                                    }
                                }
                            } catch (Throwable t) {
                            }
                            finish.run();
                        }
                    }).start();

                    /* (2) Auth: حالة الربط */
                    new Thread(new Runnable() {
                        public void run() {
                            try {
                                JSONObject r = authLookup(act, s, tok);
                                JSONArray users = r == null ? null : r.optJSONArray("users");
                                if (users != null && users.length() > 0) {
                                    anyOk.set(true);
                                    JSONObject u = users.getJSONObject(0);
                                    JSONArray pi = u.optJSONArray("providerUserInfo");
                                    boolean gl = false;
                                    boolean gh = false;
                                    String e = "";
                                    String g = "";
                                    if (pi != null) {
                                        for (int i = 0; i < pi.length(); i++) {
                                            JSONObject pv = pi.getJSONObject(i);
                                            String id = pv.optString("providerId", "");
                                            if ("google.com".equals(id)) {
                                                gl = true;
                                                String mail = pv.optString("email", "");
                                                if (mail.length() == 0) {
                                                    mail = u.optString("email", "");
                                                }
                                                if (mail.length() > 0) {
                                                    e = mail;
                                                }
                                            } else if ("github.com".equals(id)) {
                                                gh = true;
                                                String login = pv.optString("displayName", "");
                                                if (login.length() == 0) {
                                                    login = pv.optString("screenName", "");
                                                }
                                                if (login.length() > 0) {
                                                    g = login;
                                                }
                                            }
                                        }
                                    }
                                    googleLinked = gl;
                                    githubLinked = gh;
                                    authKnown = true;
                                    boolean changed = truth(act, "email", e, true, !gl);
                                    changed |= truth(act, "gh", g, false, !gh);
                                    if (changed) {
                                        refillUi(act);
                                    }
                                }
                            } catch (Throwable t) {
                            }
                            finish.run();
                        }
                    }).start();

                    /* (3) المستند: للعرض بس، وبيحط اللي ناقص من غير ما يمسح حاجة Auth أكدها */
                    new Thread(new Runnable() {
                        public void run() {
                            try {
                                JSONObject d = docFields(uid, tok);
                                if (d != null) {
                                    anyOk.set(true);
                                    boolean changed = false;
                                    if (email.length() == 0) {
                                        changed |= truth(act, "email", d.optString("email", ""), true,
                                                !authKnown || !googleLinked);
                                    }
                                    if (ghLogin.length() == 0) {
                                        changed |= truth(act, "gh", d.optString("ghLogin", ""), false,
                                                !authKnown || !githubLinked);
                                    }
                                    if (changed) {
                                        refillUi(act);
                                    }
                                }
                            } catch (Throwable t) {
                            }
                            finish.run();
                        }
                    }).start();
                }
            }).start();
        } catch (Throwable t) {
            syncing = false;
        }
    }

    /** إعادة بناء القسم على الـmain بعد ما مصدر يرد */
    private static void refillUi(final Activity act) {
        try {
            act.runOnUiThread(new Runnable() {
                public void run() {
                    refill(act);
                }
            });
        } catch (Throwable t) {
        }
    }

    /** accounts:lookup بالتوكن المخزّن، ولو رفضه بنجدده مرة واحدة ونعيد */
    private static JSONObject authLookup(final Activity act, final Store s, String token) {
        String key = API_KEY;
        try {
            int id = act.getResources().getIdentifier("google_api_key", "string", act.getPackageName());
            if (id != 0) {
                String k = act.getString(id);
                if (k != null && k.length() > 0) {
                    key = k;
                }
            }
        } catch (Throwable t) {
        }
        try {
            JSONObject b = new JSONObject();
            b.put("idToken", token);
            return postJson(LOOKUP + key, b.toString());
        } catch (Throwable t) {
            try {
                String rt = s == null ? null : s.getRefreshToken();
                if (rt == null || rt.length() == 0) {
                    return null;
                }
                Fb.Sess sess = Fb.INSTANCE.refresh(rt);
                if (sess == null) {
                    return null;
                }
                String fresh = sess.getIdToken();
                if (fresh == null || fresh.length() == 0) {
                    return null;
                }
                freshToken = fresh;
                try {
                    s.save(sess);
                } catch (Throwable t2) {
                }
                JSONObject b2 = new JSONObject();
                b2.put("idToken", fresh);
                return postJson(LOOKUP + key, b2.toString());
            } catch (Throwable t3) {
                return null;
            }
        }
    }

    /** المستند حقلاً بحقل: فايرستور الأول، والريلتايم بس للحقل اللي مش موجود */
    private static JSONObject docFields(String uid, String token) {
        JSONObject fs = null;
        try {
            fs = Fs.INSTANCE.getDoc("users/" + uid, token);
        } catch (Throwable t) {
            fs = null;
        }
        JSONObject rt = null;
        JSONObject out = new JSONObject();
        String[] keys = {"email", "ghLogin"};
        for (int i = 0; i < keys.length; i++) {
            String k = keys[i];
            String v = fs == null ? "" : fs.optString(k, "");
            if (v.length() == 0) {
                if (rt == null) {
                    try {
                        rt = Rtdb.INSTANCE.getObject("users/" + uid, token, null);
                    } catch (Throwable t) {
                        rt = new JSONObject();
                    }
                }
                v = rt == null ? "" : rt.optString(k, "");
            }
            try {
                out.put(k, v);
            } catch (Throwable t) {
            }
        }
        if (fs == null && rt == null) {
            return null;
        }
        return out;
    }

    private static JSONObject postJson(String url, String body) throws Exception {
        java.net.HttpURLConnection c =
                (java.net.HttpURLConnection) new java.net.URL(url).openConnection();
        try {
            c.setRequestMethod("POST");
            c.setConnectTimeout(12000);
            c.setReadTimeout(12000);
            c.setDoOutput(true);
            c.setRequestProperty("Content-Type", "application/json; charset=utf-8");
            c.getOutputStream().write(body.getBytes("UTF-8"));
            int code = c.getResponseCode();
            String text = readAll(code >= 400 ? c.getErrorStream() : c.getInputStream());
            if (code < 200 || code >= 300) {
                throw new Exception("HTTP " + code + " " + text);
            }
            return new JSONObject(text);
        } finally {
            try {
                c.disconnect();
            } catch (Throwable t) {
            }
        }
    }

    private static String readAll(java.io.InputStream in) throws Exception {
        if (in == null) {
            return "";
        }
        java.io.ByteArrayOutputStream bo = new java.io.ByteArrayOutputStream();
        byte[] buf = new byte[4096];
        int n;
        while ((n = in.read(buf)) > 0) {
            bo.write(buf, 0, n);
        }
        try {
            in.close();
        } catch (Throwable t) {
        }
        return new String(bo.toByteArray(), "UTF-8");
    }

    /** قيمة من السيرفر: موجودة تتحفظ، ومش موجودة تتشال - بس لما القراءة نجحت */
    private static boolean truth(Context c, String key, String value, boolean isEmail, boolean allowClear) {
        try {
            String v = value == null ? "" : value.trim();
            if (v.length() == 0 && !allowClear) {
                return false;
            }
            String now = isEmail ? email : ghLogin;
            if (isEmail) {
                email = v;
            } else {
                ghLogin = v;
            }
            if (v.length() > 0) {
                remember(c, key, v);
            } else {
                clearPref(c, key);
            }
            boolean changed = !v.equals(now == null ? "" : now);
            Store s = Store.Companion.get(c);
            if (s != null) {
                JSONObject p = s.profile();
                JSONObject q = p == null ? new JSONObject() : new JSONObject(p.toString());
                String field = isEmail ? "email" : "ghLogin";
                if (v.length() > 0) {
                    q.put(field, v);
                } else {
                    q.remove(field);
                }
                if (p == null || !q.toString().equals(p.toString())) {
                    s.saveProfile(q);
                    changed = true;
                }
            }
            return changed;
        } catch (Throwable t) {
            return false;
        }
    }

    /** رقم التليجرام من الباك-إند: موجود يتحفظ، وفاضي معناها مش مربوط */
    private static boolean phoneTruth(Context c, String value) {
        try {
            String v = value == null ? "" : value.trim();
            Store s = Store.Companion.get(c);
            if (s == null) {
                return false;
            }
            String now = s.cachedPhone() == null ? "" : s.cachedPhone();
            if (v.equals(now) && v.equals(phone)) {
                return false;
            }
            phone = v;
            s.savePhone(v);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private static void clearPref(Context c, String key) {
        try {
            c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().remove(keyOf(c, key)).apply();
        } catch (Throwable t) {
        }
    }

    /** توكن مش جاهز أول ما الشاشة تفتح: بنعيد بدل ما الصفوف تفضل على القديم */
    private static void retry(final Activity act) {
        if (tries >= 4 || act == null) {
            return;
        }
        tries++;
        try {
            act.runOnUiThread(new Runnable() {
                public void run() {
                    new android.os.Handler(android.os.Looper.getMainLooper()).postDelayed(new Runnable() {
                        public void run() {
                            sync(act);
                        }
                    }, 1500L);
                }
            });
        } catch (Throwable t) {
        }
    }

    private static void refill(Activity act) {
        LinearLayout host = hostRef;
        if (host == null) {
            apply();
            return;
        }
        refilling = true;
        try {
            fill(act, host);
        } catch (Throwable t) {
        } finally {
            refilling = false;
        }
    }

    /** الصفوف التلاتة في شاشة الإعدادات، بنفس الشكل والشرائح والناڤذ بتاعة الملف الشخصي */
    public static void fill(final Activity act, final LinearLayout host) {
        if (act == null || host == null) {
            return;
        }
        try {
            hostRef = host;
            host.removeAllViews();
            Store st = Store.Companion.get(act);
            JSONObject p = st == null ? null : st.profile();
            if (email.length() == 0) {
                email = p == null ? "" : p.optString("email", "");
            }
            if (email.length() == 0) {
                email = stored(act, "email");
            }
            if (ghLogin.length() == 0) {
                ghLogin = p == null ? "" : p.optString("ghLogin", "");
            }
            if (ghLogin.length() == 0) {
                ghLogin = stored(act, "gh");
            }
            if (phone.length() == 0) {
                phone = st == null || st.cachedPhone() == null ? "" : st.cachedPhone();
            }
            boolean gOn = authKnown ? googleLinked : email.length() > 0;
            boolean ghOn = authKnown ? githubLinked : ghLogin.length() > 0;
            boolean tgOn = tgKnown ? tgLinked : phone.length() > 0;
            addRow(act, host, gOn
                    ? "\u2705 Google \u2014 \u0645\u0631\u062a\u0628\u0637" : "\u0631\u0628\u0637 Google");
            addRow(act, host, ghOn
                    ? "\u2705 GitHub \u2014 \u0645\u0631\u062a\u0628\u0637" : "\u0631\u0628\u0637 GitHub");
            addRow(act, host, tgOn
                    ? "\u2705 \u062a\u0644\u062c\u0631\u0627\u0645 \u0627\u0644\u0645\u0631\u062a\u0628\u0637: " + phone
                    : "\u0631\u0628\u0637 Telegram");
            if (!refilling) {
                sync(act);
            }
        } catch (Throwable t) {
        }
    }

    private static void addRow(Activity act, LinearLayout host, String text) {
        TextView tv = new TextView(act);
        tv.setText(text);
        tv.setTextColor(0xffedf5f4);
        tv.setTextSize(13f);
        tv.setBackgroundResource(res(act, "card_glass", "drawable"));
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        p.bottomMargin = dp(act, 10);
        host.addView(tv, p);
        decorate(tv);
    }

    /** شيب إلغاء الربط اللي بيبان في آخر الصف */
    private static TextView makeChip(Context c, String desc, View.OnClickListener click) {
        TextView chip = new TextView(c);
        chip.setText("\u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u0631\u0628\u0637");
        chip.setTextSize(10f);
        chip.setSingleLine(true);
        chip.setGravity(Gravity.CENTER);
        chip.setTextColor(0xFF55E99D);
        try {
            chip.setTypeface(Faces.face(c, true));
        } catch (Throwable t) {
        }
        android.graphics.drawable.GradientDrawable g = new android.graphics.drawable.GradientDrawable();
        g.setColor(0x1A18CF79);
        g.setCornerRadius(dp(c, 24));
        g.setStroke(dp(c, 1), 0x6618CF79);
        chip.setBackground(g);
        chip.setPadding(dp(c, 6), dp(c, 3), dp(c, 6), dp(c, 3));
        chip.setClickable(true);
        chip.setFocusable(true);
        chip.setContentDescription(desc + " \u2014 \u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u0631\u0628\u0637");
        chip.setOnClickListener(click);
        return chip;
    }

    /** بيسحب الإيميل واسم جيت هب من أي مستند ويحفظهم على الجهاز */
    private static boolean take(JSONObject o, Context c) {
        if (o == null) {
            return false;
        }
        boolean got = false;
        try {
            String e = o.optString("email", "");
            String g = o.optString("ghLogin", "");
            if (e.length() > 0) {
                email = e;
                remember(c, "email", e);
                got = true;
            }
            if (g.length() > 0) {
                ghLogin = g;
                remember(c, "gh", g);
                got = true;
            }
        } catch (Throwable t) {
        }
        return got;
    }

    /** بيحط القيمة على صفوف الشاشة الحالية، ولو الصف اتغيّر مش بيبوظ حاجة */
    private static void apply() {
        try {
            if (googleText != null) {
                googleText.setText("Google");
            }
            if (githubText != null) {
                githubText.setText("GitHub");
            }
            if (googleValue != null) {
                googleValue.setText("(" + email + ")");
                googleValue.setVisibility(email.length() > 0 ? View.VISIBLE : View.GONE);
            }
            if (githubValue != null) {
                githubValue.setText("(" + ghLogin + ")");
                githubValue.setVisibility(ghLogin.length() > 0 ? View.VISIBLE : View.GONE);
            }
        } catch (Throwable t) {
        }
    }

    private static final String UNLINK_URL = "https://cloverchat-unlink.eldinalam91.workers.dev/";

    /** إلغاء ربط مزوّد: بيسأل الأول، وبيغيّر الصف بس لما السيرفر يقول تم فعلاً */
    private static void unlink(final Activity act, final String provider, final String name,
                               final LinearLayout box, final TextView label) {
        try {
            android.app.AlertDialog.Builder b = new android.app.AlertDialog.Builder(act);
            b.setMessage("متأكد إنك عايز تلغي ربط " + name + "؟");
            b.setNegativeButton("إلغاء", null);
            b.setPositiveButton("إلغاء الربط", new android.content.DialogInterface.OnClickListener() {
                public void onClick(android.content.DialogInterface d, int w) {
                    run(act, provider, name, box, label);
                }
            });
            Dlg.show(b);
        } catch (Throwable t) {
        }
    }

    /** إلغاء ربط تلجرام بنفس صيغة جوجل وجيت هب: باسم الحساب */
    private static void unlinkPhone(final Activity act, final String phone, final LinearLayout box,
                                    final TextView label) {
        try {
            android.app.AlertDialog.Builder b = new android.app.AlertDialog.Builder(act);
            b.setMessage("متأكد إنك عايز تلغي ربط Telegram؟");
            b.setNegativeButton("إلغاء", null);
            b.setPositiveButton("إلغاء الربط", new android.content.DialogInterface.OnClickListener() {
                public void onClick(android.content.DialogInterface d, int w) {
                    runPhone(act, label);
                }
            });
            Dlg.show(b);
        } catch (Throwable t) {
        }
    }

    private static void runPhone(final Activity act, final TextView label) {
        final Store s = Store.Companion.get(act);
        if (s == null) {
            return;
        }
        final String token = s.getIdToken();
        new Thread(new Runnable() {
            public void run() {
                boolean ok = false;
                try {
                    org.json.JSONObject body = new org.json.JSONObject();
                    body.put("idToken", token);
                    org.json.JSONObject r = Worker.INSTANCE.post("/phone/unlink", body);
                    ok = r != null;
                } catch (Throwable t) {
                }
                final boolean done = ok;
                try {
                    act.runOnUiThread(new Runnable() {
                        public void run() {
                            try {
                                if (done) {
                                    if (label != null) {
                                        label.setText("ربط Telegram");
                                    }
                                    UiKt.toast(act, "تم إلغاء ربط تلجرام");
                                } else {
                                    UiKt.toast(act, "تعذر إلغاء ربط الرقم");
                                }
                            } catch (Throwable t) {
                            }
                        }
                    });
                } catch (Throwable t) {
                }
            }
        }).start();
    }

    private static void run(final Activity act, final String provider, final String name,
                            final LinearLayout box, final TextView label) {
        final Store s = Store.Companion.get(act);
        if (s == null) {
            return;
        }
        final String token = s.getIdToken();
        new Thread(new Runnable() {
            public void run() {
                boolean ok = false;
                String err = "";
                try {
                    java.net.HttpURLConnection c = (java.net.HttpURLConnection)
                            new java.net.URL(UNLINK_URL).openConnection();
                    c.setRequestMethod("POST");
                    c.setConnectTimeout(15000);
                    c.setReadTimeout(15000);
                    c.setDoOutput(true);
                    c.setRequestProperty("content-type", "application/json");
                    c.setRequestProperty("authorization", "Bearer " + token);
                    c.setRequestProperty("user-agent", "CloverChat");
                    org.json.JSONObject body = new org.json.JSONObject();
                    body.put("provider", provider);
                    c.getOutputStream().write(body.toString().getBytes("UTF-8"));
                    int code = c.getResponseCode();
                    java.io.InputStream is = code >= 400 ? c.getErrorStream() : c.getInputStream();
                    String text = "";
                    if (is != null) {
                        java.io.ByteArrayOutputStream bo = new java.io.ByteArrayOutputStream();
                        byte[] buf = new byte[4096];
                        int n;
                        while ((n = is.read(buf)) > 0) {
                            bo.write(buf, 0, n);
                        }
                        is.close();
                        text = new String(bo.toByteArray(), "UTF-8");
                    }
                    c.disconnect();
                    if (code == 200 && text.length() > 0) {
                        org.json.JSONObject r = new org.json.JSONObject(text);
                        ok = r.optBoolean("ok", false);
                        org.json.JSONArray left = r.optJSONArray("providers");
                        if (left != null) {
                            for (int i = 0; i < left.length(); i++) {
                                if (provider.equals(left.optString(i))) {
                                    ok = false;
                                }
                            }
                        }
                    } else {
                        err = "HTTP " + code;
                    }
                } catch (Throwable t) {
                    err = String.valueOf(t.getMessage());
                }
                final boolean done = ok;
                final String why = err;
                try {
                    act.runOnUiThread(new Runnable() {
                        public void run() {
                            if (done) {
                                label.setText("ربط " + name);
                                try {
                                    if (box.getChildCount() > 2) {
                                        box.removeViewAt(2);
                                    }
                                } catch (Throwable t) {
                                }
                                UiKt.toast(act, "تم إلغاء ربط " + name);
                            } else {
                                UiKt.toast(act, "تعذر إلغاء ربط " + name + (why.length() > 0 ? " (" + why + ")" : ""));
                            }
                        }
                    });
                } catch (Throwable t) {
                }
            }
        }).start();
    }

    /** لو الفيو مش متحط في شاشة لأي سبب: الأيقونة والصح كـ compound drawables على النص نفسه */
    private static void inline(TextView v) {
        try {
            Context c = v.getContext();
            String text = String.valueOf(v.getText());
            boolean linked = text.contains("\u2705");
            int start = 0;
            int end = 0;
            if (text.contains("Google")) {
                start = res(c, "ic_google", "drawable");
                v.setText(linked ? "Google" + paren(email) : text);
            } else if (text.contains("GitHub")) {
                start = res(c, "ic_github", "drawable");
                v.setText(linked ? "GitHub" + paren(ghLogin) : text);
            } else if (text.contains("Telegram") || text.contains("\u062a\u0644\u062c\u0631\u0627\u0645")) {
                start = res(c, "ic_telegram", "drawable");
                v.setText(linked ? "Telegram" + paren(phoneOf(text)) : text);
            }
            if (linked) {
                end = res(c, "ic_check_green", "drawable");
            }
            v.setCompoundDrawablesRelativeWithIntrinsicBounds(start, 0, end, 0);
            v.setCompoundDrawablePadding(dp(c, 8));
            Faces.bold(v);
        } catch (Throwable t) {
        }
    }

    public static void decorate(final View row) {
        if (!(row instanceof TextView)) {
            return;
        }
        TextView tv = (TextView) row;
        if (tv.getParent() == null) {
            /* الصف بيتبني قبل ما يتحط في الشاشة، فالتبديل بيستنى لحظة التركيب */
            tv.post(new Runnable() {
                public void run() {
                    TextView v = (TextView) row;
                    if (v.getParent() != null) {
                        decorate(v);
                    } else {
                        inline(v);
                    }
                }
            });
            return;
        }
        try {
            TextView old = (TextView) row;
            ViewGroup parent = (ViewGroup) old.getParent();
            String text = String.valueOf(old.getText());
            Context c = old.getContext();
            String uidNow = uidOf(c);
            if (!uidNow.equals(lastUid)) {
                reset();
                lastUid = uidNow;
            }
            JSONObject p = profile(c);
            if (email.length() == 0) {
                email = stored(c, "email");
            }
            if (ghLogin.length() == 0) {
                ghLogin = stored(c, "gh");
            }
            if (email.length() == 0) {
                email = p.optString("email", "");
            }
            if (ghLogin.length() == 0) {
                ghLogin = p.optString("ghLogin", "");
            }

            boolean linked = text.contains("\u2705");
            String iconName = null;
            String label = text;
            TextView slot = null;
            if (text.contains("Google")) {
                iconName = "ic_google";
                if (linked) {
                    label = "Google" + paren(email);
                    slot = old;
                    googleText = old;
                }
            } else if (text.contains("GitHub")) {
                iconName = "ic_github";
                if (linked) {
                    label = "GitHub" + paren(ghLogin);
                    slot = old;
                    githubText = old;
                }
            } else if (text.contains("Telegram") || text.contains("\u062a\u0644\u062c\u0631\u0627\u0645")) {
                iconName = "ic_telegram";
                if (linked) {
                    label = "Telegram" + paren(phoneOf(text));
                }
            }

            LinearLayout box = new LinearLayout(c);
            box.setOrientation(LinearLayout.HORIZONTAL);
            box.setGravity(Gravity.CENTER);
            box.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
            box.setBackground(old.getBackground());
            box.setPaddingRelative(dp(c, 14), dp(c, 13), dp(c, 14), dp(c, 13));
            box.setMinimumHeight(dp(c, 52));
            int h = old.getHeight();
            if (h > 0) {
                box.setMinimumHeight(h);
            }

            String plain = label;
            int par = label.indexOf(" (");
            if (par > 0) {
                plain = label.substring(0, par);
            }
            String raw = "";
            if (linked) {
                if (text.contains("Google")) {
                    raw = email;
                } else if (text.contains("GitHub")) {
                    raw = ghLogin;
                } else {
                    raw = phoneOf(text);
                }
            }
            /* الأرقام والإيميلات LTR: العزل بيمنع علامة + إنها تنط للآخر في واجهة عربية */
            String value = raw.length() == 0 ? "" : "(\u2066" + raw + "\u2069)";
            TextView name = new TextView(c);
            name.setText(plain);
            name.setTextSize(13f);
            name.setGravity(Gravity.CENTER);
            name.setTextColor(old.getCurrentTextColor());
            try {
                name.setTypeface(Faces.face(c, true));
            } catch (Throwable t) {
            }
            TextView valueView = new TextView(c);
            valueView.setText(value);
            valueView.setTextSize(11f);
            valueView.setGravity(Gravity.CENTER);
            valueView.setTextColor(0xffa1b4b6);
            if (value.length() == 0) {
                valueView.setVisibility(View.GONE);
            }
            if (slot == old) {
                if (text.contains("Google")) {
                    googleText = name;
                    googleValue = valueView;
                } else {
                    githubText = name;
                    githubValue = valueView;
                }
            }
            /* الترتيب زي ما هو: أيقونة الخدمة على اليمين، بعدها الاسم والحساب، وعلامة الصح على الشمال */
            if (iconName != null) {
                int id = res(c, iconName, "drawable");
                if (id != 0) {
                    ImageView icon = new ImageView(c);
                    icon.setImageResource(id);
                    LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(c, 20), dp(c, 20));
                    lp.setMarginStart(dp(c, 0));
                    lp.setMarginEnd(dp(c, 10));
                    lp.gravity = Gravity.CENTER_VERTICAL;
                    box.addView(icon, lp);
                }
            }
            LinearLayout col = new LinearLayout(c);
            col.setOrientation(LinearLayout.VERTICAL);
            col.setGravity(Gravity.CENTER);
            LinearLayout line1 = new LinearLayout(c);
            line1.setOrientation(LinearLayout.HORIZONTAL);
            line1.setGravity(Gravity.CENTER);
            line1.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
            line1.addView(name);
            if (linked) {
                TextView tick = new TextView(c);
                tick.setText("\u2705");
                tick.setTextSize(13f);
                LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                tlp.setMarginStart(dp(c, 5));
                tlp.gravity = Gravity.CENTER_VERTICAL;
                line1.addView(tick, tlp);
            }
            col.addView(line1);
            col.addView(valueView);
            LinearLayout.LayoutParams nlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            nlp.gravity = Gravity.CENTER_VERTICAL;
            box.addView(col, nlp);


            if (linked && iconName != null && !"ic_telegram".equals(iconName)) {
                final String prov = "ic_google".equals(iconName) ? "google.com" : "github.com";
                final String provName = "ic_google".equals(iconName) ? "Google" : "GitHub";
                final LinearLayout boxRef = box;
                final TextView labelRef = name;
                final Activity act = c instanceof Activity ? (Activity) c : null;
                if (act != null) {
                    /* الصف نفسه هو الزرار: بيضغط فيفتح تأكيد إلغاء الربط */
                    box.setClickable(true);
                    box.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View v) {
                            unlink(act, prov, provName, boxRef, labelRef);
                        }
                    });
                }
            }
            if (linked && "ic_telegram".equals(iconName)) {
                final TextView oldRef = old;
                final String phone = phoneOf(String.valueOf(oldRef.getText()));
                final Activity tgAct = c instanceof Activity ? (Activity) c : null;
                if (tgAct != null) {
                    box.setClickable(true);
                    box.setOnClickListener(new View.OnClickListener() {
                        public void onClick(View v) {
                            unlinkPhone(tgAct, phone, box, name);
                        }
                    });
                }
            }
            /* صفوف الربط (ربط X) بتفضل تفتح شاشة الربط */
            if (!linked && old.isClickable()) {
                box.setClickable(true);
                box.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        old.performClick();
                    }
                });
            }
            int index = parent.indexOfChild(old);
            ViewGroup.LayoutParams lp = old.getLayoutParams();
            parent.removeViewAt(index);
            parent.addView(box, index, lp);

            if (c instanceof Activity && !refilling) {
                sync((Activity) c);
            }
        } catch (Throwable t) {
        }
    }
}
