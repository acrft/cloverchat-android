.class public final Lcom/cloverchat/app/KeepAliveJob;
.super Landroid/app/job/JobService;
.source "KeepAliveJob.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/cloverchat/app/KeepAliveJob;",
        "Landroid/app/job/JobService;",
        "()V",
        "onStartJob",
        "",
        "params",
        "Landroid/app/job/JobParameters;",
        "onStopJob",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    return-void
.end method


# virtual methods
.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .locals 2

    .line 11
    :try_start_0
    invoke-virtual {p0}, Lcom/cloverchat/app/KeepAliveJob;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 12
    sget-object v1, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v1

    .line 13
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->signedIn()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-virtual {v1, v0}, Lcom/cloverchat/app/Notifier;->enabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/cloverchat/app/KeepAliveService;->Companion:Lcom/cloverchat/app/KeepAliveService$Companion;

    invoke-virtual {v1, v0}, Lcom/cloverchat/app/KeepAliveService$Companion;->start(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    .line 16
    invoke-virtual {p0, p1, v0}, Lcom/cloverchat/app/KeepAliveJob;->jobFinished(Landroid/app/job/JobParameters;Z)V

    return v0
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
