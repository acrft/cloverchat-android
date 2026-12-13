# First item for the next build: read receipts must not read the token on the main thread

Written 13 Dec 2026, after the token audit of the whole app. Not built yet: v164 is the
live build and he is testing it. This file is the recipe so the edit does not have to be
re-derived. AuthLinkActivity is deliberately left alone (its read happens right after a
sign-in, when the token was just minted).

## The defect, named exactly

Writer: `ChatActivity.markReceipts(List)` reads `store.token()`.
Reader: the two threads it starts, `ChatActivity$$ExternalSyntheticLambda1/2`, which call
`ChatActivity.markReceipts$lambda$24/25` → `Fs.patchField(path, token, "dlv" | "rd", now)`.

Why it is on the main thread: the message event handler is wrapped in
`UiKt.ui(activity, Function0)` (`ChatActivity.smali`, the `onMessageEvent` body), so
`access$markReceipts` → `markReceipts` runs on the UI thread. `Store.token()` refreshes
synchronously when the cached idToken is expired or empty. On the main thread Android
refuses that network call, the exception is swallowed by `token()`'s own try/catch, and
the method returns null. `Fs.patchField` then gets a null token: `checkNotNullParameter`
throws inside the worker thread's try/catch, which returns silently.

What the user sees: nothing. No crash, no toast. Read receipts (`dlv`/`rd`) just do not
land for messages that arrive while the token is expired. They resume on the next event
after a refresh.

## The fix

The token must be read on the worker that writes the receipt, and that worker must be able
to refresh. So the threads carry the `Store`, not a token string. `markReceipts` stops
reading the token entirely.

### 1. `ChatActivity.markReceipts` — drop the read, pass the store

Current (around line 831):

    invoke-virtual {v0}, Lcom/alamchat/app/Store;->token()Ljava/lang/String;
    move-result-object v0

Delete both lines. `v0` already holds the `Store` from the null-check block above it, so
it stays the `Store` and nothing else in the method changes type. Then the two thread
constructions pass `v0` where they used to pass the token:

    new-instance v7, Ljava/lang/Thread;
    new-instance v10, Lcom/alamchat/app/ChatActivity$$ExternalSyntheticLambda1;
    invoke-direct {v10, v6, v0}, Lcom/alamchat/app/ChatActivity$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-direct {v7, v10}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

becomes the same block with the constructor descriptor `(Ljava/lang/String;Lcom/alamchat/app/Store;)V`.
Same for the `rd` block with `...ExternalSyntheticLambda2`.

Register note: `v0` is a `Store` on every path that reaches these blocks (`:cond_0` moves
null into it only when the store itself was null, and then the method throws first). No
register is reused with two types.

### 2. The two synthetic lambda classes

`ChatActivity$$ExternalSyntheticLambda1.smali` and `...Lambda2.smali`, three lines each:

- field: `.field public final synthetic f$1:Ljava/lang/String;` →
  `.field public final synthetic f$1:Lcom/alamchat/app/Store;`
- constructor: `.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;)V`
  → `<init>(Ljava/lang/String;Lcom/alamchat/app/Store;)V` (the `iput-object` lines are unchanged)
- `run()`: the `iget-object v1, ...->f$1:Ljava/lang/String;` becomes
  `...f$1:Lcom/alamchat/app/Store;`, and the `invoke-static` descriptor becomes
  `(Ljava/lang/String;Lcom/alamchat/app/Store;)V`

### 3. The two r8 forwarders

`ChatActivity.$r8$lambda$cf8EhY_J2TzgrqNmunS86nGn4X0` (→ `markReceipts$lambda$24`) and
`$r8$lambda$G3NGgnj3iUq6drLr-Ptn-qtC9eM` (→ `markReceipts$lambda$25`): change the second
parameter and the forwarder's descriptor from `Ljava/lang/String;` to
`Lcom/alamchat/app/Store;`. Bodies unchanged.

