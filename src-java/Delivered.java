package com.alamchat.app;

import android.content.Context;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/**
 * The phone that receives a message is the phone that knows it was delivered, so the delivered
 * stamp is written from the push handler the moment the message lands, not when someone opens the
 * chat. Read stays where it was: on the chat being open.
 */
public final class Delivered {

    private static final String BASE =
            "https://firestore.googleapis.com/v1/projects/alamchat1/databases/(default)/documents/chats/";

    public static void mark(final Context c, final String chatId, final String mid) {
        try {
            if (c == null || chatId == null || chatId.length() == 0 || mid == null) {
                return;
            }
            Thread t = new Thread(new Runnable() {
                public void run() {
                    try {
                        attempt(c, chatId, mid);
                    } catch (Throwable ignored) {
                    }
                }
            });
            t.setDaemon(true);
            t.start();
        } catch (Throwable ignored) {
        }
    }

    private static void attempt(Context c, String chatId, String mid) {
        String key = mid;
        int cut = mid.indexOf(':');
        if (cut >= 0) {
            key = mid.substring(cut + 1);
        }
        if (key.length() == 0 || key.length() > 200) {
            return;
        }
        Store store = Store.Companion.get(c);
        if (store == null || !store.signedIn()) {
            return;
        }
        int code = patch(chatId, key, store.token());
        if (code == 401 || code == 403) {
            String refresh = store.getRefreshToken();
            if (refresh == null || refresh.length() == 0) {
                return;
            }
            Fb.Sess sess = Fb.INSTANCE.refresh(refresh);
            if (sess == null) {
                return;
            }
            store.save(sess);
            patch(chatId, key, store.token());
        }
    }

    /* 200 means the stamp is on the message. 401/403 means the stored session is stale. */
    private static int patch(String chatId, String key, String token) {
        if (token == null || token.length() == 0) {
            return 0;
        }
        String url = BASE + chatId + "/messages/" + key + "?updateMask.fieldPaths=dlv";
        String body = "{\"fields\":{\"dlv\":{\"integerValue\":\"" + System.currentTimeMillis() + "\"}}}";
        try {
            HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
            try {
                c.setRequestMethod("PATCH");
            } catch (Throwable notAllowed) {
                /* some stacks refuse the verb; Google APIs take it as an override */
                c.setRequestMethod("POST");
                c.setRequestProperty("X-HTTP-Method-Override", "PATCH");
            }
            c.setConnectTimeout(15000);
            c.setReadTimeout(15000);
            c.setDoOutput(true);
            c.setRequestProperty("authorization", "Bearer " + token);
            c.setRequestProperty("content-type", "application/json");
            OutputStream os = c.getOutputStream();
            os.write(body.getBytes("UTF-8"));
            os.close();
            int code = c.getResponseCode();
            if (code >= 400) {
                InputStream es = c.getErrorStream();
                if (es != null) {
                    drain(es);
                }
            } else {
                InputStream is = c.getInputStream();
                if (is != null) {
                    drain(is);
                }
            }
            return code;
        } catch (Throwable t) {
            return 0;
        }
    }

    private static void drain(InputStream is) {
        try {
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[2048];
            int n;
            while ((n = is.read(buf)) > 0) {
                bos.write(buf, 0, n);
            }
            is.close();
        } catch (Throwable ignored) {
        }
    }
}
