.class final Lcom/cloverchat/app/ChatsActivity$connect$2;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatsActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatsActivity;->connect()V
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
.field final synthetic this$0:Lcom/cloverchat/app/ChatsActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatsActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 232
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatsActivity$connect$2;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 13

    const-string v0, "store"

    const-string v1, "userChats/"

    const/4 v2, 0x0

    .line 236
    :try_start_0
    sget-object v3, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    iget-object v4, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v4}, Lcom/cloverchat/app/ChatsActivity;->access$getStore$p(Lcom/cloverchat/app/ChatsActivity;)Lcom/cloverchat/app/Store;

    move-result-object v4

    if-nez v4, :cond_0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v2

    :cond_0
    invoke-virtual {v4}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v5}, Lcom/cloverchat/app/ChatsActivity;->access$getStore$p(Lcom/cloverchat/app/ChatsActivity;)Lcom/cloverchat/app/Store;

    move-result-object v5

    if-nez v5, :cond_1

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v2

    :cond_1
    invoke-virtual {v5}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/cloverchat/app/Fs;->profile(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_2

    :catch_0
    move-exception v3

    iget-object v4, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    check-cast v4, Landroid/app/Activity;

    invoke-static {v4, v3}, Lcom/cloverchat/app/Fail;->listDiag(Landroid/app/Activity;Ljava/lang/Throwable;)V

    move-object v3, v2

    :goto_0
    if-eqz v3, :cond_4

    .line 241
    :try_start_1
    iget-object v4, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v4}, Lcom/cloverchat/app/ChatsActivity;->access$getStore$p(Lcom/cloverchat/app/ChatsActivity;)Lcom/cloverchat/app/Store;

    move-result-object v4

    if-nez v4, :cond_2

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v2

    :cond_2
    invoke-virtual {v4, v3}, Lcom/cloverchat/app/Store;->saveProfile(Lorg/json/JSONObject;)V

    .line 242
    sget-object v4, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    iget-object v5, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v5}, Lcom/cloverchat/app/ChatsActivity;->access$getStore$p(Lcom/cloverchat/app/ChatsActivity;)Lcom/cloverchat/app/Store;

    move-result-object v5

    if-nez v5, :cond_3

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v2

    :cond_3
    invoke-virtual {v5}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Lcom/cloverchat/app/Users;->put(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 245
    :cond_4
    :try_start_2
    sget-object v4, Lcom/cloverchat/app/Reads;->INSTANCE:Lcom/cloverchat/app/Reads;

    iget-object v5, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    move-object v6, v5

    check-cast v6, Landroid/content/Context;

    invoke-static {v5}, Lcom/cloverchat/app/ChatsActivity;->access$getStore$p(Lcom/cloverchat/app/ChatsActivity;)Lcom/cloverchat/app/Store;

    move-result-object v5

    if-nez v5, :cond_5

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v2

    :cond_5
    invoke-virtual {v5}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v5

    iget-object v7, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v7}, Lcom/cloverchat/app/ChatsActivity;->access$getStore$p(Lcom/cloverchat/app/ChatsActivity;)Lcom/cloverchat/app/Store;

    move-result-object v7

    if-nez v7, :cond_6

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v2

    :cond_6
    invoke-virtual {v7}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v5, v7}, Lcom/cloverchat/app/Reads;->sync(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 246
    :catchall_1
    :try_start_3
    iget-object v4, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    check-cast v4, Landroid/app/Activity;

    new-instance v5, Lcom/cloverchat/app/ChatsActivity$connect$2$1;

    iget-object v6, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-direct {v5, v6}, Lcom/cloverchat/app/ChatsActivity$connect$2$1;-><init>(Lcom/cloverchat/app/ChatsActivity;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    invoke-static {v4, v5}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    .line 247
    iget-object v4, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    check-cast v4, Landroid/app/Activity;

    new-instance v5, Lcom/cloverchat/app/ChatsActivity$connect$2$2;

    iget-object v6, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-direct {v5, v3, v6}, Lcom/cloverchat/app/ChatsActivity$connect$2$2;-><init>(Lorg/json/JSONObject;Lcom/cloverchat/app/ChatsActivity;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    invoke-static {v4, v5}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    .line 252
    iget-object v3, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v3}, Lcom/cloverchat/app/ChatsActivity;->access$getStream$p(Lcom/cloverchat/app/ChatsActivity;)Lcom/cloverchat/app/FsPoller;

    move-result-object v3

    if-nez v3, :cond_9

    .line 253
    new-instance v3, Lcom/cloverchat/app/FsPoller;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v1}, Lcom/cloverchat/app/ChatsActivity;->access$getStore$p(Lcom/cloverchat/app/ChatsActivity;)Lcom/cloverchat/app/Store;

    move-result-object v1

    if-nez v1, :cond_7

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_7
    move-object v2, v1

    :goto_1
    invoke-virtual {v2}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "chats"

    const/16 v7, 0x64

    const-wide/32 v8, 0xea60

    const/4 v10, 0x6

    new-instance v0, Lcom/cloverchat/app/ChatsActivity$connect$2$s$1;

    iget-object v1, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-direct {v0, v1}, Lcom/cloverchat/app/ChatsActivity$connect$2$s$1;-><init>(Lcom/cloverchat/app/ChatsActivity;)V

    move-object v11, v0

    check-cast v11, Lkotlin/jvm/functions/Function0;

    new-instance v0, Lcom/cloverchat/app/ChatsActivity$connect$2$s$2;

    iget-object v1, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-direct {v0, v1}, Lcom/cloverchat/app/ChatsActivity$connect$2$s$2;-><init>(Lcom/cloverchat/app/ChatsActivity;)V

    move-object v12, v0

    check-cast v12, Lkotlin/jvm/functions/Function3;

    move-object v4, v3

    invoke-direct/range {v4 .. v12}, Lcom/cloverchat/app/FsPoller;-><init>(Ljava/lang/String;Ljava/lang/String;IJILkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function3;)V

    const-string v0, "list"

    .line 256
    invoke-virtual {v3, v0}, Lcom/cloverchat/app/FsPoller;->setScope(Ljava/lang/String;)V

    .line 257
    iget-object v0, p0, Lcom/cloverchat/app/ChatsActivity$connect$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v0, v3}, Lcom/cloverchat/app/ChatsActivity;->access$setStream$p(Lcom/cloverchat/app/ChatsActivity;Lcom/cloverchat/app/FsPoller;)V

    .line 258
    invoke-virtual {v3}, Lcom/cloverchat/app/FsPoller;->start()V

    invoke-static {v3}, Lcom/cloverchat/app/Live;->add(Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    .line 261
    :goto_2
    sget-object v1, Lcom/cloverchat/app/PollStat;->INSTANCE:Lcom/cloverchat/app/PollStat;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_8

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-string v0, "getSimpleName(...)"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_8
    invoke-virtual {v1, v2}, Lcom/cloverchat/app/PollStat;->setLastError(Ljava/lang/String;)V

    :cond_9
    :goto_3
    return-void
.end method
