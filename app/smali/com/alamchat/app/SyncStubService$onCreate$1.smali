.class public final Lcom/alamchat/app/SyncStubService$onCreate$1;
.super Landroid/content/AbstractThreadedSyncAdapter;
.source "SyncStub.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alamchat/app/SyncStubService;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000/\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J:\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0008\u0010\u0008\u001a\u0004\u0018\u00010\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0016\u00a8\u0006\u000e"
    }
    d2 = {
        "com/alamchat/app/SyncStubService$onCreate$1",
        "Landroid/content/AbstractThreadedSyncAdapter;",
        "onPerformSync",
        "",
        "account",
        "Landroid/accounts/Account;",
        "extras",
        "Landroid/os/Bundle;",
        "authority",
        "",
        "provider",
        "Landroid/content/ContentProviderClient;",
        "syncResult",
        "Landroid/content/SyncResult;",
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
.method constructor <init>(Lcom/alamchat/app/SyncStubService;)V
    .locals 1

    .line 24
    check-cast p1, Landroid/content/Context;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Landroid/content/AbstractThreadedSyncAdapter;-><init>(Landroid/content/Context;Z)V

    return-void
.end method


# virtual methods
.method public onPerformSync(Landroid/accounts/Account;Landroid/os/Bundle;Ljava/lang/String;Landroid/content/ContentProviderClient;Landroid/content/SyncResult;)V
    .locals 2

    # أندرويد بينادي هنا لما يجي معاد المزامنة أو لما حد يضغط "مزامنة الآن".
    # ContactSync.perform بتتأكد إن مفتاح جهات الاتصال في إعدادات الحساب مفتوح
    # وبعدها بتشغّل نفس خطوات المزامنة من غير واجهة.
    invoke-virtual {p0}, Landroid/content/AbstractThreadedSyncAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/alamchat/app/ContactSync;->perform(Landroid/content/Context;Landroid/accounts/Account;)V

    return-void
.end method
