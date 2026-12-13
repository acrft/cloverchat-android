package com.alamchat.app;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import org.json.JSONObject;

/**
 * Messages that are already on screen when he opens a chat count as read at that moment, not only
 * the ones that arrive while he is sitting there. Without this, the other side's tick stays grey
 * until the next message lands.
 */
public final class Stamp {

    public static void onOpen(ChatActivity act) {
        try {
            if (act == null) {
                return;
            }
            LinkedHashMap<?, ?> messages = ChatActivity.access$getMessages$p(act);
            if (messages == null || messages.isEmpty()) {
                return;
            }
            String me = null;
            try {
                Store store = Store.Companion.get(act);
                me = store == null ? null : store.getUid();
            } catch (Throwable ignored) {
            }
            List<JSONObject> seen = new ArrayList<JSONObject>();
            for (Object value : messages.values()) {
                if (!(value instanceof JSONObject)) {
                    continue;
                }
                JSONObject m = (JSONObject) value;
                String uid = m.optString("uid", "");
                /* مفيش كتابة تانية لرسالة اتعلّمت خلاص، ومش بنعلّم رسايله هو */
                if (uid.length() == 0 || (me != null && me.equals(uid))) {
                    continue;
                }
                if (m.optLong("dlv", 0L) > 0L && m.optLong("rd", 0L) > 0L) {
                    continue;
                }
                seen.add(m);
            }
            if (seen.isEmpty()) {
                return;
            }
            ChatActivity.access$markReceipts(act, seen);
        } catch (Throwable ignored) {
        }
    }
}
