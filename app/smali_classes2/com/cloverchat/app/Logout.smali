.class public final Lcom/cloverchat/app/Logout;
.super Ljava/lang/Object;
.source "Logout.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static cancelNotifications(Landroid/content/Context;)V
    .locals 1

    :try_start_0
    const-string v0, "notification"

    .line 42
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-eqz p0, :cond_0

    .line 44
    invoke-virtual {p0}, Landroid/app/NotificationManager;->cancelAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static clean(Landroid/content/Context;Lcom/cloverchat/app/Store;)V
    .locals 3

    .line 17
    invoke-static {p0}, Lcom/cloverchat/app/Logout;->cancelNotifications(Landroid/content/Context;)V

    .line 20
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/LinkedRows;->forget(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :goto_0
    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object v1, v0

    goto :goto_1

    .line 24
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-static {p0, v1}, Lcom/cloverchat/app/Accounts;->cleanParkedTokens(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    nop

    :goto_2
    if-nez p1, :cond_1

    move-object p0, v0

    goto :goto_3

    .line 29
    :cond_1
    :try_start_2
    invoke-virtual {p1}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object p0

    :goto_3
    if-nez p1, :cond_2

    move-object v1, v0

    goto :goto_4

    .line 30
    :cond_2
    invoke-virtual {p1}, Lcom/cloverchat/app/Store;->getIdToken()Ljava/lang/String;

    move-result-object v1

    :goto_4
    if-eqz p0, :cond_5

    .line 31
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_5

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3

    goto :goto_6

    :cond_3
    if-nez p1, :cond_4

    move-object p1, v0

    goto :goto_5

    .line 34
    :cond_4
    invoke-virtual {p1}, Lcom/cloverchat/app/Store;->getRefreshToken()Ljava/lang/String;

    move-result-object p1

    .line 35
    :goto_5
    invoke-static {p0, v1, p1, v0}, Lcom/cloverchat/app/Accounts;->removeTokenWithRefresh(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/cloverchat/app/Accounts$TokenDone;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    nop

    :catchall_2
    :cond_5
    :goto_6
    return-void
.end method
