.class final Lcom/cloverchat/app/ChatsActivity$applyUnread$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatsActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatsActivity;->applyUnread(Landroid/view/View;Ljava/lang/String;J)V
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
    value = "SMAP\nChatsActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChatsActivity.kt\ncom/cloverchat/app/ChatsActivity$applyUnread$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,737:1\n1774#2,4:738\n1#3:742\n*S KotlinDebug\n*F\n+ 1 ChatsActivity.kt\ncom/cloverchat/app/ChatsActivity$applyUnread$1\n*L\n606#1:738,4\n*E\n"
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
.field final synthetic $badge:Landroid/widget/TextView;

.field final synthetic $chatId:Ljava/lang/String;

.field final synthetic $lastTime:J

.field final synthetic $seen:J

.field final synthetic this$0:Lcom/cloverchat/app/ChatsActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatsActivity;Ljava/lang/String;JJLandroid/widget/TextView;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->$chatId:Ljava/lang/String;

    iput-wide p3, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->$seen:J

    iput-wide p5, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->$lastTime:J

    iput-object p7, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->$badge:Landroid/widget/TextView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 598
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 9

    .line 599
    iget-object v0, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatsActivity;->access$getStore$p(Lcom/cloverchat/app/ChatsActivity;)Lcom/cloverchat/app/Store;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "store"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v5

    .line 600
    iget-object v0, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->$chatId:Ljava/lang/String;

    const-string v2, "chat"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 601
    sget-object v2, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    const-string v3, ""

    const-string v4, "chat"

    iget-wide v6, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->$seen:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/16 v7, 0x64

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/cloverchat/app/Fs;->query(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;IZ)Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 603
    :cond_1
    sget-object v2, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "chats/"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->$chatId:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "messages"

    iget-wide v6, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->$seen:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/16 v7, 0x64

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Lcom/cloverchat/app/Fs;->query(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;IZ)Ljava/util/List;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_2

    return-void

    .line 606
    :cond_2
    check-cast v0, Ljava/lang/Iterable;

    iget-object v2, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    .line 738
    instance-of v3, v0, Ljava/util/Collection;

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    move-object v3, v0

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_2

    .line 740
    :cond_3
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/Pair;

    .line 606
    invoke-virtual {v3}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    const-string v5, "uid"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Lcom/cloverchat/app/ChatsActivity;->access$getStore$p(Lcom/cloverchat/app/ChatsActivity;)Lcom/cloverchat/app/Store;

    move-result-object v5

    if-nez v5, :cond_5

    const-string v5, "store"

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v1

    :cond_5
    invoke-virtual {v5}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_4

    add-int/lit8 v4, v4, 0x1

    if-gez v4, :cond_4

    .line 740
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_1

    .line 607
    :cond_6
    :goto_2
    iget-object v0, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatsActivity;->access$getUnreadCache$p(Lcom/cloverchat/app/ChatsActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    iget-object v2, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->$chatId:Ljava/lang/String;

    iget-wide v5, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->$lastTime:J

    monitor-enter v0

    :try_start_0
    invoke-static {v1}, Lcom/cloverchat/app/ChatsActivity;->access$getUnreadCache$p(Lcom/cloverchat/app/ChatsActivity;)Ljava/util/HashMap;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    new-instance v3, Lkotlin/Pair;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v3, v5, v6}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    .line 608
    iget-object v0, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/cloverchat/app/ChatsActivity$applyUnread$1$2;

    iget-object v2, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    iget-object v3, p0, Lcom/cloverchat/app/ChatsActivity$applyUnread$1;->$badge:Landroid/widget/TextView;

    invoke-direct {v1, v2, v3, v4}, Lcom/cloverchat/app/ChatsActivity$applyUnread$1$2;-><init>(Lcom/cloverchat/app/ChatsActivity;Landroid/widget/TextView;I)V

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    return-void

    :catchall_0
    move-exception v1

    .line 607
    monitor-exit v0

    throw v1
.end method
