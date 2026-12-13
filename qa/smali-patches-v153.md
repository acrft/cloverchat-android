# v153 smali patches (classes.dex)

Both edits are inserts only; nothing existing was removed or reordered.

## 1. ChatsActivity.onListEvent — keep the list when the server sends no answer

Inserted right after `.locals 6`:

```
    invoke-static {p1, p2}, Lcom/alamchat/app/ChatCache;->noAnswer(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :cache_keep
    return-void
    :cache_keep
```

Why: the handler's first branch clears `chats` on any root event. A root event with
`data == null` is "no answer" (stale token, dropped connection, missing node), not
"this account has no chats" — the server sends `{}` for that. Without the guard the
hydrated cache is wiped and the screen goes blank until the next successful poll.

## 2. ChatsActivity.persistNow$lambda$24 — never save an empty cache file

Inserted after the two `checkNotNullParameter` calls:

```
    invoke-virtual {p2}, Lorg/json/JSONObject;->length()I
    move-result v0
    if-eqz v0, :cache_save
    return-void
    :cache_save
```

Why: an empty node written over the per-uid cache file destroys the only copy of the
list. An empty cache is the same as no cache, so skipping the write loses nothing.

Helper: `src-java/ChatCache.java` (`noAnswer`), tested by `/tmp/harness/src/CacheGuardTest.java`
(10 cases).
