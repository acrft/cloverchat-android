package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.provider.ContactsContract;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

/**
 * اسم صاحب الرقم زي ما الموبايل حافظه، جنب اسم الحساب بين قوسين.
 * كل حاجة بتحصل على الجهاز: الأرقام والأسماء مش بتتبعت لأي مكان، واللوج فيه كود قصير بس.
 */
public final class LocalName {
    private static final int REQ = 4711;
    private static final String TAG = "ContactsNames";
    private static final String PREFS = "local_names";
    /** نتيجة كل رقم اتسأل عنه قبل كده، عشان الصفوف ماتعملش نفس الاستعلام تاني */
    private static final java.util.concurrent.ConcurrentHashMap<String, String> memo =
            new java.util.concurrent.ConcurrentHashMap<String, String>();
    /** دفتر جهات الاتصال كله مرة واحدة في الخلفية: آخر 9 أرقام → الاسم */
    private static volatile java.util.concurrent.ConcurrentHashMap<String, String> book = null;
    private static volatile java.util.concurrent.ConcurrentHashMap<String, String> names = null;
    private static volatile boolean building = false;
    private static Context app;
    private static String pendingPhones = "";

    private LocalName() {
    }

    /** بنمسك الـcontext مرة واحدة من الشاشة اللي بتستخدمنا. */
    public static void attach(Context c) {
        try {
            app = c.getApplicationContext();
        } catch (Throwable t) {
        }
    }

    public static boolean granted(Context c) {
        try {
            return c.checkSelfPermission("android.permission.READ_CONTACTS")
                    == PackageManager.PERMISSION_GRANTED;
        } catch (Throwable t) {
            return false;
        }
    }

    public static void ask(Context c) {
        try {
            if (c instanceof Activity && !granted(c)) {
                ((Activity) c).requestPermissions(
                        new String[]{"android.permission.READ_CONTACTS"}, REQ);
            }
        } catch (Throwable t) {
        }
    }

    /** سطر عربي مرة واحدة + زرار يطلب الإذن، بدل ما الشاشة تسكت. */
    /** تسخين دفتر الأسماء مرة واحدة لما شاشة جهات الاتصال تفتح */
    public static void warm(Context c) {
        try {
            if (granted(c)) {
                buildBook(c);
            }
        } catch (Throwable t) {
        }
    }

