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

## v130 (4.10) pass

- **Live update check, GitHub path:** ran the shipped `UpdateRow.fetch()` off-device against the real `api.github.com/repos/acrft/cloverchat-android/releases/latest`. From a v129 install: `state=1 tag=v130 name=[4.10] apk=[.../releases/download/v130/CloverChat-v130.apk] md5=[86eb9dfa...]` in 737 ms. From a v130 install: `state=0`.
- **Live update check, site fallback:** ran `UpdateRow.fromSite()` against the live `https://cloverchat.github.io/update.json`: `state=1` with the site APK URL and the same md5.
- **Dex guard:** `build.sh`/the build refuses to package `classes2.dex` unless it contains the new source constant, so a stale dex cannot ship silently (this caught a real stale-dex build during v130).
- **Signature, version, md5:** `apksigner verify` SHA-1 `4d53f9f5...1d7d`, `versionCode 130`, `versionName 4.10`, md5 `86eb9dfa12f851078d5429acda32df35`.
- **Notification regression:** `harness/tags.sh` 4/4 (notification classes unchanged in this build).

## Rules check (before the repo went public)

- Firestore and RTDB rules both require `request.auth != null` on every path; no unauthenticated read or write. Phone data is locked to its owner in both.