### 4. `markReceipts$lambda$24` / `$25` become thin

    .method private static final markReceipts$lambda$24(Ljava/lang/String;Lcom/alamchat/app/Store;)V
        .locals 1

        const-string v0, "dlv"
        invoke-static {p0, p1, v0}, Lcom/alamchat/app/ChatActivity;->receiptWrite(Ljava/lang/String;Lcom/alamchat/app/Store;Ljava/lang/String;)V

        return-void
    .end method

`$25` is identical with `"rd"`. (Keep `checkNotNullParameter` on `$path` and `$store` if
you prefer to mirror the original; the helper checks them anyway.)

### 5. New helper `ChatActivity.receiptWrite`

Token order: cached → one refresh → one retry after a pause → give up silently.
Never `token()` on the main thread, because this only ever runs inside the receipt thread.

    .method private static final receiptWrite(Ljava/lang/String;Lcom/alamchat/app/Store;Ljava/lang/String;)V
        .locals 9

        const-string v0, "path"
        invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
        const-string v0, "store"
        invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
        const-string v0, "field"
        invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

        :try_start_0
        invoke-virtual {p1}, Lcom/alamchat/app/Store;->getIdToken()Ljava/lang/String;
        move-result-object v0

        move-object v1, v0
        check-cast v1, Ljava/lang/CharSequence;
        invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z
        move-result v1
        if-nez v1, :have

        invoke-virtual {p1}, Lcom/alamchat/app/Store;->token()Ljava/lang/String;
        move-result-object v0

        move-object v1, v0
        check-cast v1, Ljava/lang/CharSequence;
        invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z
        move-result v1
        if-nez v1, :have

        const-wide/16 v7, 0x258
        invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V

        invoke-virtual {p1}, Lcom/alamchat/app/Store;->token()Ljava/lang/String;
        move-result-object v0

        move-object v1, v0
        check-cast v1, Ljava/lang/CharSequence;
        invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z
        move-result v1
        if-nez v1, :have

        return-void

        :have
        sget-object v1, Lcom/alamchat/app/Fs;->INSTANCE:Lcom/alamchat/app/Fs;
        invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
        move-result-wide v5
        move-object v2, p0
        move-object v3, v0
        move-object v4, p2
        invoke-virtual/range {v1 .. v6}, Lcom/alamchat/app/Fs;->patchField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
        :try_end_0
        .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

        :catch_0
        return-void
    .end method

Register notes for this method, from the v154 lesson:
- `v0` stays a `String` on every path. The blank check uses `v1` as the CharSequence
  copy and then as the int result; `v0` is never cast in place, so passing it to
  `patchField` verifies.
- `v7:v8` is only used for the sleep constant, before the `:have` block, so nothing live
  is clobbered.
- `v1..v6` are assigned only at `:have`, in the order `patchField` needs. `move-result-wide v5`
  writes the pair `v5:v6`, which is why `.locals` is 9.
- If the assembler complains about the `:try_start_0`/`:catch_0` range, drop the
  try/catch entirely: `Fs.patchField` already swallows its own failures, and
  `Thread.sleep` inside a thread whose interruption nobody handles is safe to leave bare.

## Guard so this cannot come back

Add to the build script next to the other dex guards:

    if grep -q 'Store;->token' app/smali/com/alamchat/app/ChatActivity.smali; then
      echo "FAIL: ChatActivity reads Store.token() again; receipts must read the token on the worker"; exit 1
    fi

After the edit, `grep -rn 'Store;->token' app/smali/com/alamchat/app/ChatActivity.smali`
must be empty, and `receiptWrite` must be the only caller of `Fs.patchField` from that file.

## Verification before the build is sent

1. Assemble with `build_classes2.sh`, then decode the built APK with `apktool d` and check:
   `receiptWrite` exists, `patchField` is called only from it, `ChatActivity.markReceipts`
   contains no `Store->token`, and both synthetic lambdas carry the `Store` field.
2. Registers: every insert point checked against the live values around it, as after v154.
   The verifier rejects the whole class, not the method.
3. On the device: send a message from the other account while the app has been idle long
   enough for the token to be stale (over an hour), and confirm the sender sees the
   receipt without any toast or delay on this side.
