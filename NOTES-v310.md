# v310 (5.90) — Clover AI messages cached on the device

Two changes, one build.

## 1. Clover AI chat is cached on the device like every other chat

`Cache` already had `saveAi`/`loadAi` (an `ai.json` per account, the same shape the
server list returns: `id -> {role, content, time, replyTo}`), but only the history
load ever wrote it, and it overwrote the file with whatever the server returned.
Turns sent in the session lived only in memory until the next successful load.

- `src-java/AiCache.java` (new, compiled to smali for this build, see below):
  - `saveBubble(ctx, uid, role, bubble)` — writes one turn into `ai.json`.
  - `mergeSave(ctx, uid, remote)` — union of the device file and the server list,
    server wins on the same id, so local turns are never dropped by a load.
  - `merge` / `entry` / `keyOf` / `cap` — pure helpers; the file keeps the newest
    500 turns, like the site's `aiMsgs.slice(-300)`.
  - All disk work runs on one background thread (never the UI thread), so the
    order of writes is the order of the events.
- Call sites (smali):
  - `ChatActivity$loadAiHistory$1` — `Cache.saveAi` → `AiCache.mergeSave`.
  - `ChatActivity$sendAi$1$1` — after the user bubble is added, `saveBubble(..., "user", ...)`.
  - `ChatActivity$sendAi$1$2` — after the assistant bubble is added, `saveBubble(..., "assistant", ...)`.
- Delete already re-saved the AI file (`ChatActivity$confirmDelete$1$1`), unchanged.

Result: the AI chat opens offline with its history, and a turn sent while the
connection drops is on the device instead of only in memory.

The site already did this (`aiCacheLoad`/`aiCacheSave` in index.js, on open, on
send, on reply, on delete) — no site change was needed for the AI part.

## 2. Public room description copy

`RoomCard` (Java layer) — the global room card subtitle is now
`مجموعة عامة لجميع مستخدمي كلوفر شات.` (was `مجموعة عامة`).

## How this build was made (important)

The repo's `app/` tree was still at v301; releases v302–v309 were built from a
sandbox that was never pushed, and `src-java/RoomCard.java` did not exist here at
all. Building from the old tree would have reverted the v302–v309 fixes, so this
build starts from the **v309 release APK** decoded with apktool 2.9.3, and the
repo `app/` tree has been synced to the v310 decode. `app/smali_classes2` is now
part of the tree (it was previously rebuilt from `src-java`, which is stale).

```
apktool d -f CloverChat-v309.apk -o src        # base
# patch: AiCache*.smali added, three ChatActivity call sites, RoomCard string
# bump apktool.yml 310 / 5.90 and res/values/strings.xml app_version 5.90
apktool b -f -o out310.apk src
zipalign -f -p 4 out310.apk aligned310.apk
apksigner sign --ks <keystore> --ks-key-alias androiddebugkey ...
```

Guards that ran: the three call sites present and the old overwrite gone, both
dexes built, no class defined twice (505 app classes), no U+FFFD in the dex,
`qa/refcheck.py` clean, versionCode 310 / versionName 5.90 in the badging, the
certificate SHA-1 is the project key
`4D:53:F9:F5:1E:48:92:3B:F9:AD:55:C2:39:68:49:77:57:48:1D:7D`, and a re-decode
of the built APK differs from the v309 decode only in the files above.

Not verified: no device run (no emulator with a signed-in account). The offline
open and the dropped-connection send are verified by code path and by a JVM test
of `merge`/`entry`/`cap` only.
