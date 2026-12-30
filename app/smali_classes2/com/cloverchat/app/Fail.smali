.class public final Lcom/cloverchat/app/Fail;
.super Ljava/lang/Object;
.source "Fail.java"


# static fields
.field private static final AUTH:I = 0x2

.field private static final NET:I = 0x1

.field private static final OTHER:I = 0x3

.field static volatile lastRaw:Ljava/lang/String; = ""

.field private static volatile lastSaid:Ljava/lang/String; = ""

.field private static volatile lastSaidAt:J

.field private static volatile pending:Ljava/lang/String;

.field private static volatile pendingAt:J

.field private static volatile pendingQuiet:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static code(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 6

    const-string v0, "429"

    const-string v1, "OTHER"

    if-nez p0, :cond_0

    return-object v1

    .line 115
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v2, ""

    .line 117
    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 118
    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_e

    const-string v4, "\u0645\u062d\u0627\u0648\u0644\u0627\u062a \u0643\u062a\u064a\u0631"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_e

    const-string v4, "too many"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto/16 :goto_4

    .line 121
    :cond_2
    instance-of v0, p0, Ljava/net/UnknownHostException;

    if-nez v0, :cond_d

    .line 122
    instance-of v0, p0, Ljava/net/ConnectException;

    if-nez v0, :cond_d

    .line 123
    instance-of v0, p0, Ljava/net/SocketTimeoutException;

    if-nez v0, :cond_d

    .line 124
    instance-of v0, p0, Ljava/io/IOException;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "403"

    const-string v5, "401"

    if-eqz v0, :cond_3

    :try_start_1
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_3
    const-string v0, "unable to resolve host"

    .line 125
    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, "timeout"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, "timed out"

    .line 126
    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, "econnrefused"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto/16 :goto_3

    .line 129
    :cond_4
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "unauthorized"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "unauthenticated"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "invalid credential"

    .line 130
    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "token expired"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "id token"

    .line 131
    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    .line 134
    :cond_5
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "permission denied"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "permission_denied"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_1

    .line 137
    :cond_6
    instance-of p0, p0, Lorg/json/JSONException;

    if-nez p0, :cond_a

    const-string p0, "json"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_a

    const-string p0, "parse"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_a

    const-string p0, "end of input"

    .line 138
    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_a

    const-string p0, "expected"

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_7

    goto :goto_0

    .line 141
    :cond_7
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x20

    .line 142
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v2, 0x0

    if-lez v0, :cond_8

    .line 144
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 146
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "OTHER:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x12

    if-le v3, v4, :cond_9

    invoke-virtual {p0, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_9
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    :cond_a
    :goto_0
    const-string p0, "PARSE"

    return-object p0

    :cond_b
    :goto_1
    return-object v4

    :cond_c
    :goto_2
    return-object v5

    :cond_d
    :goto_3
    const-string p0, "NET"

    return-object p0

    :cond_e
    :goto_4
    return-object v0

    :catchall_0
    return-object v1
.end method

.method public static contacts()V
    .locals 1

    const-string v0, "\u0645\u0641\u064a\u0634 \u0646\u062a. \u0627\u0644\u0645\u0632\u0627\u0645\u0646\u0629 \u0645\u0627 \u062a\u0645\u062a\u0634"

    .line 239
    invoke-static {v0}, Lcom/cloverchat/app/Fail;->setQuiet(Ljava/lang/String;)V

    return-void
.end method

.method public static contacts(Ljava/lang/Throwable;)V
    .locals 1

    .line 234
    invoke-static {p0}, Lcom/cloverchat/app/Fail;->kind(Ljava/lang/Throwable;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "\u0645\u0641\u064a\u0634 \u0646\u062a. \u0627\u0644\u0645\u0632\u0627\u0645\u0646\u0629 \u0645\u0627 \u062a\u0645\u062a\u0634"

    goto :goto_0

    :cond_0
    const-string p0, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u0632\u0627\u0645\u0646 \u062c\u0647\u0627\u062a \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u062f\u0644\u0648\u0642\u062a\u064a\u060c \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    :goto_0
    invoke-static {p0}, Lcom/cloverchat/app/Fail;->setQuiet(Ljava/lang/String;)V

    return-void
.end method

.method public static contactsPermission()V
    .locals 1

    const-string v0, "\u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0645\u0634 \u0645\u0633\u0645\u0648\u062d \u0644\u0647 \u064a\u0642\u0631\u0627 \u062c\u0647\u0627\u062a \u0627\u0644\u0627\u062a\u0635\u0627\u0644. \u0627\u0633\u0645\u062d \u0644\u0647 \u0645\u0646 \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0646\u0638\u0627\u0645"

    .line 244
    invoke-static {v0}, Lcom/cloverchat/app/Fail;->set(Ljava/lang/String;)V

    return-void
.end method

.method public static delete(Ljava/lang/Throwable;)V
    .locals 1

    .line 86
    invoke-static {p0}, Lcom/cloverchat/app/Fail;->kind(Ljava/lang/Throwable;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "\u0645\u0641\u064a\u0634 \u0646\u062a. \u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u0645\u0627 \u0627\u062a\u062d\u0630\u0641\u062a\u0634\u060c \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "\u0627\u0644\u062c\u0644\u0633\u0629 \u0627\u0646\u062a\u0647\u062a. \u0633\u062c\u0651\u0644 \u062f\u062e\u0648\u0644 \u062a\u0627\u0646\u064a"

    goto :goto_0

    :cond_1
    const-string p0, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u062d\u0630\u0641 \u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u062f\u0644\u0648\u0642\u062a\u064a\u060c \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    .line 87
    :goto_0
    invoke-static {p0}, Lcom/cloverchat/app/Fail;->set(Ljava/lang/String;)V

    return-void
.end method

.method public static drain(Landroid/app/Activity;)V
    .locals 9

    .line 284
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Fail;->pending:Ljava/lang/String;

    if-eqz p0, :cond_5

    if-nez v0, :cond_0

    goto :goto_0

    .line 289
    :cond_0
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->ok(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 290
    sput-object v2, Lcom/cloverchat/app/Fail;->pending:Ljava/lang/String;

    return-void

    .line 293
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 294
    sget-wide v5, Lcom/cloverchat/app/Fail;->pendingAt:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0x4e20

    cmp-long v1, v5, v7

    if-lez v1, :cond_2

    .line 295
    sput-object v2, Lcom/cloverchat/app/Fail;->pending:Ljava/lang/String;

    return-void

    .line 298
    :cond_2
    sget-object v1, Lcom/cloverchat/app/Fail;->lastSaid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-wide v5, Lcom/cloverchat/app/Fail;->lastSaidAt:J

    sub-long v5, v3, v5

    const-wide/32 v7, 0xea60

    cmp-long v1, v5, v7

    if-gez v1, :cond_3

    .line 299
    sput-object v2, Lcom/cloverchat/app/Fail;->pending:Ljava/lang/String;

    return-void

    .line 302
    :cond_3
    sput-object v2, Lcom/cloverchat/app/Fail;->pending:Ljava/lang/String;

    .line 303
    sget-boolean v1, Lcom/cloverchat/app/Fail;->pendingQuiet:Z

    const/4 v2, 0x0

    .line 304
    sput-boolean v2, Lcom/cloverchat/app/Fail;->pendingQuiet:Z

    .line 305
    sput-object v0, Lcom/cloverchat/app/Fail;->lastSaid:Ljava/lang/String;

    .line 306
    sput-wide v3, Lcom/cloverchat/app/Fail;->lastSaidAt:J

    if-eqz v1, :cond_4

    const/4 v0, 0x1

    .line 308
    invoke-static {p0, v0}, Lcom/cloverchat/app/OfflineLine;->set(Landroid/app/Activity;Z)V

    return-void

    .line 311
    :cond_4
    invoke-static {p0, v0}, Lcom/cloverchat/app/Fail;->showDialog(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 312
    invoke-static {p0, v0}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_5
    :goto_0
    return-void
.end method

.method private static kind(Ljava/lang/Throwable;)I
    .locals 1

    .line 38
    invoke-static {p0}, Lcom/cloverchat/app/Fail;->msg(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    .line 39
    instance-of p0, p0, Ljava/io/IOException;

    if-nez p0, :cond_3

    const-string p0, "unable to resolve host"

    .line 40
    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "timeout"

    .line 41
    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "timed out"

    .line 42
    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "connect"

    .line 43
    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "network"

    .line 44
    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "econnrefused"

    .line 45
    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "unknownhost"

    .line 46
    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_1

    :cond_0
    const-string p0, "401"

    .line 49
    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2

    const-string p0, "403"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2

    const-string p0, "permission"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2

    const-string p0, "unauthenticated"

    .line 50
    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2

    const-string p0, "unauthorized"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2

    const-string p0, "id token"

    .line 51
    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2

    const-string p0, "token expired"

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x3

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x2

    return p0

    :cond_3
    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method public static list()V
    .locals 1

    const-string v0, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u062c\u064a\u0628 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0627\u062a \u062f\u0644\u0648\u0642\u062a\u064a. \u0647\u062d\u0627\u0648\u0644 \u062a\u0627\u0646\u064a \u0644\u0648\u062d\u062f\u064a"

    .line 229
    invoke-static {v0}, Lcom/cloverchat/app/Fail;->setQuiet(Ljava/lang/String;)V

    return-void
.end method

.method public static list(Ljava/lang/Throwable;)V
    .locals 1

    .line 105
    invoke-static {p0}, Lcom/cloverchat/app/Fail;->kind(Ljava/lang/Throwable;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "\u0645\u0641\u064a\u0634 \u0646\u062a. \u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u062c\u064a\u0628 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0627\u062a"

    goto :goto_0

    :cond_0
    const-string p0, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u062c\u064a\u0628 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0627\u062a \u062f\u0644\u0648\u0642\u062a\u064a. \u0647\u062d\u0627\u0648\u0644 \u062a\u0627\u0646\u064a \u0644\u0648\u062d\u062f\u064a"

    :goto_0
    invoke-static {p0}, Lcom/cloverchat/app/Fail;->set(Ljava/lang/String;)V

    return-void
.end method

.method public static listDiag(Landroid/app/Activity;Ljava/lang/Throwable;)V
    .locals 8

    const-string v0, ""

    const/4 v1, 0x0

    .line 191
    :try_start_0
    sget-object v2, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v2, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 193
    invoke-virtual {v2}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v3, :cond_0

    move-object v3, v0

    .line 195
    :cond_0
    :try_start_1
    invoke-virtual {v2}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    :catchall_0
    :goto_0
    const/4 v2, 0x0

    goto :goto_1

    .line 196
    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_1
    :cond_2
    move-object v3, v0

    goto :goto_0

    :goto_1
    if-eqz p1, :cond_4

    .line 203
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_3

    .line 204
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :cond_3
    move-object v0, v4

    goto :goto_2

    :catchall_2
    nop

    .line 208
    :cond_4
    :goto_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x5a

    if-le v4, v5, :cond_5

    .line 209
    invoke-virtual {v0, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 211
    :cond_5
    invoke-static {p1}, Lcom/cloverchat/app/Fail;->code(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "429"

    .line 212
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "\u0627\u0644\u0633\u064a\u0631\u0641\u0631 \u0645\u0634\u063a\u0648\u0644 \u0645\u0646 \u0643\u062a\u0631 \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0627\u062a \u2014 \u0627\u0633\u062a\u0646\u0649 \u062f\u0642\u064a\u0642\u0629 \u0648\u0647\u064a\u0631\u062c\u0639 \u0644\u0648\u062d\u062f\u0647"

    if-eqz v4, :cond_6

    move-object v4, v5

    goto :goto_3

    .line 214
    :cond_6
    invoke-static {v0}, Lcom/cloverchat/app/Fail;->scrub(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 215
    :goto_3
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "ERR="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " \u00b7 uidHash="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/cloverchat/app/Fail;->uidFingerprint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " \u00b7 tokLen="

    .line 216
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u00b7 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 218
    sput-object v4, Lcom/cloverchat/app/Fail;->lastRaw:Ljava/lang/String;

    const-string v4, "NET"

    .line 219
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    const-string v5, "\u0645\u0641\u064a\u0634 \u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0633\u064a\u0631\u0641\u0631. \u0644\u0633\u0647 \u0628\u062d\u0627\u0648\u0644 \u062a\u0627\u0646\u064a \u0644\u0648\u062d\u062f\u064a"

    goto :goto_4

    .line 221
    :cond_7
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    goto :goto_4

    :cond_8
    const-string v5, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u062c\u064a\u0628 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0627\u062a \u062f\u0644\u0648\u0642\u062a\u064a. \u0647\u062d\u0627\u0648\u0644 \u062a\u0627\u0646\u064a \u0644\u0648\u062d\u062f\u064a"

    .line 219
    :goto_4
    invoke-static {v5}, Lcom/cloverchat/app/Fail;->setQuiet(Ljava/lang/String;)V

    .line 224
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "list fail uidHash=["

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/cloverchat/app/Fail;->uidFingerprint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] tokenLen="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " err="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/cloverchat/app/Fail;->scrub(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/cloverchat/app/SessionGuard;->log(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private static msg(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 30
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 31
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-object v0
.end method

.method public static notifyFail()V
    .locals 1

    const-string v0, "\u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a \u0645\u0634 \u0645\u062a\u0633\u062c\u0644\u0629 \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632 \u062f\u0647. \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    .line 249
    invoke-static {v0}, Lcom/cloverchat/app/Fail;->set(Ljava/lang/String;)V

    return-void
.end method

.method public static retry()V
    .locals 0

    .line 99
    :try_start_0
    invoke-static {}, Lcom/cloverchat/app/Live;->ping()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static save()V
    .locals 1

    const-string v0, "\u0645\u0641\u064a\u0634 \u0646\u062a. \u0627\u0644\u062a\u063a\u064a\u064a\u0631\u0627\u062a \u0645\u0627 \u0627\u062a\u062d\u0641\u0638\u062a\u0634\u060c \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    .line 262
    invoke-static {v0}, Lcom/cloverchat/app/Fail;->set(Ljava/lang/String;)V

    return-void
.end method

.method public static save(Ljava/lang/Throwable;)V
    .locals 1

    .line 255
    invoke-static {p0}, Lcom/cloverchat/app/Fail;->kind(Ljava/lang/Throwable;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "\u0645\u0641\u064a\u0634 \u0646\u062a. \u0627\u0644\u062a\u063a\u064a\u064a\u0631\u0627\u062a \u0645\u0627 \u0627\u062a\u062d\u0641\u0638\u062a\u0634\u060c \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "\u0627\u0644\u062c\u0644\u0633\u0629 \u0627\u0646\u062a\u0647\u062a. \u0633\u062c\u0651\u0644 \u062f\u062e\u0648\u0644 \u062a\u0627\u0646\u064a"

    goto :goto_0

    :cond_1
    const-string p0, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u062d\u0641\u0638 \u0627\u0644\u062a\u063a\u064a\u064a\u0631\u0627\u062a \u062f\u0644\u0648\u0642\u062a\u064a\u060c \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    .line 256
    :goto_0
    invoke-static {p0}, Lcom/cloverchat/app/Fail;->set(Ljava/lang/String;)V

    return-void
.end method

.method static scrub(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_1

    .line 172
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string v0, "eyJ[A-Za-z0-9_-]{6,}\\.[A-Za-z0-9_-]{6,}\\.[A-Za-z0-9_-]{6,}"

    const-string v1, "<token>"

    .line 177
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"

    const-string v1, "<email>"

    .line 178
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\+?[0-9][0-9 ()-]{7,17}[0-9]"

    const-string v1, "<phone>"

    .line 179
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[A-Za-z0-9_-]{20,}"

    const-string v1, "<redacted>"

    .line 180
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0

    :cond_1
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method public static send(Ljava/lang/Throwable;)V
    .locals 1

    .line 78
    invoke-static {p0}, Lcom/cloverchat/app/Fail;->kind(Ljava/lang/Throwable;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "\u0645\u0641\u064a\u0634 \u0646\u062a. \u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u0645\u0627 \u0627\u062a\u0628\u0639\u062a\u062a\u0634\u060c \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "\u0627\u0644\u062c\u0644\u0633\u0629 \u0627\u0646\u062a\u0647\u062a. \u0633\u062c\u0651\u0644 \u062f\u062e\u0648\u0644 \u062a\u0627\u0646\u064a"

    goto :goto_0

    :cond_1
    const-string p0, "\u0627\u0644\u0633\u064a\u0631\u0641\u0631 \u0631\u0641\u0636 \u0627\u0644\u0631\u0633\u0627\u0644\u0629\u060c \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    .line 79
    :goto_0
    invoke-static {p0}, Lcom/cloverchat/app/Fail;->set(Ljava/lang/String;)V

    return-void
.end method

.method private static set(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 71
    sput-boolean v0, Lcom/cloverchat/app/Fail;->pendingQuiet:Z

    .line 72
    sput-object p0, Lcom/cloverchat/app/Fail;->pending:Ljava/lang/String;

    .line 73
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/cloverchat/app/Fail;->pendingAt:J

    return-void
.end method

.method private static setQuiet(Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_1

    .line 60
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 63
    :cond_0
    sput-object p0, Lcom/cloverchat/app/Fail;->pending:Ljava/lang/String;

    .line 64
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/cloverchat/app/Fail;->pendingAt:J

    const/4 p0, 0x1

    .line 65
    sput-boolean p0, Lcom/cloverchat/app/Fail;->pendingQuiet:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method private static showDialog(Landroid/app/Activity;Ljava/lang/String;)Z
    .locals 8

    if-eqz p1, :ccnet

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, "resolve host"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :ccnext

    const/4 v6, 0x1

    return v6

    :ccnext
    const-string v7, "failed to connect"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :ccnext2

    const/4 v6, 0x1

    return v6

    :ccnext2
    const-string v7, "timeout"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :ccnext3

    const/4 v6, 0x1

    return v6

    :ccnext3
    const-string v7, "unreachable"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :ccnet

    const/4 v6, 0x1

    return v6

    :ccnet
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 321
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    const-string v1, "ERR="

    .line 325
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    const-string p1, "\u0645\u0641\u064a\u0634 \u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0633\u064a\u0631\u0641\u0631. \u0644\u0633\u0647 \u0628\u062d\u0627\u0648\u0644 \u062a\u0627\u0646\u064a \u0644\u0648\u062d\u062f\u064a"

    .line 328
    :cond_2
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 329
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 330
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    const/16 v2, 0x1c

    const/16 v3, 0x24

    .line 331
    invoke-virtual {v1, v3, v2, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 333
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 334
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x18

    .line 335
    invoke-virtual {v2, v3, v3, v3, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 336
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    .line 338
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 336
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 340
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 341
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const-string p0, "\u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    .line 342
    new-instance v2, Lcom/cloverchat/app/Fail$2;

    invoke-direct {v2}, Lcom/cloverchat/app/Fail$2;-><init>()V

    invoke-virtual {v1, p0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string p0, "\u062a\u0645\u0627\u0645"

    const/4 v2, 0x0

    .line 347
    invoke-virtual {v1, p0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 348
    invoke-static {v1}, Lcom/cloverchat/app/Dlg;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_3
    :goto_0
    return v0
.end method

.method public static soon(Landroid/app/Activity;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 271
    :cond_0
    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 272
    new-instance v1, Lcom/cloverchat/app/Fail$1;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/Fail$1;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x708

    .line 271
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static uidFingerprint(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    if-eqz p0, :cond_2

    .line 154
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    const-string v0, "SHA-256"

    .line 158
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const-string v1, "UTF-8"

    .line 159
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-lt v2, v3, :cond_1

    .line 164
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string v3, "%02x"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    .line 162
    aget-byte v5, p0, v2

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    const-string p0, "?"

    return-object p0

    :cond_2
    :goto_1
    const-string p0, "\u0641\u0627\u0636\u064a"

    return-object p0
.end method
