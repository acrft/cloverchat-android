package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.net.Uri;
import android.provider.ContactsContract;

/** اسم صاحب الرقم زي ما الموبايل حافظه، بيتحط بين قوسين جنب اسم الحساب. */
public final class LocalName {
    private static final int REQ = 4711;

    private LocalName() {
    }

    public static boolean granted(Context c) {
        try {
            return c.checkSelfPermission("android.permission.READ_CONTACTS")
                    == PackageManager.PERMISSION_GRANTED;
        } catch (Throwable t) {
            return false;
        }
    }

    /** بنطلب الإذن مرة واحدة لما الشاشة تفتح. */
    public static void ask(Context c) {
        try {
            if (c instanceof Activity && !granted(c)) {
                ((Activity) c).requestPermissions(
                        new String[]{"android.permission.READ_CONTACTS"}, REQ);
            }
        } catch (Throwable t) {
        }
    }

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

    /** الاسم اللي في جهات اتصال الموبايل للرقم ده، أو "" لو مش موجود. */
    public static String nameOf(Context c, String phone) {
        String want = digits(phone);
        if (want.length() < 7) {
            return "";
        }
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
        /* لو الرقم متخزن بصيغة تانية، بنلف على الأرقام ونقارن آخر الأرقام */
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

    /** السطر النهائي: الاسم، وبعده اسم جهة الاتصال بين قوسين لو الرقم موجود عندنا. */
    public static String line(Context c, String raw, String phone) {
        String base = raw == null ? "" : raw;
        /* أي قوسين جايين من السيرفر بنشيلهم: مكان الاسم الحقيقي، مش placeholder */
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
        if (phone == null || phone.length() == 0 || !granted(c)) {
            return base;
        }
        String n = nameOf(c, phone);
        if (n.length() == 0) {
            return base;
        }
        return base + " (" + n + ")";
    }

    /** الرقم ممكن ييجي بأي اسم حقل من السيرفر، بنجرب كل الاحتمالات. */
    public static String phoneOf(org.json.JSONObject o) {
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
            org.json.JSONArray a = o.optJSONArray("phones");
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

    /** السطر كامل من صف الحساب: الاسم + اسم جهة الاتصال لو الرقم عندنا. */
    public static String row(Context c, String raw, org.json.JSONObject o) {
        return line(c, raw, phoneOf(o));
    }
}
