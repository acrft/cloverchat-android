package com.alamchat.app;

import android.util.Log;

/**
 * علامات وقت للثلاث مسارات اللي بيشتكي منها: الفتح البارد للقايمة، فتح المحادثة،
 * والرجوع للقايمة. كل علامة بتطبع في logcat بالتانى CCPERF ومعاها الميلي ثانية
 * من بداية المسار، عشان الأرقام تيجي من تشغيل حقيقي مش من تخمين.
 *
 * الاستخدام من الـsmali بدون أي ريجستر: invoke-static {}, Perf->coldBegin()V وهكذا.
 */
public final class Perf {

    public static final String TAG = "CCPERF";

    private static final java.util.HashMap<String, Long> START = new java.util.HashMap<String, Long>();

    private Perf() {
    }

    private static synchronized void begin(String key, String label) {
        START.put(key, Long.valueOf(System.nanoTime()));
        Log.i(TAG, label + " 0ms");
    }

    private static synchronized void mark(String key, String label) {
        Long t = START.get(key);
        long ms = t == null ? -1L : (System.nanoTime() - t.longValue()) / 1000000L;
        Log.i(TAG, label + " " + ms + "ms");
    }

    /* الفتح البارد: من أول onCreate لحد ما القايمة اترسمت */
    public static void coldBegin() {
        begin("cold", "cold.begin");
    }

    public static void coldFonts() {
        mark("cold", "cold.fonts");
    }

    public static void coldList() {
        mark("cold", "cold.list");
    }

    /* قراءة كاش المحادثات من القرص (بتشتغل في ثريد، الرقم بيوري تكلفتها) */
    public static void hydrateBegin() {
        begin("hydrate", "hydrate.begin");
    }

    public static void hydrateRead() {
        mark("hydrate", "hydrate.disk");
    }

    /* فتح محادثة: الشغل اللي على الـUI thread قبل ما الثريد يبدأ */
    public static void chatBegin() {
        begin("chat", "chat.begin");
    }

    public static void chatSync() {
        mark("chat", "chat.sync");
    }

    /* الرجوع للقايمة */
    public static void resumeBegin() {
        begin("resume", "resume.begin");
    }

    public static void resumeList() {
        mark("resume", "resume.list");
    }
}
