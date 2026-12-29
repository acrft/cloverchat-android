# Building CloverChat

This repo holds the **decoded build tree** of the CloverChat Android app (package
`com.alamchat.app`) plus the scripts that turn it into a signed APK.

## Toolchain (versions used for v114–v118)

| Tool | Version | Notes |
| --- | --- | --- |
| JDK | 11 (tested 11.0.30) | any 11+ works |
| apktool | 2.9.3 | `apktool_2.9.3.jar` |
| Android build-tools | 34.0.0 | provides `zipalign` and `apksigner` |
| git | any recent | |

Put the toolchain wherever you like and point `build.sh` at it with environment
variables (see below). `tools/apktool.jar` is the default location for the jar.

## Signing key

Releases are signed with the project's own keystore, which is **not** in this
repository and is never committed. `build.sh` takes it from the environment:

```
KEYSTORE=/path/to/keystore ./build.sh out/CloverChat.apk
```

Every release must be signed with the same key so it installs over the previous
version. `apksigner verify --print-certs` on a shipped build prints:

```
SHA-1:   4D:53:F9:F5:1E:48:92:3B:F9:AD:55:C2:39:68:49:77:57:48:1D:7D
```

The keystore actually used on 2026-12-29 (`CloverChat-signing-78c7849f.keystore`,
alias `cloverchat`) has a **different** certificate from the SHA-1 above:

```
SHA-256: E8:81:16:D8:FA:35:7A:C0:9E:31:FC:36:74:32:2D:B3:DB:BB:DA:CD:A6:01:B3:75:B9:DC:C4:13:73:73:C6:C6
SHA-1:   77:5A:DA:91:64:85:27:BC:37:5F:89:25:97:B6:25:18:57:1B:FE:F3
Subject: CN=CloverChat, OU=Android, O=CloverChat, L=Alexandria, ST=Alexandria, C=EG
```

Reconcile these two before the next release: a build signed with the wrong one
of them cannot install over an app signed with the other.

Where the keystore lives: it is **not** in this repository and it is **not** in
the handoff zip. The only copies are `/downloads/CloverChat-signing-78c7849f.keystore`
and `$HOME/CloverChat-signing.keystore` inside the build sandbox, and both are
scratch: a sandbox rebuild wipes them. Keep a durable copy somewhere that is not
this machine (password manager attachment, offline backup) before relying on it
again.

## Build

```
APKTOOL_JAR=/path/to/apktool_2.9.3.jar \
BUILD_TOOLS=/path/to/build-tools/34.0.0 \
KEYSTORE=$HOME/CloverChat-signing.keystore \
./build.sh out/CloverChat-vNNN.apk
```

`build.sh` runs `apktool b`, `zipalign -p 4`, `apksigner sign`, then
`apksigner verify --print-certs`.

## Bumping the version

Edit `app/apktool.yml`:

```yaml
versionCode: 118
versionName: 3.98
```

`versionCode` must always increase, or the APK will not install over the
previous one.

## Notes on the tree

- `app/smali/` is smali, not Kotlin. Edits are made directly in smali.
- `app/original/` and `app/build/` are deliberately not committed: they are
  apktool intermediates, not source.
- The app's own notification code lives in
  `app/smali/com/alamchat/app/Notifier.smali`, `PushService.smali`,
  `ReplyReceiver.smali` and `ReadReceiver.smali`.
- Server side (not in this repo): a Cloudflare Worker `cloverchat-push` sends FCM
  messages, and Firebase rules allow a chat member to write only the `dlv`/`rd`
  receipt fields on a message.

## Release checklist (standing)
- [ ] **signer matches the installed app before shipping.** Run
      `apksigner verify --print-certs build.apk` and compare its SHA-256 with the
      signer of the build that is already on the phone (the same command on that
      APK, or `adb shell pm dump com.alamchat.app | grep -A2 signatures`).
      If the two differ, Android refuses the update as "app not installed" and
      the only way in is an uninstall, which wipes local app data. This check is
      what would have caught the 2026-12-29 build: every APK published up to
      v316 was signed with the Android **debug** key
      (`79:E4:9B:4A:94:DD:E9:9E:AD:9D:EF:14:5B:69:34:F9:CD:88:46:B1:CC:92:8E:9E:60:28:1C:79:8C:06:18:21`,
      CN=Android Debug), not with the release key, so no release-signed build
      could install over them. A debug keystore is generated per build machine
      and cannot be reproduced; if the fleet is on a debug key, either recover
      that exact keystore or plan a one-time uninstall per device.
- [ ] versionCode/versionName bumped, signed with the app keystore, md5 recorded
- [ ] in-app what's-new entry for this versionCode: one short user-visible line per change,
      his tone, nothing about internals. No publish without it. It goes in update.json `note`
      and in the GitHub release body.
- [ ] release asset md5 == site copy md5 == build md5, verified live
- [ ] QA.md self-review with a plain "what I did NOT verify" line

## Next build (not built yet)
- (empty: the receipt token fix and the skeleton both went out in v165, see
  `NOTES-v165-receipts.md` for what was done and how it was verified.)
