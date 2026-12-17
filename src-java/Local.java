package com.alamchat.app;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.os.Handler;
import android.os.Looper;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.util.ArrayList;
import java.util.List;

/**
 * قاعدة البيانات المحلية: الشاتس والرسايد بتتخزن على الجهاز في مجلد databases
 * (مش الكاش، فمش بتتمسح مع ضغط المساحة)، وكل حساب ليه ملف لوحده.
 * الرسايل اللي بتتبعت والنت مقطوع بتتقعد هنا بحالة pending وتطلع لوحدها لما النت يرجع.
 */
public final class Local {

    public static final String SENT = "sent";
    public static final String PENDING = "pending";
    public static final String FAILED = "failed";

    private static final int KEEP_PER_CHAT = 200;
    private static final int VERSION = 1;

    private static Local open;
    private static Db db;

    private Local() {
    }

    public static final class Chat {
        public String id = "";
        public String name = "";
        public String photo = "";
        public String lastText = "";
        public long lastTs;
        public int unread;
    }

    public static final class Msg {
        public String id = "";
        public String chatId = "";
        public int dir;
        public String body = "";
        public long ts;
        public String state = SENT;
    }

    private static final class Db extends SQLiteOpenHelper {
        Db(Context c, String name) {
            super(c, name, null, VERSION);
        }

        public void onCreate(SQLiteDatabase d) {
            d.execSQL("CREATE TABLE IF NOT EXISTS chat (id TEXT PRIMARY KEY, name TEXT, photo TEXT,"
                    + " last_text TEXT, last_ts INTEGER, unread INTEGER)");
            d.execSQL("CREATE TABLE IF NOT EXISTS msg (id TEXT PRIMARY KEY, chat_id TEXT, dir INTEGER,"
                    + " body TEXT, ts INTEGER, state TEXT)");
            d.execSQL("CREATE INDEX IF NOT EXISTS msg_chat ON msg (chat_id, ts)");
        }

        public void onUpgrade(SQLiteDatabase d, int from, int to) {
        }
    }

    /** لازم تتنده مرة واحدة بعد ما نعرف مين الحساب. */
    public static synchronized void use(Context c, String uid) {
        try {
            String u = uid == null ? "" : uid.trim();
            if (u.length() == 0) {
                u = "anon";
            }
            String name = "chats-" + u.replaceAll("[^A-Za-z0-9_-]", "_") + ".db";
            if (db != null && name.equals(db.getDatabaseName())) {
                return;
            }
            if (db != null) {
                try {
                    db.close();
                } catch (Throwable t) {
                }
            }
            db = new Db(c.getApplicationContext(), name);
            open = null;
        } catch (Throwable t) {
        }
    }

    private static SQLiteDatabase w() {
        return db == null ? null : db.getWritableDatabase();
    }

    public static void saveChats(List<Chat> rows) {
        try {
            SQLiteDatabase d = w();
            if (d == null || rows == null) {
                return;
            }
            d.beginTransaction();
            for (Chat c : rows) {
                ContentValues v = new ContentValues();
                v.put("id", c.id);
                v.put("name", c.name);
                v.put("photo", c.photo);
                v.put("last_text", c.lastText);
                v.put("last_ts", c.lastTs);
                v.put("unread", c.unread);
                d.insertWithOnConflict("chat", null, v, SQLiteDatabase.CONFLICT_REPLACE);
            }
            d.setTransactionSuccessful();
            d.endTransaction();
        } catch (Throwable t) {
        }
    }

    public static List<Chat> chats() {
        List<Chat> out = new ArrayList<Chat>();
        try {
            SQLiteDatabase d = w();
            if (d == null) {
                return out;
            }
            Cursor c = d.rawQuery("SELECT id, name, photo, last_text, last_ts, unread FROM chat"
                    + " ORDER BY last_ts DESC", null);
            while (c.moveToNext()) {
                Chat ch = new Chat();
                ch.id = c.getString(0);
                ch.name = c.getString(1);
                ch.photo = c.getString(2);
                ch.lastText = c.getString(3);
                ch.lastTs = c.getLong(4);
                ch.unread = c.getInt(5);
                out.add(ch);
            }
            c.close();
        } catch (Throwable t) {
        }
        return out;
    }

