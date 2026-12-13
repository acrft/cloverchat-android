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

# v154 smali patches (classes.dex)

Four inserts and two new fields in ChatsActivity; nothing removed.

## 1. Fields

```
.field private rowsGen:I
.field private rowsUid:Ljava/lang/String;
```

## 2. onCreate: capture the account the rows belong to

After `iput-object p1, ...->store`:

```
    invoke-virtual {p1}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/alamchat/app/ChatsActivity;->rowsUid:Ljava/lang/String;
    invoke-static {}, Lcom/alamchat/app/ChatRows;->gen()I
    move-result v0
    iput v0, p0, Lcom/alamchat/app/ChatsActivity;->rowsGen:I
```

## 3. seedFromMemory: seed only from this account's snapshot

At method entry: `ChatRows.maySeed(rowsUid)`; if false, return without touching the map.

## 4. persistNow: write nothing when the rows are not this account's

Before `sput-object ...->memChats`: `ChatRows.sameAccount(rowsUid, rowsGen, liveUid)`; if false,
return before both the memory snapshot and the cache write. If true, `ChatRows.remember(uid, node)`
pairs the snapshot with its uid.

## 5. renderList: render only rows of the signed-in account

At method entry: `ChatRows.sameAccount(rowsUid, rowsGen, store.getUid())`; if false, clear the list,
show the progress bar and return without rendering.

## v155 fix to the onCreate insert

The v154 onCreate insert used `v0`, which already held the Activity
(`move-object v0, p0` + `check-cast v0, Activity`) and is used later by `Flow.toLogin(Activity)`.
Writing a String into it makes the verifier reject the whole class, so the app crashed on open.

`onCreate` is now `.locals 5` and the insert uses `v4`; `v0` keeps the Activity.

## v156 change to the renderList guard

The stale branch no longer clears the list or touches the progress bar; it returns.
A guard that cannot prove the rows are foreign must not be able to blank a list.
