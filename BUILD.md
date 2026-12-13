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
- [ ] versionCode/versionName bumped, signed with the app keystore, md5 recorded
- [ ] in-app what's-new entry for this versionCode: one short user-visible line per change,
      his tone, nothing about internals. No publish without it. It goes in update.json `note`
      and in the GitHub release body.
- [ ] release asset md5 == site copy md5 == build md5, verified live
- [ ] QA.md self-review with a plain "what I did NOT verify" line

## Next build (not built yet)
- First item: read receipts must not read the token on the main thread. The exact smali
  edit and the retry-once logic are in `NOTES-v165-receipts.md`. It goes out batched with
  whatever he reports next, not on its own.
