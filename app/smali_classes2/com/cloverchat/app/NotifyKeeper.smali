.class public final Lcom/cloverchat/app/NotifyKeeper;
.super Ljava/lang/Object;
.source "NotifyKeeper.java"


# static fields
.field private static final EVERY:J = 0xfa0L

.field private static final ID:I = 0x1069

.field private static handler:Landroid/os/Handler;

.field private static tick:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0()Landroid/os/Handler;
    .locals 1

    .line 20
    sget-object v0, Lcom/cloverchat/app/NotifyKeeper;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1()Ljava/lang/Runnable;
    .locals 1

    .line 21
    sget-object v0, Lcom/cloverchat/app/NotifyKeeper;->tick:Ljava/lang/Runnable;

    return-object v0
.end method

.method public static declared-synchronized start(Lcom/cloverchat/app/KeepAliveService;)V
    .locals 4

    const-class v0, Lcom/cloverchat/app/NotifyKeeper;

    monitor-enter v0

    if-eqz p0, :cond_1

    .line 24
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 27
    :cond_0
    invoke-static {}, Lcom/cloverchat/app/NotifyKeeper;->stop()V

    .line 28
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/cloverchat/app/NotifyKeeper;->handler:Landroid/os/Handler;

    .line 29
    new-instance v1, Lcom/cloverchat/app/NotifyKeeper$1;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/NotifyKeeper$1;-><init>(Lcom/cloverchat/app/KeepAliveService;)V

    sput-object v1, Lcom/cloverchat/app/NotifyKeeper;->tick:Ljava/lang/Runnable;

    .line 65
    sget-object p0, Lcom/cloverchat/app/NotifyKeeper;->handler:Landroid/os/Handler;

    const-wide/16 v2, 0xfa0

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 25
    :cond_1
    :goto_0
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized stop()V
    .locals 3

    const-class v0, Lcom/cloverchat/app/NotifyKeeper;

    monitor-enter v0

    .line 70
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/NotifyKeeper;->handler:Landroid/os/Handler;

    if-eqz v1, :cond_0

    sget-object v2, Lcom/cloverchat/app/NotifyKeeper;->tick:Ljava/lang/Runnable;

    if-eqz v2, :cond_0

    .line 71
    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v1, 0x0

    .line 75
    :try_start_1
    sput-object v1, Lcom/cloverchat/app/NotifyKeeper;->handler:Landroid/os/Handler;

    .line 76
    sput-object v1, Lcom/cloverchat/app/NotifyKeeper;->tick:Ljava/lang/Runnable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 77
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method
