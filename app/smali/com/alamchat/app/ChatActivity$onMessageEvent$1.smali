.class final Lcom/alamchat/app/ChatActivity$onMessageEvent$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alamchat/app/ChatActivity;->onMessageEvent(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChatActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChatActivity.kt\ncom/alamchat/app/ChatActivity$onMessageEvent$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1132:1\n1#2:1133\n1045#3:1134\n1726#3,3:1135\n1549#3:1138\n1620#3,3:1139\n1549#3:1142\n1620#3,3:1143\n*S KotlinDebug\n*F\n+ 1 ChatActivity.kt\ncom/alamchat/app/ChatActivity$onMessageEvent$1\n*L\n271#1:1134\n278#1:1135,3\n281#1:1138\n281#1:1139,3\n287#1:1142\n287#1:1143,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/alamchat/app/ChatActivity;


# direct methods
.method constructor <init>(Lcom/alamchat/app/ChatActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 266
    invoke-virtual {p0}, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 9

    .line 268
    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v0}, Lcom/alamchat/app/ChatActivity;->access$getLocalEcho$p(Lcom/alamchat/app/ChatActivity;)Ljava/util/LinkedHashMap;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 269
    iget-object v3, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v3}, Lcom/alamchat/app/ChatActivity;->access$getMessages$p(Lcom/alamchat/app/ChatActivity;)Ljava/util/LinkedHashMap;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v3}, Lcom/alamchat/app/ChatActivity;->access$getMessages$p(Lcom/alamchat/app/ChatActivity;)Ljava/util/LinkedHashMap;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 271
    :cond_1
    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v0}, Lcom/alamchat/app/ChatActivity;->access$getMessages$p(Lcom/alamchat/app/ChatActivity;)Ljava/util/LinkedHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    monitor-enter v0

    :try_start_0
    invoke-static {v1}, Lcom/alamchat/app/ChatActivity;->access$getMessages$p(Lcom/alamchat/app/ChatActivity;)Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    const-string v2, "<get-entries>(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 1134
    new-instance v2, Lcom/alamchat/app/ChatActivity$onMessageEvent$1$invoke$lambda$1$$inlined$sortedBy$1;

    invoke-direct {v2}, Lcom/alamchat/app/ChatActivity$onMessageEvent$1$invoke$lambda$1$$inlined$sortedBy$1;-><init>()V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 271
    monitor-exit v0

    .line 273
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 274
    iget-object v2, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v2}, Lcom/alamchat/app/ChatActivity;->access$getMsgs$p(Lcom/alamchat/app/ChatActivity;)Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_2

    const-string v2, "msgs"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v3

    :cond_2
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v2, :cond_5

    .line 275
    iget-object v6, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v6}, Lcom/alamchat/app/ChatActivity;->access$getMsgs$p(Lcom/alamchat/app/ChatActivity;)Landroid/widget/LinearLayout;

    move-result-object v6

    if-nez v6, :cond_3

    const-string v6, "msgs"

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v3

    :cond_3
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    .line 276
    instance-of v7, v6, Ljava/lang/String;

    if-eqz v7, :cond_4

    invoke-virtual {v0, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 278
    :cond_5
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0xa

    if-ne v2, v5, :cond_a

    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .line 1135
    instance-of v5, v2, Ljava/util/Collection;

    const/4 v7, 0x1

    if-eqz v5, :cond_6

    move-object v5, v2

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_2

    .line 1136
    :cond_6
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 278
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    const/4 v7, 0x0

    :cond_8
    :goto_2
    if-eqz v7, :cond_a

    .line 280
    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v0}, Lcom/alamchat/app/ChatActivity;->access$refreshStamps(Lcom/alamchat/app/ChatActivity;)V

    .line 281
    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    .line 1138
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v2, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 1139
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1140
    check-cast v3, Ljava/util/Map$Entry;

    .line 281
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    const-string v4, "<get-value>(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lorg/json/JSONObject;

    .line 1140
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1141
    :cond_9
    check-cast v1, Ljava/util/List;

    .line 281
    invoke-static {v0, v1}, Lcom/alamchat/app/ChatActivity;->access$markReceipts(Lcom/alamchat/app/ChatActivity;Ljava/util/List;)V

    # نفس المسار اللي بيشتغل: بعد ما الرسايل الجديدة تتعلّم، علّم اللي على الشاشة فعلاً
    :try_start_stamp0
    invoke-static {v0}, Lcom/alamchat/app/Stamp;->onOpen(Lcom/alamchat/app/ChatActivity;)V
    :try_end_stamp0
    .catch Ljava/lang/Throwable; {:try_start_stamp0 .. :try_end_stamp0} :catch_stamp0

    goto :goto_stamp0

    :catch_stamp0
    :goto_stamp0

    .line 282
    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v0}, Lcom/alamchat/app/ChatActivity;->access$scrollDown(Lcom/alamchat/app/ChatActivity;)V

    return-void

    .line 285
    :cond_a
    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v0}, Lcom/alamchat/app/ChatActivity;->access$getMsgs$p(Lcom/alamchat/app/ChatActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-nez v0, :cond_b

    const-string v0, "msgs"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_4

    :cond_b
    move-object v3, v0

    :goto_4
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 286
    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v0}, Lcom/alamchat/app/ChatActivity;->access$getMarkers$p(Lcom/alamchat/app/ChatActivity;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 287
    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .line 1142
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1143
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1144
    check-cast v5, Ljava/util/Map$Entry;

    .line 287
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    const-string v6, "<get-value>(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lorg/json/JSONObject;

    .line 1144
    invoke-interface {v3, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 1145
    :cond_c
    check-cast v3, Ljava/util/List;

    .line 287
    invoke-static {v0, v3}, Lcom/alamchat/app/ChatActivity;->access$markReceipts(Lcom/alamchat/app/ChatActivity;Ljava/util/List;)V

    # نفس المسار اللي بيشتغل: بعد ما الرسايل الجديدة تتعلّم، علّم اللي على الشاشة فعلاً
    :try_start_stamp1
    invoke-static {v0}, Lcom/alamchat/app/Stamp;->onOpen(Lcom/alamchat/app/ChatActivity;)V
    :try_end_stamp1
    .catch Ljava/lang/Throwable; {:try_start_stamp1 .. :try_end_stamp1} :catch_stamp1

    goto :goto_stamp1

    :catch_stamp1
    :goto_stamp1

    .line 288
    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    const-string v2, ""

    invoke-static {v0, v2}, Lcom/alamchat/app/ChatActivity;->access$setLastDayKey$p(Lcom/alamchat/app/ChatActivity;Ljava/lang/String;)V

    .line 289
    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    const-wide/16 v2, 0x0

    invoke-static {v0, v2, v3}, Lcom/alamchat/app/ChatActivity;->access$setLastRenderedTime$p(Lcom/alamchat/app/ChatActivity;J)V

    .line 290
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v3, v2, v1, v4}, Lcom/alamchat/app/ChatActivity;->access$addBubble(Lcom/alamchat/app/ChatActivity;Ljava/lang/String;Lorg/json/JSONObject;Z)V

    goto :goto_6

    .line 291
    :cond_d
    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$onMessageEvent$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v0}, Lcom/alamchat/app/ChatActivity;->access$scrollDown(Lcom/alamchat/app/ChatActivity;)V

    return-void

    :catchall_0
    move-exception v1

    .line 271
    monitor-exit v0

    throw v1
.end method
