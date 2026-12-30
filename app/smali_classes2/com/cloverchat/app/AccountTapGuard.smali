.class public final Lcom/cloverchat/app/AccountTapGuard;
.super Ljava/lang/Object;
.source "AccountTapGuard.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parked(Landroid/content/Context;)Z
    .locals 3

    const/4 v0, 0x0

    .line 13
    :try_start_0
    invoke-static {}, Lcom/cloverchat/app/NotifyTags;->currentAccount()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 14
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 17
    :cond_0
    sget-object v2, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v2, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object p0

    if-nez p0, :cond_1

    const-string p0, ""

    goto :goto_0

    .line 18
    :cond_1
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    .line 19
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_3
    :goto_1
    return v0
.end method
