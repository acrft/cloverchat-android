package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;

import org.json.JSONObject;



/** هارنس اختبار فقط: بيزرع جلسة وهمية محلية ويفتح قائمة الشاتس، مش جزء من البيلد اللي بيتنشر */
public class DebugChatsOffline extends Activity {

    static void seed(Context c) {
        try {
            SharedPreferences p = c.getSharedPreferences("cloverchat_session", Context.MODE_PRIVATE);
            JSONObject prof = new JSONObject();
            prof.put("name", "تجربة محلية");
            prof.put("username", "localtest");
            prof.put("bio", "");
            SharedPreferences.Editor e = p.edit();
            e.putString("uid", "TESTUID0000000000000000000000");
            e.putString("idToken", "test.id.token");
            e.putString("refreshToken", "test.refresh.token");
            e.putLong("expiresAt", System.currentTimeMillis() + 86400000L);
            e.putString("profile", prof.toString());
            e.putBoolean("notify", false);
            e.apply();
        } catch (Throwable t) {
        }
    }

    private static final String UID = "TESTUID0000000000000000000000";
    private static final String CHAT = "c_local_test";
    private static final String PEER = "peer_local_test";

    /** شات واحد برسايل متخزنة، عشان يتجرب الأوفلاين من غير سيرفر */
    static void seedStore(Context c) {
        try {
            JSONObject chats = new JSONObject();
            JSONObject row = new JSONObject();
            row.put("with", PEER);
            row.put("name", "تجربة محلية");
            row.put("text", "آخر رسالة محفوظة");
            row.put("time", 1765000000000L);
            chats.put(CHAT, row);
            Object cache = Class.forName("com.alamchat.app.Cache").getField("INSTANCE").get(null);
            Class<?> cc = cache.getClass();
            cc.getMethod("saveChats", Context.class, String.class, JSONObject.class).invoke(cache, c, UID, chats);

            JSONObject thread = new JSONObject();
            String[] bodies = new String[]{"أول رسالة محفوظة", "تاني رسالة محفوظة", "آخر رسالة محفوظة"};
            for (int i = 0; i < bodies.length; i++) {
                JSONObject m = new JSONObject();
                String id = "m_local_" + i;
                m.put("_id", id);
                m.put("text", bodies[i]);
                m.put("time", 1765000000000L - (bodies.length - i) * 60000L);
                m.put("uid", PEER);
                m.put("name", "تجربة محلية");
                thread.put(id, m);
            }
            cc.getMethod("saveThread", Context.class, String.class, String.class, JSONObject.class)
                    .invoke(cache, c, UID, CHAT, thread);
        } catch (Throwable t) {
        }
    }

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        seed(this);
        seedStore(this);
        try {
            startActivity(new Intent(this, ChatsActivity.class));
        } catch (Throwable t) {
        }
        finish();
    }
}
