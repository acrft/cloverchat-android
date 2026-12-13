package com.alamchat.app;

/**
 * حارس الكاش: بيمنع أي رد فاضي من السيرفر إنه يمسح القائمة اللي متخزنة على الجهاز.
 * الكاش نفسه في Cache (ملفات لكل uid) — ده بس بيفرّق بين "السيرفر قال مفيش حاجة"
 * و"مفيش رد لسه".
 */
public final class ChatCache {

    private ChatCache() {
    }

    /**
     * root event بدون data = مفيش رد (توكن قديم / الشبكة قطعت / العقدة لسه مش موجودة)،
     * مش إن الحساب ملوش شاتس. الرد الحقيقي بييجي String فيه أقواس {}.
     */
    public static boolean noAnswer(String path, String data) {
        try {
            String p = path == null ? "" : path.trim();
            if (p.length() != 0) {
                return false;
            }
            if (data == null) {
                return true;
            }
            String d = data.trim();
            return d.length() == 0 || d.equals("null");
        } catch (Throwable t) {
            return false;
        }
    }
}
