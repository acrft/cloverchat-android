.class public final Lcom/cloverchat/app/Handoff;
.super Ljava/lang/Object;
.source "Handoff.java"


# static fields
.field private static final REDEEM:Ljava/lang/String; = "https://cloverchat-handoff.eldinalam91.workers.dev/redeem"

.field private static final TRIED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/cloverchat/app/Handoff;->TRIED:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-static {p0, p1}, Lcom/cloverchat/app/Handoff;->work(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private static fail(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    .line 127
    new-instance v0, Lcom/cloverchat/app/Handoff$3;

    invoke-direct {v0, p0, p1}, Lcom/cloverchat/app/Handoff$3;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static read(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 175
    :cond_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 178
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-gtz v2, :cond_1

    .line 181
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 182
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0

    :cond_1
    const/4 v3, 0x0

    .line 179
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0
.end method

.method private static redeem(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 149
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "nonce"

    .line 150
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 151
    new-instance p0, Ljava/net/URL;

    const-string v1, "https://cloverchat-handoff.eldinalam91.workers.dev/redeem"

    invoke-direct {p0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const-string v1, "POST"

    .line 152
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v1, 0x3a98

    .line 153
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 154
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    .line 155
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-string v1, "content-type"

    const-string v2, "text/plain"

    .line 156
    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 158
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 159
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 160
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_0

    const/16 v2, 0x12c

    if-ge v0, v2, :cond_0

    .line 161
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p0

    .line 162
    :goto_0
    invoke-static {p0}, Lcom/cloverchat/app/Handoff;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    return-object v2

    .line 166
    :cond_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "customToken"

    const-string v1, ""

    .line 167
    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 168
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, p0

    :goto_1
    return-object v2
.end method

.method public static start(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_3

    .line 35
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 40
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handoff: nonce len="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/cloverchat/app/SessionGuard;->log(Landroid/app/Activity;Ljava/lang/String;)V

    .line 41
    sget-object v0, Lcom/cloverchat/app/Handoff;->TRIED:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string p1, "\u0627\u0644\u0631\u0627\u0628\u0637 \u062f\u0647 \u0627\u0633\u062a\u0639\u0645\u0644\u0646\u0627\u0647 \u0642\u0628\u0644 \u0643\u062f\u0647 \u2014 \u0627\u0636\u063a\u0637 \u0627\u0644\u062f\u062e\u0648\u0644 \u0639\u0628\u0631 \u0627\u0644\u0645\u0648\u0642\u0639 \u0648\u0647\u0627\u062a \u0631\u0627\u0628\u0637 \u062c\u062f\u064a\u062f"

    .line 43
    invoke-static {p0, p1}, Lcom/cloverchat/app/Handoff;->fail(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 46
    :cond_2
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cloverchat/app/Handoff$1;

    invoke-direct {v1, p0, p1}, Lcom/cloverchat/app/Handoff$1;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    .line 51
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 52
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_3
    :goto_0
    const-string p1, "handoff: empty nonce"

    .line 36
    invoke-static {p0, p1}, Lcom/cloverchat/app/SessionGuard;->log(Landroid/app/Activity;Ljava/lang/String;)V

    .line 37
    sget-object p1, Lcom/cloverchat/app/Flow;->INSTANCE:Lcom/cloverchat/app/Flow;

    invoke-virtual {p1, p0}, Lcom/cloverchat/app/Flow;->toLogin(Landroid/app/Activity;)V

    return-void
.end method

.method private static work(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 10

    const-string v0, "] tokenLen="

    const-string v1, "\u062a\u0639\u0630\u0631 \u0625\u0643\u0645\u0627\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0645\u0646 \u0627\u0644\u0645\u0648\u0642\u0639"

    const-string v2, ""

    .line 57
    :try_start_0
    invoke-static {p1}, Lcom/cloverchat/app/Handoff;->redeem(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_c

    .line 58
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_7

    .line 64
    :cond_0
    sget-object v3, Lcom/cloverchat/app/Fb;->INSTANCE:Lcom/cloverchat/app/Fb;

    invoke-virtual {v3, p1}, Lcom/cloverchat/app/Fb;->signInCustomToken(Ljava/lang/String;)Lcom/cloverchat/app/Fb$Sess;

    move-result-object p1

    if-nez p1, :cond_1

    .line 66
    invoke-static {p0, v1}, Lcom/cloverchat/app/Handoff;->fail(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    return-void

    .line 72
    :cond_1
    :try_start_1
    invoke-virtual {p1}, Lcom/cloverchat/app/Fb$Sess;->getUid()Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 73
    :try_start_2
    invoke-virtual {p1}, Lcom/cloverchat/app/Fb$Sess;->getIdToken()Ljava/lang/String;

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    goto :goto_0

    :catchall_1
    nop

    move-object v3, v2

    :goto_0
    move-object v4, v2

    :goto_1
    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v3, :cond_2

    .line 76
    :try_start_3
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_2

    const/4 v7, 0x0

    goto :goto_2

    :cond_2
    const/4 v7, 0x1

    :goto_2
    if-eqz v4, :cond_3

    .line 77
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_3

    const/4 v5, 0x0

    .line 78
    :cond_3
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "handoff uid=["

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v3, :cond_4

    move-object v3, v2

    :cond_4
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v4, :cond_5

    const/4 v3, 0x0

    goto :goto_3

    .line 79
    :cond_5
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    :goto_3
    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 78
    invoke-static {p0, v3}, Lcom/cloverchat/app/SessionGuard;->log(Landroid/app/Activity;Ljava/lang/String;)V

    if-nez v7, :cond_b

    if-eqz v5, :cond_6

    goto :goto_6

    .line 85
    :cond_6
    sget-object v3, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v3, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v3

    if-nez v3, :cond_7

    const-string p1, "\u062a\u0639\u0630\u0631 \u062d\u0641\u0638 \u0627\u0644\u062c\u0644\u0633\u0629 \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632 \u2014 \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    .line 87
    invoke-static {p0, p1}, Lcom/cloverchat/app/Handoff;->fail(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 91
    :cond_7
    invoke-virtual {v3, p1}, Lcom/cloverchat/app/Store;->saveFresh(Lcom/cloverchat/app/Fb$Sess;)V

    .line 92
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->ok(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "handoff: save did not stick"

    .line 94
    invoke-static {p0, p1}, Lcom/cloverchat/app/SessionGuard;->log(Landroid/app/Activity;Ljava/lang/String;)V

    const-string p1, "\u0627\u0644\u062f\u062e\u0648\u0644 \u0627\u062a\u0623\u0643\u062f \u0628\u0633 \u0627\u0644\u062c\u0644\u0633\u0629 \u0645\u0627\u062a\u062d\u0641\u0638\u062a\u0634 \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632 \u2014 \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    .line 95
    invoke-static {p0, p1}, Lcom/cloverchat/app/Handoff;->fail(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 98
    :cond_8
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->pastLogin(Landroid/content/Context;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 100
    :try_start_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v4, "saved uid=["

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_9

    goto :goto_4

    :cond_9
    invoke-virtual {v3}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v2

    :goto_4
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_a

    goto :goto_5

    :cond_a
    invoke-virtual {v3}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    :goto_5
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 100
    invoke-static {p0, p1}, Lcom/cloverchat/app/SessionGuard;->log(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 105
    :catchall_2
    :try_start_5
    sget-object p1, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    invoke-virtual {v3}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Lcom/cloverchat/app/Fs;->profile(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 108
    :catchall_3
    :try_start_6
    new-instance p1, Lcom/cloverchat/app/Handoff$2;

    invoke-direct {p1, p0}, Lcom/cloverchat/app/Handoff$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_9

    :cond_b
    :goto_6
    const-string p1, "\u0627\u0644\u062f\u062e\u0648\u0644 \u0645\u0643\u062a\u0645\u0644\u0634 \u0645\u0646 \u0646\u0627\u062d\u064a\u0629 \u0627\u0644\u062d\u0633\u0627\u0628 \u2014 \u0627\u0636\u063a\u0637 \u0627\u0644\u062f\u062e\u0648\u0644 \u0639\u0628\u0631 \u0627\u0644\u0645\u0648\u0642\u0639 \u062a\u0627\u0646\u064a"

    .line 82
    invoke-static {p0, p1}, Lcom/cloverchat/app/Handoff;->fail(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :cond_c
    :goto_7
    const-string p1, "handoff: redeem returned no custom token"

    .line 59
    invoke-static {p0, p1}, Lcom/cloverchat/app/SessionGuard;->log(Landroid/app/Activity;Ljava/lang/String;)V

    const-string p1, "\u0627\u0644\u0631\u0627\u0628\u0637 \u062f\u0647 \u0645\u0634 \u0635\u0627\u0644\u062d \u062e\u0644\u0627\u0635 \u2014 \u0627\u0636\u063a\u0637 \u0627\u0644\u062f\u062e\u0648\u0644 \u0639\u0628\u0631 \u0627\u0644\u0645\u0648\u0642\u0639 \u0648\u0647\u0627\u062a \u0631\u0627\u0628\u0637 \u062c\u062f\u064a\u062f"

    .line 61
    invoke-static {p0, p1}, Lcom/cloverchat/app/Handoff;->fail(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    return-void

    :catchall_4
    move-exception p1

    .line 121
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_e

    .line 122
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_8

    :cond_d
    move-object v1, p1

    :cond_e
    :goto_8
    invoke-static {p0, v1}, Lcom/cloverchat/app/Handoff;->fail(Landroid/app/Activity;Ljava/lang/String;)V

    :goto_9
    return-void
.end method
