.class public final Lcom/cloverchat/app/SyncStubService;
.super Landroid/app/Service;
.source "SyncStub.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0014\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016J\u0008\u0010\t\u001a\u00020\nH\u0016R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/cloverchat/app/SyncStubService;",
        "Landroid/app/Service;",
        "()V",
        "adapter",
        "Landroid/content/AbstractThreadedSyncAdapter;",
        "onBind",
        "Landroid/os/IBinder;",
        "intent",
        "Landroid/content/Intent;",
        "onCreate",
        "",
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


# instance fields
.field private adapter:Landroid/content/AbstractThreadedSyncAdapter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 34
    iget-object p1, p0, Lcom/cloverchat/app/SyncStubService;->adapter:Landroid/content/AbstractThreadedSyncAdapter;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/AbstractThreadedSyncAdapter;->getSyncAdapterBinder()Landroid/os/IBinder;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public onCreate()V
    .locals 1

    .line 23
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 24
    new-instance v0, Lcom/cloverchat/app/SyncStubService$onCreate$1;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/SyncStubService$onCreate$1;-><init>(Lcom/cloverchat/app/SyncStubService;)V

    check-cast v0, Landroid/content/AbstractThreadedSyncAdapter;

    iput-object v0, p0, Lcom/cloverchat/app/SyncStubService;->adapter:Landroid/content/AbstractThreadedSyncAdapter;

    return-void
.end method
