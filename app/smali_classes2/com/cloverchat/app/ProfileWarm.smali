.class public final Lcom/cloverchat/app/ProfileWarm;
.super Ljava/lang/Object;
.source "ProfileWarm.java"


# static fields
.field private static volatile running:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Z)V
    .locals 0

    .line 18
    sput-boolean p0, Lcom/cloverchat/app/ProfileWarm;->running:Z

    return-void
.end method

.method public static load(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;
    .locals 3

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    .line 27
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 30
    :cond_0
    sget-boolean v0, Lcom/cloverchat/app/ProfileWarm;->running:Z

    if-eqz v0, :cond_1

    .line 31
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 v0, 0x1

    .line 33
    sput-boolean v0, Lcom/cloverchat/app/ProfileWarm;->running:Z

    .line 34
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 35
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/cloverchat/app/ProfileWarm$1;

    invoke-direct {v2, p0, p1}, Lcom/cloverchat/app/ProfileWarm$1;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 55
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setPriority(I)V

    .line 56
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_1

    .line 28
    :cond_2
    :goto_0
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 59
    :catchall_0
    :goto_1
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static warmOutbox(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 77
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 80
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 81
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cloverchat/app/ProfileWarm$2;

    invoke-direct {v1, p0, p1}, Lcom/cloverchat/app/ProfileWarm$2;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    .line 89
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setPriority(I)V

    .line 90
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method public static warmOutboxFrom(Landroid/app/Activity;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 68
    :cond_0
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, ""

    goto :goto_0

    .line 69
    :cond_1
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-static {p0, v0}, Lcom/cloverchat/app/ProfileWarm;->warmOutbox(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
