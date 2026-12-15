package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Bundle;
import org.json.JSONObject;

/** هارنس اختبار فقط: بيزرع حالة محلية ويفتح الشاشة، مش جزء من البيلد اللي بيتنشر */
public class TestSeed extends Activity {

    static void seed(Context c) {
        try {
            SharedPreferences p = c.getSharedPreferences("cloverchat_session", Context.MODE_PRIVATE);
            JSONObject prof = new JSONObject();
            prof.put("name", "Alam eldin2");
            prof.put("username", "3lm2");
            prof.put("bio", "يوتيوبر");
            prof.put("email", "eldinalam91@gmail.com");
            prof.put("ghLogin", "acrft");
            prof.put("phone", "+201217767147");
            SharedPreferences.Editor e = p.edit();
            e.putString("uid", "TESTUID0000000000000000000000");
            e.putString("idToken", "test.id.token");
            e.putString("refreshToken", "test.refresh.token");
            e.putLong("expiresAt", System.currentTimeMillis() + 86400000L);
            e.putString("profile", prof.toString());
            e.putString("phone", "+201217767147");
            e.putBoolean("notify", true);
            e.apply();
        } catch (Throwable t) {
        }
    }

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        seed(this);
        try {
            Class<?> target = Class.forName("com.alamchat.app.SettingsActivity");
            startActivity(new android.content.Intent(this, target));
        } catch (Throwable t) {
        }
        finish();
    }
}
