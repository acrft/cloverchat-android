.class Lcom/cloverchat/app/ContactSync$1;
.super Ljava/lang/Object;
.source "ContactSync.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ContactSync;->runNow(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$app:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/cloverchat/app/ContactSync$1;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    const/4 v0, 0x0

    .line 106
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    iget-object v2, p0, Lcom/cloverchat/app/ContactSync$1;->val$app:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v1

    if-eqz v1, :cond_c

    .line 107
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->signedIn()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_8

    .line 110
    :cond_0
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v2

    .line 111
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v1

    .line 112
    iget-object v3, p0, Lcom/cloverchat/app/ContactSync$1;->val$app:Landroid/content/Context;

    invoke-static {v3}, Lcom/cloverchat/app/ContactSync;->access$0(Landroid/content/Context;)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_c

    .line 113
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto/16 :goto_8

    .line 116
    :cond_1
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    .line 117
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    if-ge v6, v5, :cond_9

    const/16 v8, 0x3e8

    if-lt v6, v8, :cond_2

    goto/16 :goto_5

    :cond_2
    add-int/lit8 v8, v6, 0x64

    .line 119
    :try_start_1
    invoke-static {v8, v5}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-interface {v3, v6, v9}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v6

    .line 120
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    const/4 v10, 0x0

    .line 121
    :goto_1
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v11

    if-lt v10, v11, :cond_8

    .line 124
    invoke-static {v9}, Lcom/cloverchat/app/LocalName;->holdPhones(Lorg/json/JSONArray;)V

    .line 125
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v10, "idToken"

    .line 126
    invoke-virtual {v6, v10, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "phones"

    .line 127
    invoke-virtual {v6, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 128
    sget-object v9, Lcom/cloverchat/app/Worker;->INSTANCE:Lcom/cloverchat/app/Worker;

    const-string v10, "/contacts/match"

    invoke-virtual {v9, v10, v6}, Lcom/cloverchat/app/Worker;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_3

    const/4 v7, 0x1

    :cond_3
    if-nez v6, :cond_4

    const/4 v6, 0x0

    goto :goto_2

    :cond_4
    const-string v9, "uids"

    .line 132
    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    :goto_2
    if-nez v6, :cond_5

    goto :goto_4

    :cond_5
    const/4 v9, 0x0

    .line 136
    :goto_3
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-lt v9, v10, :cond_6

    :goto_4
    move v6, v8

    goto :goto_0

    :cond_6
    const-string v10, ""

    .line 137
    invoke-virtual {v6, v9, v10}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_7

    .line 138
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_7

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_7

    .line 139
    invoke-virtual {v4, v10}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_7
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 122
    :cond_8
    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 143
    :cond_9
    :goto_5
    invoke-static {v4}, Lcom/cloverchat/app/LocalName;->zipUids(Ljava/util/Collection;)V

    .line 145
    invoke-virtual {v4}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_a

    goto :goto_7

    :cond_a
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v4, 0x96

    if-lt v0, v4, :cond_b

    :goto_7
    if-eqz v7, :cond_d

    goto :goto_a

    :cond_b
    add-int/lit8 v0, v0, 0x1

    .line 151
    :try_start_2
    sget-object v4, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    invoke-virtual {v4, v3, v1}, Lcom/cloverchat/app/Users;->fetch(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_6

    .line 153
    :catchall_0
    :try_start_3
    invoke-static {}, Lcom/cloverchat/app/Fail;->contacts()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_6

    :catchall_1
    nop

    move v0, v7

    goto :goto_9

    :cond_c
    :goto_8
    return-void

    :catchall_2
    nop

    :goto_9
    if-eqz v0, :cond_d

    .line 161
    :goto_a
    iget-object v0, p0, Lcom/cloverchat/app/ContactSync$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lcom/cloverchat/app/ContactSync;->markSynced(Landroid/content/Context;)V

    :cond_d
    return-void
.end method
