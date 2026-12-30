.class public final Lcom/cloverchat/app/Prefetch;
.super Ljava/lang/Object;
.source "Prefetch.java"


# static fields
.field static final LOCK:Ljava/lang/Object;

.field private static volatile bytes:J = 0x0L

.field private static volatile note:Ljava/lang/String; = ""

.field static volatile pct:I = -0x1

.field private static volatile running:Z

.field private static volatile total:J

.field private static volatile yield_:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/cloverchat/app/Prefetch;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0()Z
    .locals 1

    .line 19
    sget-boolean v0, Lcom/cloverchat/app/Prefetch;->yield_:Z

    return v0
.end method

.method static synthetic access$1(Z)V
    .locals 0

    .line 15
    sput-boolean p0, Lcom/cloverchat/app/Prefetch;->running:Z

    return-void
.end method

.method static synthetic access$2(J)V
    .locals 0

    .line 34
    sput-wide p0, Lcom/cloverchat/app/Prefetch;->bytes:J

    return-void
.end method

.method static synthetic access$3(J)V
    .locals 0

    .line 35
    sput-wide p0, Lcom/cloverchat/app/Prefetch;->total:J

    return-void
.end method

.method static synthetic access$4(Ljava/lang/String;)V
    .locals 0

    .line 36
    sput-object p0, Lcom/cloverchat/app/Prefetch;->note:Ljava/lang/String;

    return-void
.end method

.method static clearPart(Landroid/app/Activity;)V
    .locals 2

    .line 238
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/Prefetch;->part(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 242
    :catchall_0
    :try_start_1
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "update.part.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method static dropReady(Landroid/app/Activity;)V
    .locals 4

    .line 218
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/Prefetch;->ready(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 222
    :catchall_0
    :try_start_1
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 223
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    .line 224
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 229
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 224
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_0

    const-string v3, "upd_done_"

    .line 225
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 226
    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 232
    :catchall_1
    :goto_1
    invoke-static {p0}, Lcom/cloverchat/app/Prefetch;->clearPart(Landroid/app/Activity;)V

    return-void
.end method

.method public static isRunning()Z
    .locals 1

    .line 39
    sget-boolean v0, Lcom/cloverchat/app/Prefetch;->running:Z

    return v0
.end method

.method private static key(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "upd_done_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static markDone(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    .line 69
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 70
    invoke-static {p1}, Lcom/cloverchat/app/Prefetch;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 71
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static part(Landroid/app/Activity;)Ljava/io/File;
    .locals 2

    .line 43
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "update.part"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static partMatches(Landroid/app/Activity;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    .line 198
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "update.part.txt"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 199
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 202
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int p0, v2

    new-array p0, p0, [B

    .line 203
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 204
    invoke-virtual {v2, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    .line 205
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    if-gtz v1, :cond_1

    return v0

    .line 209
    :cond_1
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, p0, v0, v1, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_2
    :goto_0
    return v0
.end method

.method static progressDetail()Ljava/lang/String;
    .locals 3

    .line 89
    sget-boolean v0, Lcom/cloverchat/app/Prefetch;->running:Z

    if-eqz v0, :cond_1

    sget v0, Lcom/cloverchat/app/Prefetch;->pct:I

    if-gez v0, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    sget v2, Lcom/cloverchat/app/Prefetch;->pct:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/cloverchat/app/Install;->iso(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v1, Lcom/cloverchat/app/Prefetch;->bytes:J

    invoke-static {v1, v2}, Lcom/cloverchat/app/Install;->bytesText(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    const-string v0, ""

    return-object v0
.end method

.method static progressLine()Ljava/lang/String;
    .locals 6

    .line 78
    sget-boolean v0, Lcom/cloverchat/app/Prefetch;->running:Z

    if-eqz v0, :cond_2

    sget v0, Lcom/cloverchat/app/Prefetch;->pct:I

    if-gez v0, :cond_0

    goto :goto_0

    .line 81
    :cond_0
    sget-wide v0, Lcom/cloverchat/app/Prefetch;->total:J

    const-wide/16 v2, 0x0

    const-string v4, "\u0628\u064a\u062a\u062d\u0645\u0651\u0644 \u0641\u064a \u0627\u0644\u062e\u0644\u0641\u064a\u0629\u2026 "

    cmp-long v5, v0, v2

    if-lez v5, :cond_1

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    sget v2, Lcom/cloverchat/app/Prefetch;->pct:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/cloverchat/app/Install;->iso(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v1, Lcom/cloverchat/app/Prefetch;->bytes:J

    invoke-static {v1, v2}, Lcom/cloverchat/app/Install;->bytesText(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 84
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v1, Lcom/cloverchat/app/Prefetch;->bytes:J

    invoke-static {v1, v2}, Lcom/cloverchat/app/Install;->bytesText(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    :goto_0
    const-string v0, ""

    return-object v0
.end method

.method static progressPct()I
    .locals 1

    .line 96
    sget-boolean v0, Lcom/cloverchat/app/Prefetch;->running:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/cloverchat/app/Prefetch;->pct:I

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method static ready(Landroid/app/Activity;)Ljava/io/File;
    .locals 2

    .line 47
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "update.apk"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static readyFor(Landroid/app/Activity;Ljava/lang/String;)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 56
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/Prefetch;->ready(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v1

    .line 61
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_1

    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-static {p1}, Lcom/cloverchat/app/Prefetch;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_1
    :goto_0
    return v0
.end method

.method static resumeBackground()V
    .locals 1

    const/4 v0, 0x0

    .line 26
    sput-boolean v0, Lcom/cloverchat/app/Prefetch;->yield_:Z

    return-void
.end method

.method public static start(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    .line 104
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/cloverchat/app/Prefetch;->running:Z

    if-nez v0, :cond_2

    invoke-static {}, Lcom/cloverchat/app/Install;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 107
    :cond_0
    invoke-static {p0, p3}, Lcom/cloverchat/app/Prefetch;->readyFor(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 110
    sput-boolean v0, Lcom/cloverchat/app/Prefetch;->running:Z

    const/4 v0, -0x1

    .line 111
    sput v0, Lcom/cloverchat/app/Prefetch;->pct:I

    const-wide/16 v0, 0x0

    .line 112
    sput-wide v0, Lcom/cloverchat/app/Prefetch;->bytes:J

    .line 113
    sput-wide v0, Lcom/cloverchat/app/Prefetch;->total:J

    const/4 v0, 0x0

    .line 114
    sput-boolean v0, Lcom/cloverchat/app/Prefetch;->yield_:Z

    .line 115
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cloverchat/app/Prefetch$1;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/cloverchat/app/Prefetch$1;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 193
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_2
    :goto_0
    return-void
.end method

.method static writeMeta(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    .line 249
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "update.part.txt"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const-string p0, "UTF-8"

    .line 250
    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 251
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static yieldToInstall()V
    .locals 1

    const/4 v0, 0x1

    .line 22
    sput-boolean v0, Lcom/cloverchat/app/Prefetch;->yield_:Z

    return-void
.end method

.method static yielding()Z
    .locals 1

    .line 30
    sget-boolean v0, Lcom/cloverchat/app/Prefetch;->yield_:Z

    return v0
.end method
