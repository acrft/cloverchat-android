package com.alamchat.app;

import android.app.Activity;
import android.content.Intent;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import org.json.JSONObject;

/**
 * فتح محادثة من جهات الاتصال لازم يقع على نفس المحادثة اللي قائمة المحادثات بتفتحها.
 * المحادثة بتتخزن بمفتاح = الـuid الحقيقي للحساب (مثلاً usernames/&lt;handle&gt; بيرجّع نفس الـuid
 * اللي في userChats). سجل جهات الاتصال القديم ممكن يكون فيه uid فاضي أو قديم، فبنجيبه من
 * usernames بالـhandle اللي الصف بيعرضه أصلًا. لو مفيش، بنفتح بمفتاح فاضي زي الأول — محادثة
 * جديدة شغالة، مش بلوك.
 */
public final class PeerOpen {

    private static final String DB = "https://alamchat1-default-rtdb.firebaseio.com";

    private PeerOpen() {
    }

    public static void open(final Activity a, final String uid, final String name, final JSONObject profile) {
        if (a == null) {
            return;
        }
        String photo = "";
        String handle = "";
        try {
            if (profile != null) {
                photo = profile.optString("photo", "");
                handle = profile.optString("username", "").trim();
            }
        } catch (Throwable t) {
        }
        final String fPhoto = photo;
        String u = uid == null ? "" : uid.trim();
        if (u.length() > 0) {
            go(a, u, name, fPhoto);
            return;
        }
        final String fHandle = handle;
        try {
            new Thread(new Runnable() {
                public void run() {
                    final String resolved = lookup(a, fHandle);
                    try {
                        a.runOnUiThread(new Runnable() {
                            public void run() {
                                go(a, resolved, name, fPhoto);
                            }
                        });
                    } catch (Throwable t) {
                    }
                }
            }).start();
        } catch (Throwable t) {
            go(a, "", name, fPhoto);
        }
    }

    static void go(Activity a, String peerUid, String name, String photo) {
        try {
            Intent i = new Intent(a, ChatActivity.class);
            i.putExtra("mode", "dm");
            i.putExtra("peerUid", peerUid == null ? "" : peerUid);
            i.putExtra("peerName", name == null ? "" : name);
            i.putExtra("peerPhoto", photo == null ? "" : photo);
            a.startActivity(i);
        } catch (Throwable t) {
        }
    }

    /** usernames/&lt;handle&gt; بيرجّع الـuid، ومحتاج توكن المستخدم عشان قواعد القراءة */
    static String lookup(Activity a, String handle) {
        if (handle == null || handle.length() == 0) {
            return "";
        }
        HttpURLConnection c = null;
        try {
            String token = "";
            try {
                Store s = Store.Companion.get(a);
                if (s != null) {
                    token = s.getIdToken();
                }
            } catch (Throwable t) {
            }
            String url = DB + "/usernames/" + android.net.Uri.encode(handle) + ".json";
            if (token != null && token.length() > 0) {
                url = url + "?auth=" + token;
            }
            c = (HttpURLConnection) new URL(url).openConnection();
            c.setConnectTimeout(8000);
            c.setReadTimeout(8000);
            c.setRequestProperty("User-Agent", "CloverChat");
            if (c.getResponseCode() != 200) {
                return "";
            }
            BufferedReader r = new BufferedReader(new InputStreamReader(c.getInputStream(), "UTF-8"));
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = r.readLine()) != null) {
                sb.append(line);
            }
            r.close();
            String body = sb.toString().trim();
            if (body.length() == 0 || body.equals("null")) {
                return "";
            }
            if (body.startsWith("\"")) {
                return body.substring(1, body.length() - 1).trim();
            }
            return "";
        } catch (Throwable t) {
            return "";
        } finally {
            try {
                if (c != null) {
                    c.disconnect();
                }
            } catch (Throwable t) {
            }
        }
    }
}
