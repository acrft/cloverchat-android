.class public final Lcom/cloverchat/app/SessionVerdict;
.super Ljava/lang/Object;
.source "SessionVerdict.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static afterRoute(ILcom/cloverchat/app/Store;Landroid/app/Activity;)V
    .locals 3

    if-nez p2, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x193

    const/16 v1, 0x191

    if-eq p0, v1, :cond_1

    if-ne p0, v0, :cond_2

    .line 41
    :cond_1
    invoke-static {p2}, Lcom/cloverchat/app/SessionVerdict;->hasNetwork(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_3

    if-eqz p1, :cond_3

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "signout: definitive "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/cloverchat/app/SessionGuard;->log(Landroid/app/Activity;Ljava/lang/String;)V

    .line 45
    :try_start_0
    invoke-virtual {p1}, Lcom/cloverchat/app/Store;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    :catchall_0
    :try_start_1
    invoke-static {}, Lcom/cloverchat/app/Rows;->clearMem()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 55
    :catchall_1
    :try_start_2
    invoke-static {p2}, Lcom/cloverchat/app/SessionGuard;->signedOut(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 59
    :catchall_2
    :try_start_3
    sget-object p0, Lcom/cloverchat/app/Flow;->INSTANCE:Lcom/cloverchat/app/Flow;

    invoke-virtual {p0, p2}, Lcom/cloverchat/app/Flow;->toLogin(Landroid/app/Activity;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    return-void

    :cond_3
    if-eq p0, v1, :cond_4

    if-ne p0, v0, :cond_5

    .line 65
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "stay: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " with no network, unknown not invalid"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/cloverchat/app/SessionGuard;->log(Landroid/app/Activity;Ljava/lang/String;)V

    .line 68
    :cond_5
    :try_start_4
    new-instance p0, Landroid/content/Intent;

    const-class p1, Lcom/cloverchat/app/ChatsActivity;

    invoke-direct {p0, p2, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p2, p0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 72
    :catchall_4
    :try_start_5
    invoke-virtual {p2}, Landroid/app/Activity;->finish()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    :catchall_5
    return-void
.end method

.method public static hasNetwork(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    const-string v1, "connectivity"

    .line 25
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    if-nez p0, :cond_1

    return v0

    .line 29
    :cond_1
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 30
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    const/4 p0, 0x0

    return p0

    :catchall_0
    return v0
.end method
