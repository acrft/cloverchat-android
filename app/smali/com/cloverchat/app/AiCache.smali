.class public final Lcom/cloverchat/app/AiCache;
.super Ljava/lang/Object;
.source "AiCache.java"


# static fields
.field private static final KEEP:I = 0x1f4

.field private static work:Ljava/util/concurrent/ExecutorService;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static app(Landroid/content/Context;)Landroid/content/Context;
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 44
    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_b

    goto :goto_c

    :cond_b
    move-object p0, v0

    :goto_c
    return-object p0
.end method

.method public static cap(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 6

    if-eqz p0, :cond_5a

    .line 168
    :try_start_2
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v0

    const/16 v1, 0x1f4

    if-gt v0, v1, :cond_b

    goto :goto_5a

    .line 171
    :cond_b
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 172
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 173
    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_50

    .line 176
    new-instance v2, Lcom/cloverchat/app/AiCache$2;

    invoke-direct {v2, p0}, Lcom/cloverchat/app/AiCache$2;-><init>(Lorg/json/JSONObject;)V

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 183
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 184
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v1

    const/4 v1, 0x0

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    :goto_31
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v1, v3, :cond_38

    return-object v2

    .line 185
    :cond_38
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_4d

    .line 187
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4d
    add-int/lit8 v1, v1, 0x1

    goto :goto_31

    .line 174
    :cond_50
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_59
    .catchall {:try_start_2 .. :try_end_59} :catchall_5a

    goto :goto_14

    :catchall_5a
    :cond_5a
    :goto_5a
    return-object p0
.end method

.method private static copy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    .line 153
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 154
    :cond_7
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_1e

    .line 155
    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 156
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 158
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_1e

    goto :goto_7

    :catchall_1e
    :goto_1e
    return-void
.end method

.method public static entry(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 9

    const-string v0, "replyTo"

    const-string v1, "time"

    const-string v2, ""

    const/4 v3, 0x0

    :try_start_7
    const-string v4, "text"

    .line 104
    invoke-virtual {p1, v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 105
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_46

    const-string v6, "content"

    if-nez v5, :cond_19

    .line 106
    :try_start_15
    invoke-virtual {p1, v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 108
    :cond_19
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_20

    return-object v3

    .line 111
    :cond_20
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "role"

    if-nez p0, :cond_2b

    const-string p0, "user"

    .line 112
    :cond_2b
    invoke-virtual {v2, v5, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 113
    invoke-virtual {v2, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 114
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {p1, v1, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-virtual {v2, v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 115
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_45

    .line 117
    invoke-virtual {v2, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_45
    .catchall {:try_start_15 .. :try_end_45} :catchall_46

    :cond_45
    return-object v2

    :catchall_46
    return-object v3
.end method

.method public static keyOf(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 6

    const-string v0, "local-"

    :try_start_2
    const-string v1, "_key"

    const-string v2, ""

    .line 127
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 128
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_11

    return-object v1

    .line 131
    :cond_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p0, v2, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_27
    .catchall {:try_start_2 .. :try_end_27} :catchall_28

    return-object p0

    .line 133
    :catchall_28
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static load(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 8

    .line 79
    invoke-static {p0}, Lcom/cloverchat/app/AiCache;->app(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    .line 82
    :try_start_5
    sget-object v1, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "aiChats/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "messages"

    const/16 v4, 0x12c

    invoke-virtual {v1, v2, v3, p2, v4}, Lcom/cloverchat/app/Fs;->listObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_1e

    goto :goto_1f

    :catchall_1e
    move-object p2, v0

    .line 89
    :goto_1f
    :try_start_1f
    sget-object v1, Lcom/cloverchat/app/Cache;->INSTANCE:Lcom/cloverchat/app/Cache;

    invoke-virtual {v1, p0, p1}, Lcom/cloverchat/app/Cache;->loadAi(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_25
    .catchall {:try_start_1f .. :try_end_25} :catchall_25

    .line 93
    :catchall_25
    invoke-static {v0, p2}, Lcom/cloverchat/app/AiCache;->merge(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    .line 95
    :try_start_29
    sget-object v0, Lcom/cloverchat/app/Cache;->INSTANCE:Lcom/cloverchat/app/Cache;

    invoke-static {p2}, Lcom/cloverchat/app/AiCache;->cap(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, p0, p1, v1}, Lcom/cloverchat/app/Cache;->saveAi(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_32
    .catchall {:try_start_29 .. :try_end_32} :catchall_32

    :catchall_32
    return-object p2
.end method

.method public static merge(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 3

    .line 139
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 141
    :try_start_5
    invoke-static {p0, v0}, Lcom/cloverchat/app/AiCache;->copy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    .line 142
    invoke-static {p1, v0}, Lcom/cloverchat/app/AiCache;->copy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_b

    :catchall_b
    return-object v0
.end method

.method public static saveBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 6

    .line 50
    invoke-static {p0}, Lcom/cloverchat/app/AiCache;->app(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_28

    if-eqz p1, :cond_28

    .line 51
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_28

    if-nez p3, :cond_11

    goto :goto_28

    .line 54
    :cond_11
    invoke-static {p3}, Lcom/cloverchat/app/AiCache;->keyOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    .line 55
    invoke-static {p2, p3}, Lcom/cloverchat/app/AiCache;->entry(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    if-nez p2, :cond_1c

    return-void

    .line 59
    :cond_1c
    invoke-static {}, Lcom/cloverchat/app/AiCache;->work()Ljava/util/concurrent/ExecutorService;

    move-result-object p3

    new-instance v1, Lcom/cloverchat/app/AiCache$1;

    invoke-direct {v1, p0, p1, v0, p2}, Lcom/cloverchat/app/AiCache$1;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-interface {p3, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_28
    :goto_28
    return-void
.end method

.method private static declared-synchronized work()Ljava/util/concurrent/ExecutorService;
    .registers 2

    const-class v0, Lcom/cloverchat/app/AiCache;

    monitor-enter v0

    .line 34
    :try_start_3
    sget-object v1, Lcom/cloverchat/app/AiCache;->work:Ljava/util/concurrent/ExecutorService;

    if-nez v1, :cond_d

    .line 35
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Lcom/cloverchat/app/AiCache;->work:Ljava/util/concurrent/ExecutorService;

    .line 37
    :cond_d
    sget-object v1, Lcom/cloverchat/app/AiCache;->work:Ljava/util/concurrent/ExecutorService;
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_11

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0

    throw v1
.end method
