package com.alamchat.app;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import org.json.JSONObject;

/**
 * نسخة التطوير بس: بتفتح شاشة جهات الاتصال الحقيقية بصفوف مخترعة عشان تتشوف وتتصوّر.
 * الشاشة نفسها (الهيدر + العنوان + شريط التنقل) هي شاشة التطبيق، والصفوف بس هي اللي وهمية.
 */
public class DebugContactsActivity extends Activity {

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        LocalName.attach(this);
        try {
            int layout = getResources().getIdentifier("activity_contacts", "layout", getPackageName());
            setContentView(layout);
        } catch (Throwable t) {
            return;
        }

        LinearLayout list = null;
        try {
            int id = getResources().getIdentifier("contactsList", "id", getPackageName());
            list = id == 0 ? null : (LinearLayout) findViewById(id);
        } catch (Throwable t) {
        }
        if (list != null) {
            /* اسم مستعار مخترع: صورة المتجر عامة، فمينفعش يظهر فيها اسم/يوزرنيم حقيقي */
            row(list, "u1", "Salma Adel", "@salma_d");
            row(list, "u2", "Mona Khalil", "@mona_k");
            row(list, "u3", "Youssef Hany", "@yousef_h");
            row(list, "u4", "Nour Hassan", "@nour.h");
            row(list, "u5", "Karim Fathy", "@karim_f");
            row(list, "u6", "Layla Mostafa", "@layla_m");
        }

        /* سطر المزامنة مش جزء من الصورة: بنخفيه بدل ما نقول حاجة مش حقيقية */
        try {
            int id = getResources().getIdentifier("contactsStatus", "id", getPackageName());
            View st = id == 0 ? null : findViewById(id);
            if (st != null) {
                st.setVisibility(View.GONE);
            }
        } catch (Throwable t) {
        }
        try {
            int id = getResources().getIdentifier("progress", "id", getPackageName());
            View pr = id == 0 ? null : findViewById(id);
            if (pr != null) {
                pr.setVisibility(View.GONE);
            }
        } catch (Throwable t) {
        }

        try {
            Nav.install(this);
        } catch (Throwable t) {
        }
        /* التطبيق بيعمل كده في ContactsActivity نفسها: تاب جهات الاتصال هو النشط */
        try {
            java.lang.reflect.Method m = Nav.class.getDeclaredMethod("style", Activity.class,
                    boolean.class, boolean.class, boolean.class, boolean.class);
            m.setAccessible(true);
            m.invoke(null, this, false, true, false, false);
        } catch (Throwable t) {
        }
        LocalName.banner(this);
    }

    private void row(LinearLayout parent, String uid, String name, String user) {
        try {
            int layout = getResources().getIdentifier("row_contact", "layout", getPackageName());
            View v = getLayoutInflater().inflate(layout, parent, false);
            TextView nameView = (TextView) v.findViewById(
                    getResources().getIdentifier("name", "id", getPackageName()));
            TextView userView = (TextView) v.findViewById(
                    getResources().getIdentifier("user", "id", getPackageName()));
            ImageView av = (ImageView) v.findViewById(
                    getResources().getIdentifier("av", "id", getPackageName()));
            JSONObject o = new JSONObject();
            o.put("uid", uid);
            if (nameView != null) {
                nameView.setText(LocalName.row(this, name, o));
                nameView.setTextColor(0xFFEDF5F4);
            }
            if (userView != null) {
                userView.setText(user);
                userView.setTextColor(0xFFA1B4B6);
            }
            if (av != null) {
                /* زي التطبيق: الحرف الأول في دايرة لحد ما الصورة توصل */
                AvatarFill.apply(av, "", name);
            }
            parent.addView(v);
        } catch (Throwable t) {
            TextView tv = new TextView(this);
            tv.setText("row failed: " + t);
            tv.setTextColor(0xFFFF8888);
            parent.addView(tv);
        }
    }
}
