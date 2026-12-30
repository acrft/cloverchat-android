.class public final Lcom/cloverchat/app/CloverAccount;
.super Ljava/lang/Object;
.source "CloverAccount.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCloverAccount.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CloverAccount.kt\ncom/cloverchat/app/CloverAccount\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,48:1\n1#2:49\n12474#3,2:50\n13309#3,2:52\n13309#3,2:54\n*S KotlinDebug\n*F\n+ 1 CloverAccount.kt\ncom/cloverchat/app/CloverAccount\n*L\n27#1:50,2\n29#1:52,2\n43#1:54,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008J\u0018\u0010\t\u001a\n \u000b*\u0004\u0018\u00010\n0\n2\u0006\u0010\u0007\u001a\u00020\u0008H\u0002J\u000e\u0010\u000c\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/cloverchat/app/CloverAccount;",
        "",
        "()V",
        "TYPE",
        "",
        "ensure",
        "",
        "context",
        "Landroid/content/Context;",
        "manager",
        "Landroid/accounts/AccountManager;",
        "kotlin.jvm.PlatformType",
        "remove",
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


# static fields
.field public static final INSTANCE:Lcom/cloverchat/app/CloverAccount;

.field public static final TYPE:Ljava/lang/String; = "com.cloverchat.app"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/cloverchat/app/CloverAccount;

    invoke-direct {v0}, Lcom/cloverchat/app/CloverAccount;-><init>()V

    sput-object v0, Lcom/cloverchat/app/CloverAccount;->INSTANCE:Lcom/cloverchat/app/CloverAccount;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final manager(Landroid/content/Context;)Landroid/accounts/AccountManager;
    .locals 0

    .line 15
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public final ensure(Landroid/content/Context;)V
    .locals 12

    const-string v0, "com.cloverchat.app"

    const-string v1, "context"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v1, p1}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v1

    .line 20
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->signedIn()Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 21
    :cond_0
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->profile()Lorg/json/JSONObject;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    const-string v4, "name"

    .line 22
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto :goto_0

    :cond_1
    move-object v4, v3

    :goto_0
    const-string v5, ""

    if-nez v4, :cond_2

    move-object v4, v5

    :cond_2
    :try_start_1
    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez v6, :cond_3

    const/4 v6, 0x1

    goto :goto_1

    :cond_3
    const/4 v6, 0x0

    :goto_1
    const-string v9, "username"

    if-eqz v6, :cond_5

    if-eqz v2, :cond_4

    :try_start_2
    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_4
    move-object v4, v3

    :goto_2
    if-nez v4, :cond_5

    move-object v4, v5

    :cond_5
    check-cast v4, Ljava/lang/String;

    if-eqz v2, :cond_6

    .line 23
    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_6
    move-object v2, v3

    :goto_3
    if-nez v2, :cond_7

    goto :goto_4

    :cond_7
    move-object v5, v2

    .line 24
    :goto_4
    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_8

    const/4 v2, 0x1

    goto :goto_5

    :cond_8
    const/4 v2, 0x0

    :goto_5
    if-eqz v2, :cond_9

    move-object v4, v5

    :cond_9
    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_a

    const/4 v2, 0x1

    goto :goto_6

    :cond_a
    const/4 v2, 0x0

    :goto_6
    if-eqz v2, :cond_b

    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v4

    :cond_b
    check-cast v4, Ljava/lang/String;

    .line 25
    invoke-direct {p0, p1}, Lcom/cloverchat/app/CloverAccount;->manager(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object p1

    .line 26
    invoke-virtual {p1, v0}, Landroid/accounts/AccountManager;->getAccountsByType(Ljava/lang/String;)[Landroid/accounts/Account;

    move-result-object v2

    const-string v6, "getAccountsByType(...)"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    array-length v6, v2

    const/4 v10, 0x0

    :goto_7
    if-ge v10, v6, :cond_d

    aget-object v11, v2, v10

    .line 27
    iget-object v11, v11, Landroid/accounts/Account;->name:Ljava/lang/String;

    invoke-static {v11, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_c

    goto :goto_8

    :cond_c
    add-int/lit8 v10, v10, 0x1

    goto :goto_7

    :cond_d
    const/4 v7, 0x0

    :goto_8
    if-eqz v7, :cond_e

    return-void

    .line 52
    :cond_e
    array-length v6, v2

    :goto_9
    if-ge v8, v6, :cond_f

    aget-object v7, v2, v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 29
    :try_start_3
    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1, v7}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m(Landroid/accounts/AccountManager;Landroid/accounts/Account;)Z

    move-result v7

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_a

    :catchall_0
    move-exception v7

    :try_start_4
    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v7}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_a
    add-int/lit8 v8, v8, 0x1

    goto :goto_9

    .line 30
    :cond_f
    new-instance v2, Landroid/accounts/Account;

    invoke-direct {v2, v4, v0}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v4, "uid"

    .line 32
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    invoke-virtual {v0, v9, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    invoke-virtual {p1, v2, v3, v0}, Landroid/accounts/AccountManager;->addAccountExplicitly(Landroid/accounts/Account;Ljava/lang/String;Landroid/os/Bundle;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    return-void
.end method

.method public final remove(Landroid/content/Context;)V
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    :try_start_0
    invoke-direct {p0, p1}, Lcom/cloverchat/app/CloverAccount;->manager(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object p1

    const-string v0, "com.cloverchat.app"

    .line 43
    invoke-virtual {p1, v0}, Landroid/accounts/AccountManager;->getAccountsByType(Ljava/lang/String;)[Landroid/accounts/Account;

    move-result-object v0

    const-string v1, "getAccountsByType(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, [Ljava/lang/Object;

    .line 54
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    check-cast v3, Landroid/accounts/Account;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 43
    :try_start_1
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1, v3}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m(Landroid/accounts/AccountManager;Landroid/accounts/Account;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v3

    :try_start_2
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_1
    :cond_0
    return-void
.end method
