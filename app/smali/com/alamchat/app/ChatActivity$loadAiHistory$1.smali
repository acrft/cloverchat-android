.class final Lcom/alamchat/app/ChatActivity$loadAiHistory$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alamchat/app/ChatActivity;->loadAiHistory()V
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
.field final synthetic this$0:Lcom/alamchat/app/ChatActivity;


# direct methods
.method constructor <init>(Lcom/alamchat/app/ChatActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/alamchat/app/ChatActivity$loadAiHistory$1;->this$0:Lcom/alamchat/app/ChatActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 942
    invoke-virtual {p0}, Lcom/alamchat/app/ChatActivity$loadAiHistory$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 7

    .line 943
    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$loadAiHistory$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v0}, Lcom/alamchat/app/ChatActivity;->access$getStore$p(Lcom/alamchat/app/ChatActivity;)Lcom/alamchat/app/Store;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "store"

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0}, Lcom/alamchat/app/Store;->token()Ljava/lang/String;

    move-result-object v0

    .line 944
    sget-object v3, Lcom/alamchat/app/Fs;->INSTANCE:Lcom/alamchat/app/Fs;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "aiChats/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/alamchat/app/ChatActivity$loadAiHistory$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v5}, Lcom/alamchat/app/ChatActivity;->access$getStore$p(Lcom/alamchat/app/ChatActivity;)Lcom/alamchat/app/Store;

    move-result-object v5

    if-nez v5, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v1

    :cond_1
    invoke-virtual {v5}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "messages"

    const/16 v6, 0x12c

    invoke-virtual {v3, v4, v5, v0, v6}, Lcom/alamchat/app/Fs;->listObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 945
    sget-object v3, Lcom/alamchat/app/Cache;->INSTANCE:Lcom/alamchat/app/Cache;

    iget-object v4, p0, Lcom/alamchat/app/ChatActivity$loadAiHistory$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-virtual {v4}, Lcom/alamchat/app/ChatActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getApplicationContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, p0, Lcom/alamchat/app/ChatActivity$loadAiHistory$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v5}, Lcom/alamchat/app/ChatActivity;->access$getStore$p(Lcom/alamchat/app/ChatActivity;)Lcom/alamchat/app/Store;

    move-result-object v5

    if-nez v5, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v1, v5

    :goto_0
    invoke-virtual {v1}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v4, v1, v0}, Lcom/alamchat/app/Cache;->saveAi(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 946
    :cond_3
    iget-object v1, p0, Lcom/alamchat/app/ChatActivity$loadAiHistory$1;->this$0:Lcom/alamchat/app/ChatActivity;

    check-cast v1, Landroid/app/Activity;

    new-instance v2, Lcom/alamchat/app/ChatActivity$loadAiHistory$1$1;

    iget-object v3, p0, Lcom/alamchat/app/ChatActivity$loadAiHistory$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-direct {v2, v3, v0}, Lcom/alamchat/app/ChatActivity$loadAiHistory$1$1;-><init>(Lcom/alamchat/app/ChatActivity;Lorg/json/JSONObject;)V

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-static {v1, v2}, Lcom/alamchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method
