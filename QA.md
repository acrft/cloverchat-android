# QA list

Every build gets a self-review pass before it goes out. What was checked, what it proves, and what still needs a phone.

## Harnesses (run on the host, no device)

| Suite | Checks | Covers |
| --- | --- | --- |
| `harness/run.sh` | 15 | notification icon/avatar paths, action buttons survive the post, settings update row present, tag parsing |
| `harness/tags.sh` | 4 | one tag per message, tag carries the chat id, clear scoping, null id |
| `harness/updatetest.sh` | 12 states | `UpdateRow` against a local HTTP server: newer / same / older / no apk / no version / garbage / 404 / dead host, download 200 and 404, md5 compute and mismatch |

## Standing checks before every release

1. Every new class compiled (ecj -> d8 -> classes2.dex), never hand-written smali.
2. Every call into a new class wrapped in `catch (Throwable)` so a class-load failure cannot take a screen down.
3. No smali register shared across branches with different types (v117/v118 lesson).
4. `apksigner verify` passes and the certificate SHA-1 matches the official key.
5. `aapt2 dump badging` reports the expected versionCode/versionName.
6. md5 of the built APK recorded and matched after upload.
7. Arabic strings render right-to-left and are not truncated.

## Still unverified without a device

- Notification action buttons actually firing on Samsung (One UI) after the app is swiped away.
- The 5-second fallback re-post not fighting the system on a device with aggressive battery management.
- In-app update install flow end to end (download -> package installer -> install).
