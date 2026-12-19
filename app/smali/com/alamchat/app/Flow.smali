.class public final Lcom/alamchat/app/Flow;
.super Ljava/lang/Object;
.source "Flow.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFlow.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Flow.kt\ncom/alamchat/app/Flow\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,186:1\n1855#2,2:187\n1855#2,2:189\n*S KotlinDebug\n*F\n+ 1 Flow.kt\ncom/alamchat/app/Flow\n*L\n53#1:187,2\n66#1:189,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u0003\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008J\u000e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cJ.\u0010\r\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u000c\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\n0\u000f2\u0010\u0008\u0002\u0010\u0010\u001a\n\u0012\u0004\u0012\u00020\n\u0018\u00010\u000fJ\u000e\u0010\u0011\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/alamchat/app/Flow;",
        "",
        "()V",
        "healOwnRecord",
        "Lorg/json/JSONObject;",
        "store",
        "Lcom/alamchat/app/Store;",
        "token",
        "",
        "route",
        "",
        "activity",
        "Landroid/app/Activity;",
        "task",
        "block",
        "Lkotlin/Function0;",
        "onDone",
        "toLogin",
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
.field public static final INSTANCE:Lcom/alamchat/app/Flow;


# direct methods
.method public static synthetic $r8$lambda$2r7eBPpcfwgtCfgN8HpUYqq-HcA(Lorg/json/JSONObject;Landroid/app/Activity;Lcom/alamchat/app/Store;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/alamchat/app/Flow;->route$lambda$5$lambda$3(Lorg/json/JSONObject;Landroid/app/Activity;Lcom/alamchat/app/Store;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6d0Frs2SqMxdOmBHqCIM04N870Q(Lcom/alamchat/app/Store;Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/alamchat/app/Flow;->route$lambda$5(Lcom/alamchat/app/Store;Landroid/app/Activity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NR4_dubIZiY25yH1dSdr3JHszgM(ILcom/alamchat/app/Store;Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/alamchat/app/Flow;->route$lambda$5$lambda$4(ILcom/alamchat/app/Store;Landroid/app/Activity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$j5RWebOeFB0b8p7t8fYkGeH38r4(Lkotlin/jvm/functions/Function0;Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/alamchat/app/Flow;->task$lambda$0(Lkotlin/jvm/functions/Function0;Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/alamchat/app/Flow;

    invoke-direct {v0}, Lcom/alamchat/app/Flow;-><init>()V

    sput-object v0, Lcom/alamchat/app/Flow;->INSTANCE:Lcom/alamchat/app/Flow;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final healOwnRecord$consider(Lcom/alamchat/app/Store;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lorg/json/JSONObject;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/alamchat/app/Store;",
            "Lkotlin/jvm/internal/Ref$LongRef;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/json/JSONObject;",
            ")V"
        }
    .end annotation

    const-string v0, "uid"

    .line 42
    invoke-virtual {p4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    .line 43
    :cond_0
    invoke-static {p4}, Lcom/alamchat/app/FsKt;->messageTime(Lorg/json/JSONObject;)J

    move-result-wide v0

    const-string p0, "name"

    .line 44
    invoke-virtual {p4, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "photo"

    .line 45
    invoke-virtual {p4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 46
    iget-wide v2, p1, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_4

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v2, p0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_3

    invoke-static {p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v2, p4

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_4

    .line 47
    :cond_3
    iput-wide v0, p1, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 48
    iput-object p0, p2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 49
    invoke-static {p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iput-object p4, p3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    :cond_4
    return-void
.end method

.method private static final route$lambda$5(Lcom/alamchat/app/Store;Landroid/app/Activity;)V
    .locals 3

    const-string v0, "$store"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 102
    :try_start_0
    invoke-virtual {p0}, Lcom/alamchat/app/Store;->token()Ljava/lang/String;

    move-result-object v0

    .line 104
    sget-object v1, Lcom/alamchat/app/Fs;->INSTANCE:Lcom/alamchat/app/Fs;

    invoke-virtual {p0}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/alamchat/app/Fs;->profile(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_0

    .line 105
    sget-object v1, Lcom/alamchat/app/Flow;->INSTANCE:Lcom/alamchat/app/Flow;

    invoke-virtual {v1, p0, v0}, Lcom/alamchat/app/Flow;->healOwnRecord(Lcom/alamchat/app/Store;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 106
    :cond_0
    new-instance v0, Lcom/alamchat/app/Flow$$ExternalSyntheticLambda1;

    invoke-direct {v0, v1, p1, p0}, Lcom/alamchat/app/Flow$$ExternalSyntheticLambda1;-><init>(Lorg/json/JSONObject;Landroid/app/Activity;Lcom/alamchat/app/Store;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 118
    instance-of v1, v0, Lcom/alamchat/app/ApiError;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/alamchat/app/ApiError;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/alamchat/app/ApiError;->getStatus()I

    move-result v0

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    .line 119
    :goto_1
    new-instance v1, Lcom/alamchat/app/Flow$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0, p0, p1}, Lcom/alamchat/app/Flow$$ExternalSyntheticLambda2;-><init>(ILcom/alamchat/app/Store;Landroid/app/Activity;)V

    invoke-virtual {p1, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_2
    return-void
.end method

.method private static final route$lambda$5$lambda$3(Lorg/json/JSONObject;Landroid/app/Activity;Lcom/alamchat/app/Store;)V
    .locals 1

    const-string v0, "$activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$store"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p0, :cond_0

    .line 109
    new-instance p0, Landroid/content/Intent;

    move-object p2, p1

    check-cast p2, Landroid/content/Context;

    const-class v0, Lcom/alamchat/app/ChatsActivity;

    invoke-direct {p0, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, p0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 111
    :cond_0
    invoke-virtual {p2, p0}, Lcom/alamchat/app/Store;->saveProfile(Lorg/json/JSONObject;)V

    .line 112
    sget-object v0, Lcom/alamchat/app/Users;->INSTANCE:Lcom/alamchat/app/Users;

    invoke-virtual {p2}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2, p0}, Lcom/alamchat/app/Users;->put(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 113
    new-instance p0, Landroid/content/Intent;

    move-object p2, p1

    check-cast p2, Landroid/content/Context;

    const-class v0, Lcom/alamchat/app/ChatsActivity;

    invoke-direct {p0, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, p0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 115
    :goto_0
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method private static final route$lambda$5$lambda$4(ILcom/alamchat/app/Store;Landroid/app/Activity;)V
    .locals 1

    const-string v0, "$store"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$activity"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    invoke-static {p0, p1, p2}, Lcom/alamchat/app/SessionVerdict;->afterRoute(ILcom/alamchat/app/Store;Landroid/app/Activity;)V

    return-void
.end method

.method public static synthetic task$default(Lcom/alamchat/app/Flow;Landroid/app/Activity;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 18
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/alamchat/app/Flow;->task(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private static final task$lambda$0(Lkotlin/jvm/functions/Function0;Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V
    .locals 1

    const-string v0, "$block"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    :try_start_0
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p2, :cond_0

    .line 25
    new-instance p0, Lcom/alamchat/app/Flow$task$1$2;

    invoke-direct {p0, p2}, Lcom/alamchat/app/Flow$task$1$2;-><init>(Lkotlin/jvm/functions/Function0;)V

    :goto_0
    check-cast p0, Lkotlin/jvm/functions/Function0;

    invoke-static {p1, p0}, Lcom/alamchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 23
    :try_start_1
    new-instance v0, Lcom/alamchat/app/Flow$task$1$1;

    invoke-direct {v0, p1, p0}, Lcom/alamchat/app/Flow$task$1$1;-><init>(Landroid/app/Activity;Ljava/lang/Exception;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {p1, v0}, Lcom/alamchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p2, :cond_0

    .line 25
    new-instance p0, Lcom/alamchat/app/Flow$task$1$2;

    invoke-direct {p0, p2}, Lcom/alamchat/app/Flow$task$1$2;-><init>(Lkotlin/jvm/functions/Function0;)V

    goto :goto_0

    :cond_0
    :goto_1
    return-void

    :goto_2
    if-eqz p2, :cond_1

    new-instance v0, Lcom/alamchat/app/Flow$task$1$2;

    invoke-direct {v0, p2}, Lcom/alamchat/app/Flow$task$1$2;-><init>(Lkotlin/jvm/functions/Function0;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {p1, v0}, Lcom/alamchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    :cond_1
    throw p0
.end method


# virtual methods
.method public final healOwnRecord(Lcom/alamchat/app/Store;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 18

    move-object/from16 v0, p1

    move-object/from16 v8, p2

    const-string v1, ""

    const-string v2, "store"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "token"

    invoke-static {v8, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    :try_start_0
    sget-object v2, Lcom/alamchat/app/Fs;->INSTANCE:Lcom/alamchat/app/Fs;

    invoke-virtual/range {p1 .. p1}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v8}, Lcom/alamchat/app/Fs;->profile(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    const-string v10, "name"

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-eqz v9, :cond_1

    .line 37
    :try_start_1
    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "optString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    return-object v9

    .line 38
    :cond_1
    new-instance v13, Lkotlin/jvm/internal/Ref$LongRef;

    invoke-direct {v13}, Lkotlin/jvm/internal/Ref$LongRef;-><init>()V

    const-wide/16 v2, -0x1

    iput-wide v2, v13, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 39
    new-instance v14, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v14}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    iput-object v1, v14, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 40
    new-instance v15, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v15}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    iput-object v1, v15, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    .line 53
    :try_start_2
    sget-object v1, Lcom/alamchat/app/Fs;->INSTANCE:Lcom/alamchat/app/Fs;

    const-string v2, ""

    const-string v3, "chat"

    const/4 v5, 0x0

    const/16 v6, 0x12c

    const/4 v7, 0x1

    move-object/from16 v4, p2

    invoke-virtual/range {v1 .. v7}, Lcom/alamchat/app/Fs;->query(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;IZ)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_2

    check-cast v1, Ljava/lang/Iterable;

    .line 187
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlin/Pair;

    .line 53
    invoke-virtual {v2}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    invoke-static {v0, v13, v14, v15, v2}, Lcom/alamchat/app/Flow;->healOwnRecord$consider(Lcom/alamchat/app/Store;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lorg/json/JSONObject;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 57
    :catch_0
    :cond_2
    :try_start_3
    sget-object v1, Lcom/alamchat/app/Fs;->INSTANCE:Lcom/alamchat/app/Fs;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "userChats/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v8}, Lcom/alamchat/app/Fs;->getDoc(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 59
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v16

    const/4 v1, 0x0

    .line 61
    :goto_2
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x28

    if-ge v1, v2, :cond_4

    .line 62
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    add-int/lit8 v17, v1, 0x1

    .line 65
    :try_start_4
    sget-object v1, Lcom/alamchat/app/Fs;->INSTANCE:Lcom/alamchat/app/Fs;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "chats/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "messages"

    const/4 v5, 0x0

    const/16 v6, 0x3c

    const/4 v7, 0x1

    move-object/from16 v4, p2

    invoke-virtual/range {v1 .. v7}, Lcom/alamchat/app/Fs;->query(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;IZ)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_3

    check-cast v1, Ljava/lang/Iterable;

    .line 189
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlin/Pair;

    .line 66
    invoke-virtual {v2}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    invoke-static {v0, v13, v14, v15, v2}, Lcom/alamchat/app/Flow;->healOwnRecord$consider(Lcom/alamchat/app/Store;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lorg/json/JSONObject;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_3

    :catch_1
    :cond_3
    move/from16 v1, v17

    goto :goto_2

    .line 73
    :catch_2
    :cond_4
    :try_start_5
    iget-object v1, v14, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_5

    const/4 v1, 0x1

    goto :goto_4

    :cond_5
    const/4 v1, 0x0

    :goto_4
    if-eqz v1, :cond_7

    iget-object v1, v15, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_6

    const/4 v1, 0x1

    goto :goto_5

    :cond_6
    const/4 v1, 0x0

    :goto_5
    if-eqz v1, :cond_7

    return-object v9

    .line 74
    :cond_7
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 75
    iget-object v2, v14, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_8

    const/4 v2, 0x1

    goto :goto_6

    :cond_8
    const/4 v2, 0x0

    :goto_6
    if-eqz v2, :cond_9

    iget-object v2, v14, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-virtual {v1, v10, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 76
    :cond_9
    iget-object v2, v15, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_a

    goto :goto_7

    :cond_a
    const/4 v11, 0x0

    :goto_7
    if-eqz v11, :cond_b

    const-string v2, "photo"

    iget-object v3, v15, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 77
    :cond_b
    sget-object v2, Lcom/alamchat/app/Fs;->INSTANCE:Lcom/alamchat/app/Fs;

    invoke-virtual/range {p1 .. p1}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v8, v1}, Lcom/alamchat/app/Fs;->updateProfile(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    .line 78
    invoke-virtual {v0, v1}, Lcom/alamchat/app/Store;->saveProfile(Lorg/json/JSONObject;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_8

    :catch_3
    const/4 v1, 0x0

    :goto_8
    return-object v1
.end method

.method public final route(Landroid/app/Activity;)V
    .locals 5

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    sget-object v0, Lcom/alamchat/app/Store;->Companion:Lcom/alamchat/app/Store$Companion;

    move-object v1, p1

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/alamchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/alamchat/app/Store;

    move-result-object v0

    .line 88
    invoke-virtual {v0}, Lcom/alamchat/app/Store;->signedIn()Z

    move-result v2

    if-nez v2, :route_ret

    # عدّى شاشة الدخول: من هنا مفيش رجوع ليها غير بتسجيل خروج صريح
    invoke-static {v1}, Lcom/alamchat/app/SessionGuard;->pastLogin(Landroid/content/Context;)V

    goto :cond_0

    :route_ret

    return-void

    .line 93
    :cond_0
    invoke-virtual {v0}, Lcom/alamchat/app/Store;->profile()Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_2

    const-string v3, "name"

    .line 94
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "optString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_2

    .line 95
    sget-object v3, Lcom/alamchat/app/Users;->INSTANCE:Lcom/alamchat/app/Users;

    invoke-virtual {v0}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0, v2}, Lcom/alamchat/app/Users;->put(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 96
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/alamchat/app/ChatsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 97
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void

    .line 100
    :cond_2
    # من غير نت مفيش لازمة لنداء السيرفر: بندخل على المحادثات المحفوظة زي واتساب،
    # والتحديث بيحصل لوحده أول ما الشبكة ترجع.
    invoke-static {v1}, Lcom/alamchat/app/SessionVerdict;->hasNetwork(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :net_ok

    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/alamchat/app/ChatsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void

    :net_ok
    new-instance v1, Ljava/lang/Thread;

    .line 131
    new-instance v2, Lcom/alamchat/app/Flow$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0, p1}, Lcom/alamchat/app/Flow$$ExternalSyntheticLambda3;-><init>(Lcom/alamchat/app/Store;Landroid/app/Activity;)V

    .line 100
    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 131
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final task(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "block"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    new-instance v0, Ljava/lang/Thread;

    .line 27
    new-instance v1, Lcom/alamchat/app/Flow$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2, p1, p3}, Lcom/alamchat/app/Flow$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function0;Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    .line 19
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 27
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final toLogin(Landroid/app/Activity;)V
    .locals 3

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    # قاعدة واحدة: مفيش رجوع لشاشة الدخول بعد ما المستخدم عدّاها إلا بتسجيل خروج صريح،
    # ومفيش toLogin مرتين ورا بعض (ده كان بيعمل لوب بين الدخول والمحادثات)
    invoke-static {p1}, Lcom/alamchat/app/SessionGuard;->allowLogin(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :go

    return-void

    :go

    .line 11
    new-instance v0, Landroid/content/Intent;

    move-object v1, p1

    check-cast v1, Landroid/content/Context;

    const-class v2, Lcom/alamchat/app/LoginActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v1, 0x10008000

    .line 12
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 13
    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 14
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void
.end method
