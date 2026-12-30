.class Lcom/cloverchat/app/NotifyKeeper$1;
.super Ljava/lang/Object;
.source "NotifyKeeper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/NotifyKeeper;->start(Lcom/cloverchat/app/KeepAliveService;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$svc:Lcom/cloverchat/app/KeepAliveService;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/KeepAliveService;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/cloverchat/app/NotifyKeeper$1;->val$svc:Lcom/cloverchat/app/KeepAliveService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x1

    .line 33
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/ServiceStat;->INSTANCE:Lcom/cloverchat/app/ServiceStat;

    invoke-virtual {v1}, Lcom/cloverchat/app/ServiceStat;->getRunning()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v0, 0x0

    goto :goto_2

    .line 37
    :cond_0
    iget-object v1, p0, Lcom/cloverchat/app/NotifyKeeper$1;->val$svc:Lcom/cloverchat/app/KeepAliveService;

    const-string v3, "notification"

    invoke-virtual {v1, v3}, Lcom/cloverchat/app/KeepAliveService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    if-eqz v1, :cond_3

    .line 40
    invoke-virtual {v1}, Landroid/app/NotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    if-eqz v1, :cond_3

    const/4 v3, 0x0

    .line 42
    :goto_0
    array-length v4, v1

    if-lt v3, v4, :cond_1

    goto :goto_1

    .line 43
    :cond_1
    aget-object v4, v1, v3

    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v4

    const/16 v5, 0x1069

    if-ne v4, v5, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    if-nez v2, :cond_4

    .line 51
    iget-object v1, p0, Lcom/cloverchat/app/NotifyKeeper$1;->val$svc:Lcom/cloverchat/app/KeepAliveService;

    invoke-virtual {v1}, Lcom/cloverchat/app/KeepAliveService;->repost()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    nop

    :cond_4
    :goto_2
    if-eqz v0, :cond_5

    .line 57
    invoke-static {}, Lcom/cloverchat/app/NotifyKeeper;->access$0()Landroid/os/Handler;

    move-result-object v0

    .line 58
    invoke-static {}, Lcom/cloverchat/app/NotifyKeeper;->access$1()Ljava/lang/Runnable;

    move-result-object v1

    if-eqz v0, :cond_5

    if-ne v1, p0, :cond_5

    const-wide/16 v2, 0xfa0

    .line 60
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    return-void
.end method
