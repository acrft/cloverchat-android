.class public final Lcom/cloverchat/app/NotifierService;
.super Landroid/app/Service;
.source "NotifierService.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNotifierService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NotifierService.kt\ncom/cloverchat/app/NotifierService\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,104:1\n766#2:105\n857#2,2:106\n1963#2,14:109\n766#2:123\n857#2,2:124\n1963#2,14:126\n1#3:108\n*S KotlinDebug\n*F\n+ 1 NotifierService.kt\ncom/cloverchat/app/NotifierService\n*L\n72#1:105\n72#1:106,2\n84#1:109,14\n90#1:123\n90#1:124,2\n92#1:126,14\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0014\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0008\u0010\t\u001a\u0004\u0018\u00010\nH\u0016J\u0008\u0010\u000b\u001a\u00020\u000cH\u0016J\"\u0010\r\u001a\u00020\u000e2\u0008\u0010\t\u001a\u0004\u0018\u00010\n2\u0006\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\u000eH\u0016J\u0008\u0010\u0011\u001a\u00020\u000cH\u0002J\u0008\u0010\u0012\u001a\u00020\u000cH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/cloverchat/app/NotifierService;",
        "Landroid/app/Service;",
        "()V",
        "running",
        "",
        "worker",
        "Ljava/lang/Thread;",
        "onBind",
        "Landroid/os/IBinder;",
        "intent",
        "Landroid/content/Intent;",
        "onDestroy",
        "",
        "onStartCommand",
        "",
        "flags",
        "startId",
        "start",
        "tick",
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
.field private volatile running:Z

.field private worker:Ljava/lang/Thread;


