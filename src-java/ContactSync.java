package com.alamchat.app;

import android.content.Context;
import android.content.SharedPreferences;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * مزامنة جهات الاتصال: مفتاح واحد يحكمها، وآخر وقت اتعملت فيه.
 *
 * المفتاح مش زينة: كل مسار مزامنة بيقف على enabled() الأول، فلما يكون مقفول
 * مفيش قراءة لجهات اتصال الجهاز ولا رفع للسيرفر. آخر مزامنة بتتسجل لما المزامنة
 * تخلص، والصف بيقراها ويعرضها بنفس صيغة واتساب.
 */
public final class ContactSync {

    private static final String PREFS = "cloverchat_contacts_sync";
    private static final String KEY_ON = "enabled";
    private static final String KEY_LAST = "lastAt";

    public static final String AUTHORITY = "com.android.contacts";

    private ContactSync() {
    }

    private static SharedPreferences p(Context c) {
        return c.getApplicationContext().getSharedPreferences(PREFS, 0);
    }

    /** شغالة ولا مقفولة — الافتراضي شغالة زي الأول */
    public static boolean enabled(Context c) {
        try {
            return p(c).getBoolean(KEY_ON, true);
        } catch (Throwable t) {
            return true;
        }
    }

    /** نفس الحاجة باسم مختلف عشان النداء من الـsmali يبقى واضح */
    public static boolean enabledFrom(Context c) {
        return enabled(c);
    }

    public static void setEnabled(Context c, boolean on) {
        try {
            p(c).edit().putBoolean(KEY_ON, on).apply();
        } catch (Throwable t) {
        }
    }

    public static long lastAt(Context c) {
        try {
            return p(c).getLong(KEY_LAST, 0L);
        } catch (Throwable t) {
            return 0L;
        }
    }

    /** بتتنادى لما المزامنة تخلص */
    public static void markSynced(Context c) {
        try {
            p(c).edit().putLong(KEY_LAST, System.currentTimeMillis()).apply();
        } catch (Throwable t) {
        }
    }

    /**
     * اللي أندرويد بينادي عليه من السينك أدابتر. مفتاح جهات الاتصال في إعدادات حساب
     * CloverChat (إعدادات أندرويد) هو اللي بيحدد: لو مقفول مفيش قراءة ولا رفع.
     */
    public static void perform(Context c, android.accounts.Account account) {
        try {
            if (c == null) {
                return;
            }
            if (account != null) {
                int syncable = android.content.ContentResolver.getIsSyncable(account, AUTHORITY);
                if (syncable <= 0) {
                    return;
                }
            }
            if (!enabled(c)) {
                return;
            }
            runNow(c);
        } catch (Throwable t) {
        }
    }

    /**
     * المزامنة نفسها: قراءة أرقام جهازك، مطابقتها على السيرفر، وتخزين اللي رجع.
     * نفس خطوات شاشة جهات الاتصال بالترتيب نفسه (holdPhones ثم match ثم zipUids ثم fetch)،
     * بس من غير واجهة، عشان المفتاح يشغّلها من غير ما يفتح أي شاشة.
     */
    public static void runNow(final Context c) {
        if (c == null || !enabled(c)) {
            return;
        }
        final Context app = c.getApplicationContext();
        Thread t = new Thread(new Runnable() {
            public void run() {
                /* matched بره الـtry: الـfinally بيقراه، وجوّه كان مش في النطاق */
                boolean matched = false;
                try {
                    Store s = Store.Companion.get(app);
                    if (s == null || !s.signedIn()) {
                        return;
                    }
                    String uid = s.getUid();
                    String token = s.token();
                    java.util.List<String> phones = readPhones(app);
                    if (phones == null || phones.isEmpty()) {
                        return;
                    }
                    java.util.LinkedHashSet<String> uids = new java.util.LinkedHashSet<String>();
                    int total = phones.size();
                    for (int i = 0; i < total && i < 1000; i += 100) {
                        java.util.List<String> chunk = phones.subList(i, Math.min(i + 100, total));
                        org.json.JSONArray arr = new org.json.JSONArray();
                        for (int k = 0; k < chunk.size(); k++) {
                            arr.put(chunk.get(k));
                        }
                        LocalName.holdPhones(arr);
                        org.json.JSONObject body = new org.json.JSONObject();
                        body.put("idToken", token);
                        body.put("phones", arr);
                        org.json.JSONObject res = Worker.INSTANCE.post("/contacts/match", body);
                        if (res != null) {
                            matched = true;
                        }
                        org.json.JSONArray got = res == null ? null : res.optJSONArray("uids");
                        if (got == null) {
                            continue;
                        }
                        for (int k = 0; k < got.length(); k++) {
                            String u = got.optString(k, "");
                            if (u != null && u.length() > 0 && !u.equals(uid)) {
                                uids.add(u);
                            }
                        }
                    }
                    LocalName.zipUids(uids);
                    int n = 0;
                    for (String u : uids) {
                        if (n >= 150) {
                            break;
                        }
                        n++;
                        try {
                            Users.INSTANCE.fetch(u, token);
                        } catch (Throwable t2) {
                            Fail.contacts();
                        }
                    }
                } catch (Throwable t2) {
                } finally {
                    /* الوقت بيتسجل بس لو المطابقة نجحت: مزامنة فاشلة ماينفعش تتحسب
                       كأنها اتعملت، والسطر القديم يفضل زي ما هو */
                    if (matched) {
                        markSynced(app);
                    }
                }
            }
        });
        t.setPriority(Thread.MIN_PRIORITY);
        t.start();
    }

    /** أرقام جهات الاتصال من الجهاز، بنفس الاستعلام والتنضيف اللي شاشة جهات الاتصال بتستخدمهم */
    private static java.util.List<String> readPhones(Context c) {
        java.util.ArrayList<String> out = new java.util.ArrayList<String>();
        android.database.Cursor cur = null;
        try {
            cur = c.getContentResolver().query(
                    android.provider.ContactsContract.CommonDataKinds.Phone.CONTENT_URI,
                    new String[]{android.provider.ContactsContract.CommonDataKinds.Phone.NUMBER},
                    null, null, null);
            if (cur == null) {
                return out;
            }
            int col = cur.getColumnIndex(android.provider.ContactsContract.CommonDataKinds.Phone.NUMBER);
            while (cur.moveToNext()) {
                String raw = col < 0 ? null : cur.getString(col);
                String n = normalize(raw);
                if (n != null && n.length() > 0 && !out.contains(n)) {
                    out.add(n);
                }
            }
        } catch (Throwable t) {
        } finally {
            try {
                if (cur != null) {
                    cur.close();
                }
            } catch (Throwable t) {
            }
        }
        return out;
    }

    private static String normalize(String raw) {
        try {
            return ContactsActivity.Companion.normalize(raw);
        } catch (Throwable t) {
            return raw == null ? "" : raw.trim();
        }
    }

    /** السطر اللي تحت الصف: نفس شكل "تمت آخر مزامنة في …" */
    public static String lastLine(Context c) {
        long at = lastAt(c);
        if (at <= 0L) {
            return "لسه ما اتعملتش مزامنة";
        }
        try {
            SimpleDateFormat f = new SimpleDateFormat("d MMMM yyyy 'في' h:mm a", new Locale("ar", "EG"));
            return "آخر مزامنة في " + f.format(new Date(at));
        } catch (Throwable t) {
            return "آخر مزامنة اتسجلت";
        }
    }
}
