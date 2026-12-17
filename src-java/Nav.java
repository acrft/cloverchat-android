package com.alamchat.app;

import android.app.Activity;
import android.content.Intent;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;

import java.lang.reflect.Field;
import java.util.HashMap;

/**
 * الشريط السفلي: أربع خانات (المحادثات، جهات الاتصال، الإعدادات، الملف الشخصي).
 * الشكل في الـXML، واللي بيتغيّر وقت التشغيل هنا: الخانة النشطة، عدّاد غير المقروء
 * الحقيقي (مجموع كل المحادثات)، وحرف صاحب الحساب في خانة الملف الشخصي.
 * كل حاجة بالاسم مش بـR، فمفيش أرقام موارد ثابتة تتغير مع البيلد.
 */
public final class Nav {

    /* نفس أخضر التطبيق (لون التاب النشط) ونفس رمادي التطبيق — مفيش أزرق */
    private static final int ACTIVE = 0xff55e99d;
    private static final int IDLE = 0xffa1b4b6;

    private Nav() {
    }

    private static View v(Activity a, String name) {
        try {
            int id = a.getResources().getIdentifier(name, "id", a.getPackageName());
            return id == 0 ? null : a.findViewById(id);
        } catch (Throwable t) {
            return null;
        }
    }

    private static void tint(Activity a, String iconId, String labelId, boolean on) {
        View icon = v(a, iconId);
        if (icon instanceof ImageView) {
            ((ImageView) icon).setColorFilter(on ? ACTIVE : IDLE);
        }
        View label = v(a, labelId);
        if (label instanceof TextView) {
            ((TextView) label).setTextColor(on ? ACTIVE : IDLE);
        }
    }

    /** الخانة النشطة بس هي اللي عليها البطاقة، والباقي رمادي — لكل الأربع خانات */
    private static void style(Activity a, boolean chatsActive, boolean contactsActive,
                              boolean settingsActive, boolean profileActive) {
        /* زي مفاتيح لوحة الاتصال: خلية غامقة، والتاب النشط كبسولة أفتح تحته */
        int pill = 0;
        try {
            pill = a.getResources().getIdentifier("nav_capsule", "drawable", a.getPackageName());
        } catch (Throwable t) {
            pill = 0;
        }
        View chats = v(a, "tabChats");
        if (chats != null) {
            chats.setBackgroundResource(chatsActive ? pill : 0);
        }
        View contacts = v(a, "tabContacts");
        if (contacts != null) {
            contacts.setBackgroundResource(contactsActive ? pill : 0);
        }
        View st = v(a, "btnSettings");
        if (st != null) {
            st.setBackgroundResource(settingsActive ? pill : 0);
        }
        View pr = v(a, "navProfile");
        if (pr != null) {
            pr.setBackgroundResource(profileActive ? pill : 0);
        }
        tint(a, "navChatsIcon", "navChatsLabel", chatsActive);
        tint(a, "navContactsIcon", "navContactsLabel", contactsActive);
        tint(a, "navSettingsIcon", "navSettingsLabel", settingsActive);
        View pl = v(a, "navProfileLabel");
        if (pl instanceof TextView) {
            ((TextView) pl).setTextColor(profileActive ? ACTIVE : IDLE);
        }
    }

    /** آخر مجموع غير مقروء اتحسب على شاشة المحادثات، عشان يفضل ظاهر على كل الشاشات */
    private static volatile int lastTotal = 0;

    /** مجموع غير المقروء من كاش المحادثات نفسه، مش رقم مكتوب */
    private static int unreadTotal(Activity a) {
        if (a.getClass() != ChatsActivity.class) {
            return lastTotal;
        }
        try {
            Field f = ChatsActivity.class.getDeclaredField("unreadCache");
            f.setAccessible(true);
            Object o = f.get(a);
            if (!(o instanceof HashMap)) {
                return 0;
            }
            int n = 0;
            for (Object val : ((HashMap) o).values()) {
                if (val instanceof Number) {
                    n += ((Number) val).intValue();
                } else if (val != null) {
                    try {
                        n += Integer.parseInt(String.valueOf(val).trim());
                    } catch (Throwable ignored) {
                    }
                }
            }
            lastTotal = n;
            return n;
        } catch (Throwable t) {
            return lastTotal;
        }
    }

    private static String initial(Activity a) {
        try {
            Store s = Store.Companion.get(a);
            if (s == null) {
                return "";
            }
            org.json.JSONObject p = s.profile();
            String name = p == null ? "" : p.optString("name", "");
            if (name.length() == 0) {
                name = p == null ? "" : p.optString("username", "");
            }
            if (name.length() == 0) {
                return "";
            }
            int i = 0;
            while (i < name.length() && Character.isWhitespace(name.charAt(i))) {
                i++;
            }
            return i < name.length() ? String.valueOf(name.charAt(i)).toUpperCase() : "";
        } catch (Throwable t) {
            return "";
        }
    }

