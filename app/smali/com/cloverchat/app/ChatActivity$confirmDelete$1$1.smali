.class final Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatActivity;->confirmDelete(Ljava/lang/String;)V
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
.field final synthetic $key:Ljava/lang/String;

.field final synthetic this$0:Lcom/cloverchat/app/ChatActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->$key:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 664
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 10

    const-string v0, "CloverChat"

    .line 665
    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v1}, Lcom/cloverchat/app/ChatActivity;->access$getStore$p(Lcom/cloverchat/app/ChatActivity;)Lcom/cloverchat/app/Store;

    move-result-object v1

    const-string v2, "store"

    const/4 v3, 0x0

    if-nez v1, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v3

    :cond_0
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v1

    .line 666
    iget-object v4, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v4}, Lcom/cloverchat/app/ChatActivity;->access$getMessages$p(Lcom/cloverchat/app/ChatActivity;)Ljava/util/LinkedHashMap;

    move-result-object v4

    iget-object v5, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->$key:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    if-eqz v4, :cond_1

    const-string v5, "_key"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_1
    move-object v4, v3

    :goto_0
    if-nez v4, :cond_2

    const-string v4, ""

    .line 668
    :cond_2
    iget-object v5, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v5}, Lcom/cloverchat/app/ChatActivity;->access$getMode$p(Lcom/cloverchat/app/ChatActivity;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "global"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "ai"

    const-string v7, "aiChats/"

    if-eqz v5, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "chat/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->$key:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    .line 669
    :cond_3
    iget-object v5, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v5}, Lcom/cloverchat/app/ChatActivity;->access$getMode$p(Lcom/cloverchat/app/ChatActivity;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const-string v8, "/messages/"

    if-eqz v5, :cond_7

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v9}, Lcom/cloverchat/app/ChatActivity;->access$getStore$p(Lcom/cloverchat/app/ChatActivity;)Lcom/cloverchat/app/Store;

    move-result-object v9

    if-nez v9, :cond_4

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v9, v3

    :cond_4
    invoke-virtual {v9}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 670
    move-object v8, v4

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-lez v8, :cond_5

    const/4 v8, 0x1

    goto :goto_1

    :cond_5
    const/4 v8, 0x0

    :goto_1
    if-eqz v8, :cond_6

    goto :goto_2

    :cond_6
    iget-object v4, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->$key:Ljava/lang/String;

    const-string v8, "ai-"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v4, v8}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 669
    :goto_2
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    .line 671
    :cond_7
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "chats/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v5}, Lcom/cloverchat/app/ChatActivity;->access$getChatId$p(Lcom/cloverchat/app/ChatActivity;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->$key:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 673
    :goto_3
    sget-object v5, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    invoke-virtual {v5, v4, v1}, Lcom/cloverchat/app/Fs;->delete(Ljava/lang/String;Ljava/lang/String;)V

    .line 675
    :try_start_0
    sget-object v5, Lcom/cloverchat/app/Rtdb;->INSTANCE:Lcom/cloverchat/app/Rtdb;

    invoke-virtual {v5, v4, v1}, Lcom/cloverchat/app/Rtdb;->remove(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v4

    invoke-static {v4}, Lcom/cloverchat/app/Fail;->delete(Ljava/lang/Throwable;)V

    .line 677
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "RTDB mirror failed: "

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 679
    :goto_4
    iget-object v4, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v4}, Lcom/cloverchat/app/ChatActivity;->access$getMode$p(Lcom/cloverchat/app/ChatActivity;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 682
    :try_start_1
    sget-object v4, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v6}, Lcom/cloverchat/app/ChatActivity;->access$getStore$p(Lcom/cloverchat/app/ChatActivity;)Lcom/cloverchat/app/Store;

    move-result-object v6

    if-nez v6, :cond_8

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v3

    :cond_8
    invoke-virtual {v6}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "messages"

    const/16 v7, 0x12c

    invoke-virtual {v4, v5, v6, v1, v7}, Lcom/cloverchat/app/Fs;->listObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 683
    sget-object v4, Lcom/cloverchat/app/Cache;->INSTANCE:Lcom/cloverchat/app/Cache;

    iget-object v5, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-virtual {v5}, Lcom/cloverchat/app/ChatActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "getApplicationContext(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v6}, Lcom/cloverchat/app/ChatActivity;->access$getStore$p(Lcom/cloverchat/app/ChatActivity;)Lcom/cloverchat/app/Store;

    move-result-object v6

    if-nez v6, :cond_9

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_5

    :cond_9
    move-object v3, v6

    :goto_5
    invoke-virtual {v3}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v5, v2, v1}, Lcom/cloverchat/app/Cache;->saveAi(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_6

    :catch_1
    move-exception v1

    .line 685
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "AI cache refresh failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 688
    :cond_a
    :goto_6
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;

    iget-object v2, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    iget-object v3, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->$key:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;-><init>(Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;)V

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method
