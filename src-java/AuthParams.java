package com.alamchat.app;

import android.net.Uri;
import java.util.HashMap;
import java.util.Map;

/**
 * قراءة بارامترات رابط الرجوع من الموقع.
 *
 * المشكلة اللي كانت بتحصل: الرابط بييجي من الموقع بصيغة intent://auth?n=...#Intent;scheme=alamchat;...;end،
 * وقراءة الـfragment الأول (زي ما كان الكود بيعمل) بتلاقي spec بتاع الـintent مش فيه n،
 * فالبارامتر بيضيع والتطبيق يروح على شاشة الدخول من غير أي رسالة.
 *
 * هنا بنقرا الـquery دايمًا، وبنقرا الـfragment كمان لو كان هو نفسه بارامترات
 * (اللينكات القديمة اللي كانت بتحط id_token في الـfragment فضلت شغالة).
 */
public final class AuthParams {

    private AuthParams() {
    }

    public static Map<String, String> of(Uri u) {
        HashMap<String, String> m = new HashMap<String, String>();
        if (u == null) {
            return m;
        }
        try {
            parse(u.getFragment(), m);
        } catch (Throwable t) {
        }
        try {
            /* الـquery هو اللي بيكسب: ده اللي الموقع بيبعته في n= */
            parse(u.getQuery(), m);
        } catch (Throwable t) {
        }
        return m;
    }

    private static void parse(String raw, Map<String, String> out) {
        if (raw == null || raw.length() == 0) {
            return;
        }
        String[] parts = raw.split("&");
        for (int i = 0; i < parts.length; i++) {
            String part = parts[i];
            if (part == null) {
                continue;
            }
            int eq = part.indexOf('=');
            if (eq <= 0) {
                continue;
            }
            String k = part.substring(0, eq);
            String v = part.substring(eq + 1);
            try {
                k = Uri.decode(k);
                v = Uri.decode(v);
            } catch (Throwable t) {
            }
            if (k != null && k.length() > 0) {
                out.put(k, v == null ? "" : v);
            }
        }
    }
}
