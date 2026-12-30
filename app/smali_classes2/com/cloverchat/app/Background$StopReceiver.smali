.class public final Lcom/cloverchat/app/Background$StopReceiver;
.super Landroid/content/BroadcastReceiver;
.source "Background.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cloverchat/app/Background;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StopReceiver"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 97
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    .line 100
    :cond_0
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    :goto_0
    const-string v0, "com.cloverchat.app.CANCEL_DOWNLOAD"

    .line 101
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 102
    invoke-static {}, Lcom/cloverchat/app/Install;->cancel()V

    .line 103
    invoke-static {p1}, Lcom/cloverchat/app/DownNotif;->stop(Landroid/content/Context;)V

    return-void

    :cond_1
    const/4 p2, 0x0

    .line 106
    invoke-static {p1, p2}, Lcom/cloverchat/app/Background;->set(Landroid/content/Context;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
