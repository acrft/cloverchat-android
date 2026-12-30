.class public final Lcom/cloverchat/app/Perf;
.super Ljava/lang/Object;
.source "Perf.java"


# static fields
.field private static final START:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public static final TAG:Ljava/lang/String; = "CCPERF"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/cloverchat/app/Perf;->START:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static declared-synchronized begin(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-class v0, Lcom/cloverchat/app/Perf;

    monitor-enter v0

    .line 22
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Perf;->START:Ljava/util/HashMap;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "CCPERF"

    .line 23
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, " 0ms"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static chatBegin()V
    .locals 2

    const-string v0, "chat"

    const-string v1, "chat.begin"

    .line 56
    invoke-static {v0, v1}, Lcom/cloverchat/app/Perf;->begin(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static chatSync()V
    .locals 2

    const-string v0, "chat"

    const-string v1, "chat.sync"

    .line 60
    invoke-static {v0, v1}, Lcom/cloverchat/app/Perf;->mark(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static coldBegin()V
    .locals 2

    const-string v0, "cold"

    const-string v1, "cold.begin"

    .line 34
    invoke-static {v0, v1}, Lcom/cloverchat/app/Perf;->begin(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static coldFonts()V
    .locals 2

    const-string v0, "cold"

    const-string v1, "cold.fonts"

    .line 38
    invoke-static {v0, v1}, Lcom/cloverchat/app/Perf;->mark(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static coldList()V
    .locals 2

    const-string v0, "cold"

    const-string v1, "cold.list"

    .line 42
    invoke-static {v0, v1}, Lcom/cloverchat/app/Perf;->mark(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static hydrateBegin()V
    .locals 2

    const-string v0, "hydrate"

    const-string v1, "hydrate.begin"

    .line 47
    invoke-static {v0, v1}, Lcom/cloverchat/app/Perf;->begin(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static hydrateRead()V
    .locals 2

    const-string v0, "hydrate"

    const-string v1, "hydrate.disk"

    .line 51
    invoke-static {v0, v1}, Lcom/cloverchat/app/Perf;->mark(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static declared-synchronized mark(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    const-class v0, Lcom/cloverchat/app/Perf;

    monitor-enter v0

    .line 27
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Perf;->START:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    if-nez p0, :cond_0

    const-wide/16 v1, -0x1

    goto :goto_0

    .line 28
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/32 v3, 0xf4240

    div-long/2addr v1, v3

    :goto_0
    const-string p0, "CCPERF"

    .line 29
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, " "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "ms"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static resumeBegin()V
    .locals 2

    const-string v0, "resume"

    const-string v1, "resume.begin"

    .line 65
    invoke-static {v0, v1}, Lcom/cloverchat/app/Perf;->begin(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static resumeList()V
    .locals 2

    const-string v0, "resume"

    const-string v1, "resume.list"

    .line 69
    invoke-static {v0, v1}, Lcom/cloverchat/app/Perf;->mark(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
