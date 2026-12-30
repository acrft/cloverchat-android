.class public final Lcom/cloverchat/app/SessionGuard;
.super Ljava/lang/Object;
.source "SessionGuard.java"


# static fields
.field private static final FILE:Ljava/lang/String; = "session.log"

.field private static final GATE:Ljava/lang/String; = "session_gate"

.field private static final LOOP_MS:J = 0x7d0L

.field private static final MAX:J = 0x10000L

.field private static final PAST:Ljava/lang/String; = "past_login"

.field private static lastToLoginAt:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowLogin(Landroid/app/Activity;)Z
    .locals 9

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 105
    :try_start_0
    instance-of v2, p0, Lcom/cloverchat/app/LoginActivity;

    if-eqz v2, :cond_1

    const-string v2, "toLogin: already on login"

    .line 106
    invoke-static {p0, v2}, Lcom/cloverchat/app/SessionGuard;->log(Landroid/app/Activity;Ljava/lang/String;)V

    return v0

    .line 111
    :cond_1
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->past(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->ok(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "toLogin: refused, session still good"

    .line 112
    invoke-static {p0, v2}, Lcom/cloverchat/app/SessionGuard;->log(Landroid/app/Activity;Ljava/lang/String;)V

    return v0

    .line 115
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 116
    sget-wide v4, Lcom/cloverchat/app/SessionGuard;->lastToLoginAt:J

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-eqz v8, :cond_3

    sub-long v4, v2, v4

    const-wide/16 v6, 0x7d0

    cmp-long v8, v4, v6

    if-gez v8, :cond_3

    .line 117
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "toLogin: loop-break from "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/cloverchat/app/SessionGuard;->log(Landroid/app/Activity;Ljava/lang/String;)V

    return v0

    .line 120
    :cond_3
    sput-wide v2, Lcom/cloverchat/app/SessionGuard;->lastToLoginAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return v1
.end method

.method public static check(Landroid/app/Activity;)Z
    .locals 2

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 169
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->ok(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 170
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->pastLogin(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return v0
.end method

.method private static gate(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    const-string v0, "session_gate"

    const/4 v1, 0x0

    .line 38
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static goLogin(Landroid/app/Activity;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 136
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->signedOut(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 140
    :catchall_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/cloverchat/app/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v1, 0x10008000

    .line 141
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 142
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 146
    :catchall_1
    :try_start_2
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    return-void
.end method

.method public static log(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    .line 183
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "session.log"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 184
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x10000

    cmp-long p0, v1, v3

    if-lez p0, :cond_1

    .line 185
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 187
    :cond_1
    new-instance p0, Ljava/io/FileOutputStream;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 189
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static ok(Landroid/content/Context;)Z
    .locals 4

    const/4 v0, 0x0

    .line 47
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v1, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object p0

    if-nez p0, :cond_0

    return v0

    .line 53
    :cond_0
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v1

    .line 54
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->getIdToken()Ljava/lang/String;

    move-result-object v2

    .line 55
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->getRefreshToken()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    .line 56
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v2, :cond_2

    .line 57
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-gtz v2, :cond_3

    :cond_2
    if-eqz p0, :cond_4

    .line 58
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gtz p0, :cond_3

    goto :goto_1

    :cond_3
    const/4 p0, 0x1

    goto :goto_2

    :cond_4
    :goto_1
    const/4 p0, 0x0

    :goto_2
    if-eqz v1, :cond_5

    if-eqz p0, :cond_5

    return v3

    :catchall_0
    :cond_5
    return v0
.end method

.method public static past(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x0

    .line 74
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->gate(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "past_login"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v0
.end method

.method public static pastLogin(Landroid/content/Context;)V
    .locals 2

    .line 67
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->gate(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "past_login"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static pastLoginIfOk(Landroid/app/Activity;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 91
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->ok(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->pastLogin(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static signedOut(Landroid/content/Context;)V
    .locals 2

    .line 83
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->gate(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "past_login"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const-wide/16 v0, 0x0

    .line 86
    sput-wide v0, Lcom/cloverchat/app/SessionGuard;->lastToLoginAt:J

    return-void
.end method

.method public static stay(Landroid/content/Context;)V
    .locals 1

    .line 154
    :try_start_0
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const-string v0, "stay: session incomplete"

    invoke-static {p0, v0}, Lcom/cloverchat/app/SessionGuard;->log(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