    public static void banner(final Activity act) {
        try {
            if (act == null || granted(act)) {
                return;
            }
            ViewGroup root = (ViewGroup) act.findViewById(android.R.id.content);
            if (root == null) {
                return;
            }
            LinearLayout box = new LinearLayout(act);
            box.setOrientation(LinearLayout.VERTICAL);
            box.setPadding(dp(act, 16), dp(act, 12), dp(act, 16), dp(act, 12));
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(0xFF16241F);
            bg.setCornerRadius(dp(act, 14));
            bg.setStroke(dp(act, 1), 0xFF2E4A42);
            box.setBackground(bg);

            TextView line = new TextView(act);
            line.setText("عشان نعرض أسماء جهات الاتصال جنب الحسابات، محتاجين إذن الوصول لجهات الاتصال.");
            line.setTextSize(13f);
            line.setTextColor(0xFFD4E2E0);
            line.setGravity(Gravity.START);
            box.addView(line);

            Button grant = new Button(act);
            grant.setText("اسمح بالوصول");
            grant.setAllCaps(false);
            grant.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    ask(act);
                }
            });
            box.addView(grant);

            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.setMargins(dp(act, 16), dp(act, 8), dp(act, 16), dp(act, 8));
            root.addView(box, lp);
            Log.i(TAG, "B");
        } catch (Throwable t) {
        }
    }

    private static int dp(Context c, int v) {
        return (int) (v * c.getResources().getDisplayMetrics().density + 0.5f);
    }

    /* ---------- خريطة الحساب → الرقم، من المزامنة، على الجهاز بس ---------- */

    /** بنمسك الأرقام اللي المزامنة بعتتها، ونربطها بالـuids اللي رجعت بنفس الترتيب. */
    public static void holdPhones(JSONArray phones) {
        try {
            pendingPhones = phones == null ? "" : phones.toString();
        } catch (Throwable t) {
        }
    }

    public static void zipUids(java.util.Collection<?> uids) {
        try {
            if (app == null || uids == null || uids.isEmpty() || pendingPhones.length() == 0) {
                return;
            }
            JSONArray ph = new JSONArray(pendingPhones);
            Object[] ids = uids.toArray();
            int n = Math.min(ph.length(), ids.length);
            if (n == 0) {
                return;
            }
            android.content.SharedPreferences.Editor e =
                    app.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit();
            for (int i = 0; i < n; i++) {
                String uid = String.valueOf(ids[i]);
                String phone = ph.optString(i, "");
                if (uid.length() > 0 && phone.length() > 0) {
                    e.putString("p_" + uid, phone);
                }
            }
            e.apply();
            Log.i(TAG, "Z");
        } catch (Throwable t) {
        } finally {
            pendingPhones = "";
        }
    }

    /** ربط حساب برقم على الجهاز (بيستخدمه الاختبار والشاشة نفسها). */
    public static void remember(String uid, String phone) {
        try {
            if (app == null || uid == null || uid.length() == 0 || phone == null || phone.length() == 0) {
                return;
            }
            app.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
                    .putString("p_" + uid, phone).apply();
        } catch (Throwable t) {
        }
    }

    public static String phoneFor(Context c, String uid) {
        try {
            if (c == null || uid == null || uid.length() == 0) {
                return "";
            }
            String v = c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getString("p_" + uid, "");
            return v == null ? "" : v;
        } catch (Throwable t) {
            return "";
        }
    }

    /* ---------- البحث في جهات اتصال الموبايل ---------- */

    private static String digits(String s) {
        StringBuilder b = new StringBuilder();
        if (s == null) {
            return "";
        }
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            if (ch >= '0' && ch <= '9') {
                b.append(ch);
            }
        }
        return b.toString();
    }

    private static boolean sameNumber(String a, String b) {
        if (a.length() < 7 || b.length() < 7) {
            return false;
        }
        int n = Math.min(9, Math.min(a.length(), b.length()));
        return a.substring(a.length() - n).equals(b.substring(b.length() - n));
    }

    /** أشكال الرقم اللي بنجربها: زي ما هو، من غير الصفر، وبكود الدولة */
    /** قراءة جهات الاتصال مرة واحدة على ثريد في الخلفية، مش مع كل صف */
    private static void buildBook(final Context c) {
        if (building || book != null || c == null) {
            return;
        }
        building = true;
        final Context appCtx = c.getApplicationContext();
        new Thread(new Runnable() {
            public void run() {
                java.util.concurrent.ConcurrentHashMap<String, String> m =
                        new java.util.concurrent.ConcurrentHashMap<String, String>();
                java.util.concurrent.ConcurrentHashMap<String, String> nm =
                        new java.util.concurrent.ConcurrentHashMap<String, String>();
                Cursor cur = null;
                try {
                    cur = appCtx.getContentResolver().query(
                            ContactsContract.CommonDataKinds.Phone.CONTENT_URI,
                            new String[]{ContactsContract.CommonDataKinds.Phone.DISPLAY_NAME,
                                    ContactsContract.CommonDataKinds.Phone.NUMBER},
                            null, null, null);
                    while (cur != null && cur.moveToNext()) {
                        String n = cur.getString(0);
                        String num = cur.getString(1);
                        if (n == null || num == null) {
                            continue;
                        }
                        String d = digits(num);
                        if (d.length() < 7) {
                            continue;
                        }
                        String key = d.substring(d.length() - 9);
                        if (!m.containsKey(key)) {
                            m.put(key, n.trim());
                        }
                        nm.put(n.trim().toLowerCase(java.util.Locale.US), n.trim());
                    }
                } catch (Throwable t) {
                } finally {
                    if (cur != null) {
                        try {
                            cur.close();
                        } catch (Throwable t) {
                        }
                    }
                }
                book = m;
                names = nm;
                building = false;
                Log.i(TAG, "book=" + m.size());
            }
        }, "contacts-book").start();
    }

    /** أشكال الرقم اللي بنجربها: محلي بصفر، دولي بـ20، ودولي بعلامة + */
    private static String[] forms(String phone) {
        String d = digits(phone);
        if (d.length() < 7) {
            return new String[0];
        }
        if (d.startsWith("00")) {
            d = d.substring(2);
        }
        java.util.LinkedHashSet<String> set = new java.util.LinkedHashSet<String>();
        if (phone != null && phone.trim().length() > 0) {
            set.add(phone.trim());
        }
        if (d.startsWith("20") && d.length() >= 11) {
            /* دولي أصلاً: من غير ما نضيف كود الدولة تاني */
            String local = "0" + d.substring(2);
            set.add(d);
            set.add("+" + d);
            set.add("00" + d);
            set.add(local);
        } else if (d.startsWith("0")) {
            String bare = d.substring(1);
            set.add(d);
            set.add(bare);
            set.add("+20" + bare);
            set.add("0020" + bare);
            set.add("20" + bare);
        } else {
            set.add(d);
            set.add("0" + d);
            set.add("+20" + d);
            set.add("0020" + d);
            set.add("20" + d);
        }
        set.remove("");
        return set.toArray(new String[0]);
    }

    public static String nameOf(Context c, String phone) {
        String want = digits(phone);
        if (want.length() < 7) {
            return "";
        }
        String key = want.length() > 9 ? want.substring(want.length() - 9) : want;
        String hit = memo.get(key);
        if (hit != null) {
            return hit;
        }
        String[] cand = forms(phone);
        for (int i = 0; i < cand.length; i++) {
            String n = lookup(c, cand[i]);
            if (n.length() > 0) {
                memo.put(key, n);
                Log.i(TAG, "F" + i);
                return n;
            }
        }
        java.util.concurrent.ConcurrentHashMap<String, String> b = book;
        if (b == null) {
            buildBook(c);
            Log.i(TAG, "B");
            return "";
        }
        String n = b.get(key);
        if (n != null) {
            memo.put(key, n);
            Log.i(TAG, "M");
            return n;
        }
        Log.i(TAG, "S");
        return "";
    }

    private static String lookup(Context c, String phone) {
        Cursor cur = null;
        try {
            Uri uri = Uri.withAppendedPath(ContactsContract.PhoneLookup.CONTENT_FILTER_URI,
                    Uri.encode(phone));
            cur = c.getContentResolver().query(uri,
                    new String[]{ContactsContract.PhoneLookup.DISPLAY_NAME}, null, null, null);
            if (cur != null && cur.moveToFirst()) {
                String n = cur.getString(0);
                if (n != null && n.trim().length() > 0) {
                    return n.trim();
                }
            }
        } catch (Throwable t) {
        } finally {
            if (cur != null) {
                try {
                    cur.close();
                } catch (Throwable t) {
                }
            }
        }
        return "";
    }

    private static String scanAll(Context c, String want) {
        Cursor all = null;
        try {
            all = c.getContentResolver().query(ContactsContract.CommonDataKinds.Phone.CONTENT_URI,
                    new String[]{ContactsContract.CommonDataKinds.Phone.DISPLAY_NAME,
                            ContactsContract.CommonDataKinds.Phone.NUMBER},
                    null, null, null);
            if (all != null) {
                while (all.moveToNext()) {
                    String num = all.getString(1);
                    if (num == null || !sameNumber(digits(num), want)) {
                        continue;
                    }
                    String n = all.getString(0);
                    if (n != null && n.trim().length() > 0) {
                        return n.trim();
                    }
                }
            }
        } catch (Throwable t) {
        } finally {
            if (all != null) {
                try {
                    all.close();
                } catch (Throwable t) {
                }
            }
        }
        return "";
    }

    /* ---------- السطر اللي بيتعرض ---------- */

    public static String line(Context c, String raw, String phone) {
        String base = raw == null ? "" : raw;
        String t = base.trim();
        if (t.endsWith(")")) {
            int open = t.lastIndexOf('(');
            if (open > 0) {
                base = t.substring(0, open).trim();
            }
        }
        if (base.length() == 0) {
            return "";
        }
        if (!granted(c)) {
            Log.i(TAG, "P");
            return base;
        }
        if (phone == null || phone.length() == 0) {
            Log.i(TAG, "N");
            return base;
        }
        Log.i(TAG, "P:" + digits(phone));
        String n = nameOf(c, phone);
        if (n.length() == 0) {
            Log.i(TAG, "X");
            return base;
        }
        Log.i(TAG, "M");
        return base + " (" + n + ")";
    }

    /** صف الحساب: الرقم من خريطة المزامنة الأول، وبعدين من مستند الحساب لو فيه. */
    public static String row(Context c, String raw, JSONObject o) {
        String uid = "";
        try {
            uid = o == null ? "" : o.optString("uid", "");
        } catch (Throwable t) {
        }
        String phone = phoneFor(c, uid);
        if (phone.length() == 0) {
            phone = phoneOf(o);
        }
        String out = line(c, raw, phone);
        if (out.indexOf('(') < 0) {
            /* مفيش مطابقة بالرقم: بنجرب اسم المستخدم نفسه لو هو اسم في جهات الاتصال */
            try {
                String user = o == null ? "" : o.optString("username", "");
                if (user.startsWith("@")) {
                    user = user.substring(1);
                }
                String hit = named(c, user);
                if (hit.length() > 0) {
                    Log.i(TAG, "U");
                    return out + " (" + hit + ")";
                }
            } catch (Throwable t) {
            }
            Log.i(TAG, "R");
        }
        return out;
    }

    /** اسم جهة اتصال مطابق لاسم المستخدم، لما الرقم ميكونش موجود في المزامنة */
    private static String named(Context c, String name) {
        String want = name == null ? "" : name.trim();
        if (want.length() < 2 || !granted(c)) {
            return "";
        }
        java.util.concurrent.ConcurrentHashMap<String, String> nm = names;
        if (nm == null) {
            buildBook(c);
            return "";
        }
        String hit = nm.get(want.toLowerCase(java.util.Locale.US));
        return hit == null ? "" : hit;
    }

    public static String phoneOf(JSONObject o) {
        if (o == null) {
            return "";
        }
        String[] keys = {"phone", "number", "tel", "msisdn", "phoneNumber"};
        for (int i = 0; i < keys.length; i++) {
            try {
                String v = o.optString(keys[i], "");
                if (v != null && digits(v).length() >= 7) {
                    return v;
                }
            } catch (Throwable t) {
            }
        }
        try {
            JSONArray a = o.optJSONArray("phones");
            if (a != null) {
                for (int i = 0; i < a.length(); i++) {
                    String v = a.optString(i, "");
                    if (v != null && digits(v).length() >= 7) {
                        return v;
                    }
                }
            }
        } catch (Throwable t) {
        }
        return "";
    }
}