    private static void wire(Activity act, String item, final Class<?> target) {
        View v = v(act, item);
        if (v == null) {
            return;
        }
        if (v.getTag() != null) {
            return;
        }
        v.setTag("nav");
        final Activity a = act;
        v.setOnClickListener(new View.OnClickListener() {
            public void onClick(View x) {
                try {
                    if (a.getClass() == target) {
                        return; /* نفس الشاشة: مفيش نسخة تانية */
                    }
                    Intent i = new Intent(a, target);
                    /* نفس نسخة الشاشة اللي موجودة بتترجع للمقدمة، مش نسخة جديدة كل مرة:
                       REORDER_TO_FRONT | SINGLE_TOP */
                    i.addFlags(0x20020000);
                    a.startActivity(i);
                } catch (Throwable t) {
                }
            }
        });
    }

    private static volatile boolean keepAliveOff = false;

    public static void install(Activity act) {
        try {
            if (act == null || v(act, "bottomNav") == null) {
                return;
            }
            wire(act, "tabChats", ChatsActivity.class);
            wire(act, "tabContacts", ContactsActivity.class);
            wire(act, "btnSettings", SettingsActivity.class);
            wire(act, "navProfile", ProfileActivity.class);
            Foreground.touch();
            /* مفيش إعادة استخدام لسوكيت قديم: السيرفر بيقفل الاتصال الهادي،
               والطلب اللي بعده على نفس السوكيت بيرجع "connection abort" */
            try {
                if (!keepAliveOff) {
                    keepAliveOff = true;
                    System.setProperty("http.keepAlive", "false");
                }
            } catch (Throwable t) {
            }
            UpdateRow.kick(act);
            style(act, act.getClass() == ChatsActivity.class,
                    act.getClass() == ContactsActivity.class,
                    act.getClass() == SettingsActivity.class,
                    act.getClass() == ProfileActivity.class);
            refresh(act);
        } catch (Throwable t) {
        }
    }

    public static void refresh(Activity act) {
        try {
            if (act == null || v(act, "bottomNav") == null) {
                return;
            }
            View b = v(act, "navBadge");
            if (b instanceof TextView) {
                TextView t = (TextView) b;
                int n = unreadTotal(act);
                if (n > 0) {
                    t.setText(n > 99 ? "99+" : String.valueOf(n));
                    t.setVisibility(View.VISIBLE);
                } else {
                    t.setVisibility(View.GONE);
                }
            }
            View av = v(act, "navAvatar");
            if (av instanceof TextView) {
                NavAvatar.fill((TextView) av, photo(act), initial(act));
            }
            dot(act, updNew(act));
        } catch (Throwable t) {
        }
    }

    /** صورة صاحب الحساب من نفس البروفايل اللي شاشة الملف الشخصي بتقرا منه */
    private static String photo(Activity a) {
        try {
            Store s = Store.Companion.get(a);
            if (s == null) {
                return "";
            }
            org.json.JSONObject p = s.profile();
            String v = p == null ? "" : p.optString("photo", "");
            if (v != null && v.trim().length() > 0) {
                return v.trim();
            }
        } catch (Throwable t) {
        }
        /* مفيش لينك في البروفايل: نستخدم أحدث صورة محفوظة على الجهاز، عشان التاب يتحدّث بعد التغيير */
        try {
            java.io.File best = null;
            java.io.File[] fs = a.getCacheDir().listFiles();
            if (fs != null) {
                for (int i = 0; i < fs.length; i++) {
                    java.io.File f = fs[i];
                    if (f.getName().startsWith("avatar_") && f.length() > 0L
                            && (best == null || f.lastModified() > best.lastModified())) {
                        best = f;
                    }
                }
            }
            if (best != null) {
                return best.getAbsolutePath();
            }
        } catch (Throwable t) {
        }
        return "";
    }

    private static boolean updNew(Activity a) {
        try {
            return a.getSharedPreferences("cloverchat_ui", 0).getBoolean("upd_new", false);
        } catch (Throwable t) {
            return false;
        }
    }

    /** نقطة صغيرة على أيقونة تاب الإعدادات لما يكون فيه تحديث نازل، ومن غير ما تلمس الشكل */
    private static void dot(Activity a, boolean on) {
        try {
            View icon = v(a, "navSettingsIcon");
            if (icon == null) {
                return;
            }
            android.view.ViewParent parent = icon.getParent();
            if (!(parent instanceof android.view.ViewGroup)) {
                return;
            }
            android.view.ViewGroup box = (android.view.ViewGroup) parent;
            View d = box.findViewWithTag("navDot");
            if (!on) {
                if (d != null) {
                    d.setVisibility(View.GONE);
                }
                return;
            }
            if (d == null) {
                d = new View(a);
                d.setTag("navDot");
                android.graphics.drawable.GradientDrawable g = new android.graphics.drawable.GradientDrawable();
                g.setShape(android.graphics.drawable.GradientDrawable.OVAL);
                g.setColor(0xff55e99d);
                d.setBackgroundDrawable(g);
                int size = Math.round(7 * a.getResources().getDisplayMetrics().density);
                android.widget.FrameLayout.LayoutParams lp =
                        new android.widget.FrameLayout.LayoutParams(size, size);
                lp.gravity = android.view.Gravity.TOP | android.view.Gravity.RIGHT; /* نفس اتجاه شارة غير المقروء، مش END اللي بيتقلب في RTL */
                int m = Math.round(1 * a.getResources().getDisplayMetrics().density);
                lp.topMargin = m;
                lp.rightMargin = m;
                lp.leftMargin = m;
                box.addView(d, lp);
            }
            d.setVisibility(View.VISIBLE);
        } catch (Throwable t) {
        }
    }
}