# direct methods
.method public static synthetic $r8$lambda$Z9i2SebNbderZATQ1PBdAJUPKcE(Lcom/cloverchat/app/NotifierService;)V
    .locals 0

    invoke-static {p0}, Lcom/cloverchat/app/NotifierService;->start$lambda$0(Lcom/cloverchat/app/NotifierService;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private final start()V
    .locals 3

    .line 25
    iget-boolean v0, p0, Lcom/cloverchat/app/NotifierService;->running:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 26
    iput-boolean v0, p0, Lcom/cloverchat/app/NotifierService;->running:Z

    .line 27
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/cloverchat/app/NotifierService$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/cloverchat/app/NotifierService$$ExternalSyntheticLambda0;-><init>(Lcom/cloverchat/app/NotifierService;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 40
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 41
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setPriority(I)V

    .line 42
    iput-object v1, p0, Lcom/cloverchat/app/NotifierService;->worker:Ljava/lang/Thread;

    .line 43
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static final start$lambda$0(Lcom/cloverchat/app/NotifierService;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    :goto_0
    iget-boolean v0, p0, Lcom/cloverchat/app/NotifierService;->running:Z

    if-eqz v0, :cond_0

    .line 30
    :try_start_0
    invoke-direct {p0}, Lcom/cloverchat/app/NotifierService;->tick()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-wide/16 v0, 0x4e20

    .line 34
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    :cond_0
    return-void
.end method

.method private final tick()V
    .locals 27

    .line 47
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    move-object/from16 v8, p0

    check-cast v8, Landroid/content/Context;

    invoke-virtual {v0, v8}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v0

    .line 48
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->signedIn()Z

    move-result v1

    if-eqz v1, :cond_21

    sget-object v1, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-virtual {v1, v8}, Lcom/cloverchat/app/Notifier;->enabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_8

    .line 53
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 57
    sget-object v1, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "userChats/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v7}, Lcom/cloverchat/app/Fs;->getDoc(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_1

    return-void

    .line 58
    :cond_1
    invoke-virtual {v6}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v16

    .line 59
    :cond_2
    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "name"

    const-string v3, "uid"

    const-wide/16 v4, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    if-eqz v1, :cond_c

    .line 60
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 61
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_3

    goto :goto_0

    :cond_3
    const-string v10, "with"

    .line 62
    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 63
    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v10, v15

    check-cast v10, Ljava/lang/CharSequence;

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v10

    if-nez v10, :cond_4

    const/4 v10, 0x1

    goto :goto_1

    :cond_4
    const/4 v10, 0x0

    :goto_1
    if-nez v10, :cond_2

    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v10

    invoke-static {v15, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    goto :goto_0

    :cond_5
    const-string v10, "time"

    .line 64
    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v9

    cmp-long v11, v9, v4

    if-lez v11, :cond_2

    .line 66
    sget-object v11, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v11, v8, v1}, Lcom/cloverchat/app/Notifier;->seen(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v20

    cmp-long v11, v9, v20

    if-lez v11, :cond_2

    .line 68
    sget-object v11, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-virtual {v11, v8, v1, v9, v10}, Lcom/cloverchat/app/Notifier;->mark(Landroid/content/Context;Ljava/lang/String;J)V

    cmp-long v9, v20, v4

    if-eqz v9, :cond_2

    .line 70
    sget-object v4, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-virtual {v4}, Lcom/cloverchat/app/Notifier;->getOpenChat()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 71
    sget-object v9, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "chats/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "messages"

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    const/16 v14, 0xa

    const/4 v4, 0x0

    move-object v12, v7

    move-object v5, v15

    move v15, v4

    invoke-virtual/range {v9 .. v15}, Lcom/cloverchat/app/Fs;->query(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;IZ)Ljava/util/List;

    move-result-object v4

    if-nez v4, :cond_6

    goto/16 :goto_0

    .line 72
    :cond_6
    check-cast v4, Ljava/lang/Iterable;

    .line 105
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/Collection;

    .line 106
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_7
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lkotlin/Pair;

    .line 72
    invoke-virtual {v11}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/json/JSONObject;

    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    xor-int/lit8 v11, v11, 0x1

    if-eqz v11, :cond_7

    .line 106
    invoke-interface {v9, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 107
    :cond_8
    check-cast v9, Ljava/util/List;

    .line 73
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 74
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/Pair;

    invoke-virtual {v3}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    .line 75
    sget-object v19, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-static {v3}, Lcom/cloverchat/app/FsKt;->messageTime(Lorg/json/JSONObject;)J

    move-result-wide v22

    sget-object v4, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-virtual {v4}, Lcom/cloverchat/app/Notifier;->getOpenChat()Ljava/lang/String;

    move-result-object v25

    const/16 v26, 0x0

    move-object/from16 v24, v1

    invoke-virtual/range {v19 .. v26}, Lcom/cloverchat/app/Notifier;->shouldNotify(JJLjava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 76
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_9

    const/16 v17, 0x1

    :cond_9
    if-eqz v17, :cond_b

    .line 77
    sget-object v2, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    invoke-virtual {v2, v5}, Lcom/cloverchat/app/Users;->real(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_a

    sget-object v4, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    invoke-virtual {v4, v2}, Lcom/cloverchat/app/Users;->displayName(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_b

    :cond_a
    const-string v2, "\u0631\u0633\u0627\u0644\u0629 \u062c\u062f\u064a\u062f\u0629"

    .line 76
    :cond_b
    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    .line 79
    sget-object v2, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v9, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-virtual {v9, v3}, Lcom/cloverchat/app/Notifier;->preview(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "dm"

    move-object v3, v1

    move-object v1, v2

    move-object v2, v8

    move-object v11, v5

    move-object v5, v9

    move-object v9, v6

    move-object v6, v11

    move-object v12, v7

    move-object v7, v10

    invoke-virtual/range {v1 .. v7}, Lcom/cloverchat/app/Notifier;->post(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-object v6, v9

    move-object v7, v12

    goto/16 :goto_0

    :cond_c
    move-object v12, v7

    .line 82
    sget-object v1, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    const-string v6, "chat"

    invoke-virtual {v1, v8, v6}, Lcom/cloverchat/app/Notifier;->seen(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v19

    .line 83
    sget-object v9, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    const-string v10, ""

    const-string v11, "chat"

    const/4 v1, 0x0

    cmp-long v7, v19, v4

    if-lez v7, :cond_d

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    move-object v13, v4

    goto :goto_3

    :cond_d
    move-object v13, v1

    :goto_3
    const/16 v14, 0x14

    const/4 v15, 0x0

    invoke-virtual/range {v9 .. v15}, Lcom/cloverchat/app/Fs;->query(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;IZ)Ljava/util/List;

    move-result-object v4

    if-nez v4, :cond_e

    return-void

    .line 84
    :cond_e
    check-cast v4, Ljava/lang/Iterable;

    .line 109
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .line 110
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_f

    move-object v9, v1

    goto :goto_4

    .line 111
    :cond_f
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 112
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_10

    goto :goto_4

    .line 113
    :cond_10
    move-object v10, v9

    check-cast v10, Lkotlin/Pair;

    .line 84
    invoke-virtual {v10}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/json/JSONObject;

    invoke-static {v10}, Lcom/cloverchat/app/FsKt;->messageTime(Lorg/json/JSONObject;)J

    move-result-wide v10

    .line 115
    :cond_11
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 116
    move-object v13, v12

    check-cast v13, Lkotlin/Pair;

    .line 84
    invoke-virtual {v13}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/json/JSONObject;

    invoke-static {v13}, Lcom/cloverchat/app/FsKt;->messageTime(Lorg/json/JSONObject;)J

    move-result-wide v13

    cmp-long v15, v10, v13

    if-gez v15, :cond_12

    move-object v9, v12

    move-wide v10, v13

    .line 121
    :cond_12
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-nez v12, :cond_11

    .line 84
    :goto_4
    check-cast v9, Lkotlin/Pair;

    if-nez v9, :cond_13

    return-void

    .line 85
    :cond_13
    invoke-virtual {v9}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    invoke-static {v5}, Lcom/cloverchat/app/FsKt;->messageTime(Lorg/json/JSONObject;)J

    move-result-wide v9

    cmp-long v5, v9, v19

    if-gtz v5, :cond_14

    return-void

    .line 87
    :cond_14
    sget-object v5, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-virtual {v5, v8, v6, v9, v10}, Lcom/cloverchat/app/Notifier;->mark(Landroid/content/Context;Ljava/lang/String;J)V

    if-nez v7, :cond_15

    return-void

    .line 89
    :cond_15
    sget-object v5, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-virtual {v5}, Lcom/cloverchat/app/Notifier;->getOpenChat()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16

    return-void

    .line 123
    :cond_16
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 124
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_17
    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_19

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lkotlin/Pair;

    .line 90
    invoke-virtual {v7}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/json/JSONObject;

    invoke-static {v9}, Lcom/cloverchat/app/FsKt;->messageTime(Lorg/json/JSONObject;)J

    move-result-wide v9

    cmp-long v11, v9, v19

    if-lez v11, :cond_18

    invoke-virtual {v7}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/json/JSONObject;

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_18

    const/4 v7, 0x1

    goto :goto_6

    :cond_18
    const/4 v7, 0x0

    :goto_6
    if-eqz v7, :cond_17

    .line 124
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 125
    :cond_19
    check-cast v5, Ljava/util/List;

    .line 91
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a

    return-void

    .line 92
    :cond_1a
    check-cast v5, Ljava/lang/Iterable;

    .line 126
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    .line 127
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_7

    .line 128
    :cond_1b
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 129
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1c

    goto :goto_7

    .line 130
    :cond_1c
    move-object v0, v1

    check-cast v0, Lkotlin/Pair;

    .line 92
    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/cloverchat/app/FsKt;->messageTime(Lorg/json/JSONObject;)J

    move-result-wide v3

    .line 132
    :cond_1d
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 133
    move-object v5, v0

    check-cast v5, Lkotlin/Pair;

    .line 92
    invoke-virtual {v5}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    invoke-static {v5}, Lcom/cloverchat/app/FsKt;->messageTime(Lorg/json/JSONObject;)J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-gez v7, :cond_1e

    move-object v1, v0

    move-wide v3, v5

    .line 138
    :cond_1e
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 139
    :goto_7
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Lkotlin/Pair;

    .line 92
    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 93
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_1f

    const/16 v17, 0x1

    :cond_1f
    if-eqz v17, :cond_20

    const-string v1, "\u0627\u0644\u0634\u0627\u062a \u0627\u0644\u0639\u0627\u0645"

    :cond_20
    move-object v4, v1

    check-cast v4, Ljava/lang/String;

    .line 94
    sget-object v1, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    const-string v3, "chat"

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v2, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-virtual {v2, v0}, Lcom/cloverchat/app/Notifier;->preview(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v5

    const-string v6, ""

    const-string v7, "global"

    move-object v2, v8

    invoke-virtual/range {v1 .. v7}, Lcom/cloverchat/app/Notifier;->post(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    :catch_0
    return-void

    .line 49
    :cond_21
    :goto_8
    invoke-virtual/range {p0 .. p0}, Lcom/cloverchat/app/NotifierService;->stopSelf()V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 98
    iput-boolean v0, p0, Lcom/cloverchat/app/NotifierService;->running:Z

    .line 99
    iget-object v0, p0, Lcom/cloverchat/app/NotifierService;->worker:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_0
    const/4 v0, 0x0

    .line 100
    iput-object v0, p0, Lcom/cloverchat/app/NotifierService;->worker:Ljava/lang/Thread;

    .line 101
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/cloverchat/app/NotifierService;->start()V

    const/4 p1, 0x1

    return p1
.end method
