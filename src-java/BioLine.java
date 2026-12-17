package com.alamchat.app;

import android.app.Activity;
import android.view.View;
import android.widget.TextView;

import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;

/**
 * نبذة صاحب المحادثة تحت اسمه في هيدر الشات، من نفس سجل المستخدم اللي شاشة الملف الشخصي بتقرا منه.
 * لو مفيش نبذة السطر بيفضل زي ما هو (اسم المستخدم)، فالهيدر مايكبرش لحاجة فاضية.
 */
public final class BioLine {

    private static final String DB = "https://alamchat1-default-rtdb.firebaseio.com";

    private BioLine() {
    }

    public static void fill(final Activity a) {
        if (a == null) {
            return;
        }
        try {
            String uid = "";
            try {
                uid = a.getIntent() == null ? "" : a.getIntent().getStringExtra("peerUid");
            } catch (Throwable t) {
            }
            if (uid == null) {
                uid = "";
            }
            uid = uid.trim();
            if (uid.length() == 0) {
                return;
            }
            final String fUid = uid;
            new Thread(new Runnable() {
                public void run() {
                    String bio = "";
                    try {
                        bio = read(a, fUid);
                    } catch (Throwable t) {
                    }
                    final String fBio = bio;
                    if (fBio.length() == 0) {
                        return;
                    }
                    try {
                        a.runOnUiThread(new Runnable() {
                            public void run() {
                                show(a, fBio);
                            }
                        });
                    } catch (Throwable t) {
                    }
                }
            }).start();
        } catch (Throwable t) {
        }
    }

    private static void show(Activity a, String bio) {
        try {
            int id = a.getResources().getIdentifier("peerUser", "id", a.getPackageName());
            if (id == 0) {
                return;
            }
            View v = a.findViewById(id);
            if (!(v instanceof TextView)) {
                return;
            }
            TextView t = (TextView) v;
            t.setText(bio);
            t.setMaxLines(1);
            t.setEllipsize(android.text.TextUtils.TruncateAt.END);
            t.setVisibility(View.VISIBLE);
        } catch (Throwable t) {
        }
    }

    private static String read(Activity a, String uid) throws Exception {
        String token = "";
        try {
            Store s = Store.Companion.get(a);
            token = s == null ? "" : s.token();
        } catch (Throwable t) {
        }
        if (token == null || token.length() == 0) {
            return "";
        }
        URL u = new URL(DB + "/users/" + uid + ".json?auth=" + token);
        HttpURLConnection c = (HttpURLConnection) u.openConnection();
        c.setConnectTimeout(10000);
        c.setReadTimeout(20000);
        c.setRequestProperty("User-Agent", "CloverChat");
        int code = c.getResponseCode();
        if (code != 200) {
            c.disconnect();
            return "";
        }
        StringBuilder sb = new StringBuilder();
        BufferedReader r = new BufferedReader(new InputStreamReader(c.getInputStream(), "UTF-8"));
        String line;
        while ((line = r.readLine()) != null) {
            sb.append(line);
        }
        r.close();
        c.disconnect();
        JSONObject o = new JSONObject(sb.toString());
        return o.optString("bio", "").trim();
    }
}
