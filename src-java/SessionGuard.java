package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;

import java.io.File;
import java.io.FileOutputStream;

/**
 * قاعدة الجلسة الواحدة، ومكانها واحد بس.
 *
 *
 * اللي كان بيحصل: شاشة الدخول بتشوف الجلسة "سليمة" وتوجّه على المحادثات،
 * والمحادثات بترجّعه على شاشة الدخول بـ NEW_TASK|CLEAR_TASK، فالاتنين بيلفّوا
 * على بعض في لوب مابيقفش. الحل: شرط واحد (ok) بيتنادى من كل مكان، ومفيش
 * toLogin بعد ما المستخدم يعدّي شاشة الدخول إلا بتسجيل خروج صريح.
 */
public final class SessionGuard {

    private static final String FILE = "session.log";
    private static final long MAX = 64L * 1024L;

    /* علامة "عدّى شاشة الدخول": بتتحط أول ما الجلسة تبقى سليمة،
       وبتتشال بس لما المستخدم يسجّل خروج بنفسه. */
    private static final String GATE = "session_gate";
    private static final String PAST = "past_login";

    /* toLogin مرتين ورا بعض في أقل من ثانيتين = لوب، بنكسره */
    private static final long LOOP_MS = 2000L;
    private static long lastToLoginAt = 0L;

    private SessionGuard() {
    }

    private static SharedPreferences gate(Context c) {
        return c.getSharedPreferences(GATE, Context.MODE_PRIVATE);
    }

    /**
     * الشرط الوحيد للجلسة. شاشة الدخول والمحادثات وFlow كلهم بينادوا الدالة دي،
     * فمستحيل يحصل إن واحدة تقبل والتانية ترفض.
     */
    public static boolean ok(Context c) {
        try {
            Store s = Store.Companion.get(c);
            if (s == null) {
                return false;
            }
            /* الشرط بيتحسب هنا من الحقول نفسها، مش من Store.signedIn()،
               عشان أي غلطة في التعبير هناك ما تقلبش قرار الدخول */
            String uid = s.getUid();
            String idTok = s.getIdToken();
            String refTok = s.getRefreshToken();
            boolean hasUid = uid != null && uid.trim().length() > 0;
            boolean hasTok = (idTok != null && idTok.trim().length() > 0)
                    || (refTok != null && refTok.trim().length() > 0);
            return hasUid && hasTok;
        } catch (Throwable t) {
            return false;
        }
    }

    public static void pastLogin(Context c) {
        try {
            gate(c).edit().putBoolean(PAST, true).apply();
        } catch (Throwable t) {
        }
    }

    public static boolean past(Context c) {
        try {
            return gate(c).getBoolean(PAST, false);
        } catch (Throwable t) {
            return false;
        }
    }

    /** تسجيل الخروج الصريح بس هو اللي بيفتح شاشة الدخول تاني */
    public static void signedOut(Context c) {
        try {
            gate(c).edit().putBoolean(PAST, false).apply();
        } catch (Throwable t) {
        }
        lastToLoginAt = 0L;
    }

    /** عدّى شاشة الدخول بجلسة سليمة */
    public static void pastLoginIfOk(Activity a) {
        if (a != null && ok(a)) {
            pastLogin(a);
        }
    }

    /**
     * بوّابة Flow.toLogin. بترجع false يعني مانروحش لشاشة الدخول:
     * إما إحنا واقفين عليها أصلًا، أو ده تاني toLogin في أقل من ثانيتين (لوب).
     */
    public static boolean allowLogin(Activity a) {
        if (a == null) {
            return false;
        }
        try {
            if (a instanceof LoginActivity) {
                log(a, "toLogin: already on login");
                return false;
            }
            /* الجلسة لسه سليمة والمستخدم عدّى الدخول: مفيش رجوع للدخول
               غير لما الجلسة تبقى خلصت فعلًا أو يسجّل خروج بنفسه */
            if (past(a) && ok(a)) {
                log(a, "toLogin: refused, session still good");
                return false;
            }
            long now = System.currentTimeMillis();
            if (lastToLoginAt != 0L && now - lastToLoginAt < LOOP_MS) {
                log(a, "toLogin: loop-break from " + a.getClass().getSimpleName());
                return false;
            }
            lastToLoginAt = now;
            return true;
        } catch (Throwable t) {
            return true;
        }
    }

    /**
     * تسجيل الخروج: تنظيف ومسار واحد لشاشة الدخول، من غير بوّابة ومن غير أي طريق
     * ممكن يرجّع المستخدم للمحادثات. المهمة بتتقفل، فالباك مش بيرجع للشاتس.
     */
    public static void goLogin(Activity a) {
        if (a == null) {
            return;
        }
        try {
            signedOut(a);
        } catch (Throwable t) {
        }
        try {
            Intent i = new Intent(a, LoginActivity.class);
            i.addFlags(0x10008000);
            a.startActivity(i);
        } catch (Throwable t) {
        }
        try {
            a.finish();
        } catch (Throwable t) {
        }
    }

    /** مفيش جلسة والمستخدم عدّى الدخول قبل كده: بنفضل في المحادثات، مش بنرميه بره */
    public static void stay(Context c) {
        try {
            log(c instanceof Activity ? (Activity) c : null, "stay: session incomplete");
        } catch (Throwable t) {
        }
    }

    /**
     * بقى فحص تشخيصي بس. زمان كان بيمسح الجلسة ويطير على شاشة الدخول من onResume،
     * وده اللي كان بيعمل اللوب. دلوقتي: بيسجّل وبس، ومابيلمسش الجلسة
     * (ولا بينادي token() عشان مايعملش refresh على الشبكة مع كل resume).
     */
    public static boolean check(final Activity a) {
        if (a == null) {
            return true;
        }
        try {
            if (ok(a)) {
                pastLogin(a);
            }
        } catch (Throwable t) {
        }
        return true;
    }

    /** سطر واحد في ملف صغير، بيتقص من الأول لما يكبر */
    public static void log(Activity a, String msg) {
        if (a == null) {
            return;
        }
        try {
            File f = new File(a.getFilesDir(), FILE);
            if (f.length() > MAX) {
                f.delete();
            }
            FileOutputStream out = new FileOutputStream(f, true);
            out.write((System.currentTimeMillis() + " " + msg + "\n").getBytes("UTF-8"));
            out.close();
        } catch (Throwable t) {
        }
    }
}
