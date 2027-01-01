.class public final Lcom/cloverchat/app/OlderPage;
.super Ljava/lang/Object;
.source "OlderPage.java"


# static fields
.field private static final ID_MSGS:I = 0x7f050050

.field private static final ID_SCROLL:I = 0x7f050051

.field private static final PAGE:I = 0x28

.field private static final TAG:Ljava/lang/String; = "CloverChat"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Landroid/app/Activity;Landroid/view/ViewGroup;[Z[Z)V
    .locals 0

    .line 58
    invoke-static {p0, p1, p2, p3}, Lcom/cloverchat/app/OlderPage;->load(Landroid/app/Activity;Landroid/view/ViewGroup;[Z[Z)V

    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .locals 6

    const-string v0, "CloverChat"

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f050051

    .line 39
    :try_start_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    const v2, 0x7f050050

    .line 40
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    if-eqz v1, :cond_2

    if-nez v2, :cond_1

    goto :goto_0

    .line 42
    :cond_1
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 v3, 0x1

    new-array v4, v3, [Z

    new-array v3, v3, [Z

    .line 45
    new-instance v5, Lcom/cloverchat/app/OlderPage$1;

    invoke-direct {v5, v4, v3, p0, v2}, Lcom/cloverchat/app/OlderPage$1;-><init>([Z[ZLandroid/app/Activity;Landroid/view/ViewGroup;)V

    invoke-virtual {v1, v5}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    const-string p0, "older page: scroll listener attached"

    .line 52
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_2
    :goto_0
    return-void

    :catchall_0
    move-exception p0

    .line 54
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "older page: attach failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method private static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 132
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    .line 133
    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 126
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    .line 127
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 128
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static finish(Landroid/view/ViewGroup;Ljava/util/List;[Z[Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;[Z[Z)V"
        }
    .end annotation

    .line 100
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-nez p3, :cond_0

    const/4 p0, 0x0

    .line 101
    aput-boolean p0, p2, p0

    return-void

    .line 100
    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/View;

    invoke-virtual {p0, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_0
.end method

.method private static load(Landroid/app/Activity;Landroid/view/ViewGroup;[Z[Z)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "messages"

    const-string v5, "CloverChat"

    .line 59
    invoke-static/range {p0 .. p1}, Lcom/cloverchat/app/Skeleton;->showTop(Landroid/content/Context;Landroid/view/ViewGroup;)Ljava/util/List;

    move-result-object v6

    :try_start_0
    const-string v7, "store"

    .line 61
    invoke-static {v0, v7}, Lcom/cloverchat/app/OlderPage;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "chatId"

    .line 62
    invoke-static {v0, v8}, Lcom/cloverchat/app/OlderPage;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v7, :cond_a

    if-nez v8, :cond_0

    goto/16 :goto_5

    .line 64
    :cond_0
    :try_start_1
    invoke-static/range {p0 .. p0}, Lcom/cloverchat/app/OlderPage;->oldestTime(Landroid/app/Activity;)J

    move-result-wide v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-wide/16 v11, 0x0

    cmp-long v13, v9, v11

    if-gtz v13, :cond_1

    :try_start_2
    const-string v0, "older page: nothing loaded yet, skip"

    .line 65
    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1, v6, v2, v3}, Lcom/cloverchat/app/OlderPage;->finish(Landroid/view/ViewGroup;Ljava/util/List;[Z[Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :cond_1
    :try_start_3
    const-string v13, "token"

    .line 66
    invoke-static {v7, v13}, Lcom/cloverchat/app/OlderPage;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const-string v13, "com.cloverchat.app.Fs"

    .line 67
    invoke-static {v13}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    const-string v14, "INSTANCE"

    invoke-virtual {v13, v14}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v13

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 68
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v14

    const-string v15, "query"

    const/4 v11, 0x6

    new-array v12, v11, [Ljava/lang/Class;

    const-class v17, Ljava/lang/String;

    const/16 v18, 0x0

    aput-object v17, v12, v18

    const-class v17, Ljava/lang/String;

    const/4 v11, 0x1

    aput-object v17, v12, v11

    const-class v17, Ljava/lang/String;

    const/16 v20, 0x2

    aput-object v17, v12, v20

    .line 69
    const-class v17, Ljava/lang/Long;

    const/4 v11, 0x3

    aput-object v17, v12, v11

    sget-object v17, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v21, 0x4

    aput-object v17, v12, v21

    sget-object v17, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v22, 0x5

    aput-object v17, v12, v22

    .line 68
    invoke-virtual {v14, v15, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v12

    const/4 v14, 0x6

    new-array v14, v14, [Ljava/lang/Object;

    .line 70
    new-instance v15, Ljava/lang/StringBuilder;

    const-string v11, "chats/"

    invoke-direct {v15, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v14, v18

    const/4 v8, 0x1

    aput-object v4, v14, v8

    aput-object v7, v14, v20

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/4 v8, 0x3

    aput-object v7, v14, v8

    const/16 v7, 0x28

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v14, v21

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v7, v14, v22

    invoke-virtual {v12, v13, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 71
    instance-of v8, v7, Ljava/util/List;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v8, :cond_2

    :try_start_4
    check-cast v7, Ljava/util/List;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :cond_2
    :try_start_5
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 72
    :goto_0
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v11, "older page: got "

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " before time="

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v8, :cond_3

    const/4 v8, 0x1

    :try_start_6
    aput-boolean v8, v3, v18

    invoke-static {v1, v6, v2, v3}, Lcom/cloverchat/app/OlderPage;->finish(Landroid/view/ViewGroup;Ljava/util/List;[Z[Z)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    return-void

    .line 74
    :cond_3
    :try_start_7
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v11, "addBubble"

    const/4 v12, 0x3

    new-array v13, v12, [Ljava/lang/Class;

    const-class v12, Ljava/lang/String;

    aput-object v12, v13, v18

    const-class v12, Lorg/json/JSONObject;

    const/4 v14, 0x1

    aput-object v12, v13, v14

    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v12, v13, v20

    invoke-virtual {v8, v11, v13}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    .line 75
    invoke-virtual {v8, v14}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 76
    invoke-static {v0, v4}, Lcom/cloverchat/app/OlderPage;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 78
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v11
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    sub-int/2addr v11, v14

    const/4 v12, 0x0

    :goto_1
    if-gez v11, :cond_4

    .line 92
    :try_start_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "older page: rendered "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " of "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto/16 :goto_7

    .line 79
    :cond_4
    :try_start_9
    invoke-interface {v7, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    .line 80
    instance-of v14, v13, Lorg/json/JSONObject;

    if-nez v14, :cond_6

    :cond_5
    :goto_2
    move-object/from16 v19, v7

    :goto_3
    const/4 v1, 0x1

    const/4 v2, 0x3

    goto :goto_4

    .line 81
    :cond_6
    check-cast v13, Lorg/json/JSONObject;

    const-string v14, "time"

    const-wide/16 v1, 0x0

    .line 82
    invoke-virtual {v13, v14, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    cmp-long v16, v14, v1

    if-lez v16, :cond_5

    cmp-long v16, v14, v9

    if-ltz v16, :cond_7

    goto :goto_2

    :cond_7
    const-string v1, "id"

    const-string v2, "key"

    move-object/from16 v19, v7

    const-string v7, ""

    .line 86
    invoke-virtual {v13, v2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 87
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_8

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "older-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 88
    :cond_8
    instance-of v2, v4, Ljava/util/Map;

    if-eqz v2, :cond_9

    move-object v2, v4

    check-cast v2, Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    goto :goto_3

    :cond_9
    const/4 v2, 0x3

    new-array v7, v2, [Ljava/lang/Object;

    aput-object v1, v7, v18

    const/4 v1, 0x1

    aput-object v13, v7, v1

    .line 89
    sget-object v13, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v13, v7, v20

    invoke-virtual {v8, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    add-int/lit8 v12, v12, 0x1

    :goto_4
    add-int/lit8 v11, v11, -0x1

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v7, v19

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    goto :goto_6

    :cond_a
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 63
    :goto_5
    :try_start_a
    invoke-static {v1, v6, v2, v3}, Lcom/cloverchat/app/OlderPage;->finish(Landroid/view/ViewGroup;Ljava/util/List;[Z[Z)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    return-void

    :catchall_1
    move-exception v0

    .line 94
    :goto_6
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "older page: failed: "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    :goto_7
    invoke-static {v1, v6, v2, v3}, Lcom/cloverchat/app/OlderPage;->finish(Landroid/view/ViewGroup;Ljava/util/List;[Z[Z)V

    return-void
.end method

.method private static oldestTime(Landroid/app/Activity;)J
    .locals 8

    const-wide/16 v0, 0x0

    :try_start_0
    const-string v2, "messages"

    .line 107
    invoke-static {p0, v2}, Lcom/cloverchat/app/OlderPage;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 108
    instance-of v2, p0, Ljava/util/Map;

    if-nez v2, :cond_0

    return-wide v0

    .line 110
    :cond_0
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 111
    :try_start_1
    move-object v2, p0

    check-cast v2, Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-wide v3, v0

    .line 112
    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2

    .line 110
    monitor-exit p0

    return-wide v3

    .line 113
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 114
    instance-of v6, v5, Lorg/json/JSONObject;

    if-nez v6, :cond_3

    goto :goto_0

    .line 115
    :cond_3
    check-cast v5, Lorg/json/JSONObject;

    const-string v6, "time"

    invoke-virtual {v5, v6, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long v7, v5, v0

    if-lez v7, :cond_1

    cmp-long v7, v3, v0

    if-eqz v7, :cond_4

    cmp-long v7, v5, v3

    if-gez v7, :cond_1

    :cond_4
    move-wide v3, v5

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 110
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return-wide v0
.end method