    public static void saveMsg(Msg m) {
        try {
            SQLiteDatabase d = w();
            if (d == null || m == null || m.id == null || m.id.length() == 0) {
                return;
            }
            ContentValues v = new ContentValues();
            v.put("id", m.id);
            v.put("chat_id", m.chatId);
            v.put("dir", m.dir);
            v.put("body", m.body);
            v.put("ts", m.ts);
            v.put("state", m.state);
            d.insertWithOnConflict("msg", null, v, SQLiteDatabase.CONFLICT_REPLACE);
            trim(m.chatId);
        } catch (Throwable t) {
        }
    }

    /** آخر N رسالة لكل شات، والباقي بيتشال عشان الملف مياكلش مساحة. */
    private static void trim(String chatId) {
        try {
            SQLiteDatabase d = w();
            if (d == null) {
                return;
            }
            d.execSQL("DELETE FROM msg WHERE chat_id = ? AND id NOT IN (SELECT id FROM msg"
                    + " WHERE chat_id = ? ORDER BY ts DESC LIMIT " + KEEP_PER_CHAT + ")"
                    + " AND state = 'sent'", new Object[]{chatId, chatId});
        } catch (Throwable t) {
        }
    }

    public static List<Msg> msgs(String chatId, int limit) {
        List<Msg> out = new ArrayList<Msg>();
        try {
            SQLiteDatabase d = w();
            if (d == null) {
                return out;
            }
            Cursor c = d.rawQuery("SELECT id, chat_id, dir, body, ts, state FROM msg WHERE chat_id = ?"
                    + " ORDER BY ts DESC LIMIT " + Math.max(1, limit), new String[]{chatId});
            while (c.moveToNext()) {
                Msg m = new Msg();
                m.id = c.getString(0);
                m.chatId = c.getString(1);
                m.dir = c.getInt(2);
                m.body = c.getString(3);
                m.ts = c.getLong(4);
                m.state = c.getString(5);
                out.add(0, m);
            }
            c.close();
        } catch (Throwable t) {
        }
        return out;
    }

    public static List<Msg> outbox() {
        List<Msg> out = new ArrayList<Msg>();
        try {
            SQLiteDatabase d = w();
            if (d == null) {
                return out;
            }
            Cursor c = d.rawQuery("SELECT id, chat_id, dir, body, ts, state FROM msg WHERE state = ?"
                    + " ORDER BY ts", new String[]{PENDING});
            while (c.moveToNext()) {
                Msg m = new Msg();
                m.id = c.getString(0);
                m.chatId = c.getString(1);
                m.dir = c.getInt(2);
                m.body = c.getString(3);
                m.ts = c.getLong(4);
                m.state = c.getString(5);
                out.add(m);
            }
            c.close();
        } catch (Throwable t) {
        }
        return out;
    }

    public static void state(String id, String state) {
        try {
            SQLiteDatabase d = w();
            if (d == null) {
                return;
            }
            ContentValues v = new ContentValues();
            v.put("state", state);
            d.update("msg", v, "id = ?", new String[]{id});
        } catch (Throwable t) {
        }
    }

    public static void drop(String id) {
        try {
            SQLiteDatabase d = w();
            if (d != null) {
                d.delete("msg", "id = ?", new String[]{id});
            }
        } catch (Throwable t) {
        }
    }

    /** مسح كل حاجة لما الحساب يخرج، عشان حساب ميشوفش بيانات حساب تاني. */
    public static synchronized void wipe(Context c, String uid) {
        try {
            if (db != null) {
                db.close();
                db = null;
            }
            String u = uid == null ? "" : uid.trim();
            if (u.length() == 0) {
                u = "anon";
            }
            File f = c.getDatabasePath("chats-" + u.replaceAll("[^A-Za-z0-9_-]", "_") + ".db");
            if (f != null && f.exists()) {
                SQLiteDatabase.deleteDatabase(f);
            }
        } catch (Throwable t) {
        }
    }

    static void onMain(Runnable r) {
        try {
            new Handler(Looper.getMainLooper()).post(r);
        } catch (Throwable t) {
        }
    }

    static String str(JSONObject o, String k, String d) {
        try {
            String s = o.optString(k, d);
            return s == null ? d : s;
        } catch (Throwable t) {
            return d;
        }
    }

    static JSONArray arr(String json) {
        try {
            return new JSONArray(json == null ? "[]" : json);
        } catch (Throwable t) {
            return new JSONArray();
        }
    }
}
