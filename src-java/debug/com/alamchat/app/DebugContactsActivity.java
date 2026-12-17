package com.alamchat.app;

import android.app.Activity;
import android.content.ContentProviderOperation;
import android.os.Bundle;
import android.provider.ContactsContract;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

import org.json.JSONObject;

import java.util.ArrayList;

/** نسخة التطوير بس: بتحط جهة اتصال وتفتح صفوف جهات الاتصال عشان تتشوف وتتصوّر. */
public class DebugContactsActivity extends Activity {

    private static final String SEEDED = "+201234567890";
    private static final String UNKNOWN = "+201999999999";

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        LocalName.attach(this);
        try {
            if (checkSelfPermission("android.permission.WRITE_CONTACTS")
                    == android.content.pm.PackageManager.PERMISSION_GRANTED) {
                seed();
            }
        } catch (Throwable t) {
        }
        try {
            LocalName.remember("u1", SEEDED);
            LocalName.remember("u2", UNKNOWN);
        } catch (Throwable t) {
        }

        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(24, 48, 24, 24);
        box.setBackgroundColor(0xFF0D1916);
        setContentView(box);

        row(box, "u1", "Alam eldin2", "@3lm2");
        row(box, "u2", "Mona", "@mona");
        row(box, "u3", "No Number", "@nonum");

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
            parent.addView(v);
        } catch (Throwable t) {
            TextView tv = new TextView(this);
            tv.setText("row failed: " + t);
            tv.setTextColor(0xFFFF8888);
            parent.addView(tv);
        }
    }

    private void seed() {
        try {
            ArrayList<ContentProviderOperation> ops = new ArrayList<ContentProviderOperation>();
            ops.add(ContentProviderOperation.newInsert(ContactsContract.RawContacts.CONTENT_URI)
                    .withValue(ContactsContract.RawContacts.ACCOUNT_TYPE, null)
                    .withValue(ContactsContract.RawContacts.ACCOUNT_NAME, null).build());
            ops.add(ContentProviderOperation.newInsert(ContactsContract.Data.CONTENT_URI)
                    .withValueBackReference(ContactsContract.Data.RAW_CONTACT_ID, 0)
                    .withValue(ContactsContract.Data.MIMETYPE,
                            ContactsContract.CommonDataKinds.StructuredName.CONTENT_ITEM_TYPE)
                    .withValue(ContactsContract.CommonDataKinds.StructuredName.DISPLAY_NAME, "أحمد")
                    .build());
            ops.add(ContentProviderOperation.newInsert(ContactsContract.Data.CONTENT_URI)
                    .withValueBackReference(ContactsContract.Data.RAW_CONTACT_ID, 0)
                    .withValue(ContactsContract.Data.MIMETYPE,
                            ContactsContract.CommonDataKinds.Phone.CONTENT_ITEM_TYPE)
                    .withValue(ContactsContract.CommonDataKinds.Phone.NUMBER, SEEDED).build());
            getContentResolver().applyBatch(ContactsContract.AUTHORITY, ops);
        } catch (Throwable t) {
        }
    }
}
