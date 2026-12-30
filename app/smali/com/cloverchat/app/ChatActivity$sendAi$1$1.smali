.class final Lcom/cloverchat/app/ChatActivity$sendAi$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatActivity$sendAi$1;->invoke()V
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
.field final synthetic $quote:Lorg/json/JSONObject;

.field final synthetic $stored:Lorg/json/JSONObject;

.field final synthetic $text:Ljava/lang/String;

.field final synthetic $userKey:Ljava/lang/String;

.field final synthetic $userTurn:Lorg/json/JSONObject;

.field final synthetic this$0:Lcom/cloverchat/app/ChatActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatActivity;Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->$userTurn:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->$text:Ljava/lang/String;

    iput-object p4, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->$stored:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->$userKey:Ljava/lang/String;

    iput-object p6, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->$quote:Lorg/json/JSONObject;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 884
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 5

    .line 885
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getAiHistory$p(Lcom/cloverchat/app/ChatActivity;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->$userTurn:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 886
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 887
    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v1}, Lcom/cloverchat/app/ChatActivity;->access$getStore$p(Lcom/cloverchat/app/ChatActivity;)Lcom/cloverchat/app/Store;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const-string v1, "store"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v2

    :cond_0
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v1

    const-string v3, "uid"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 888
    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v1}, Lcom/cloverchat/app/ChatActivity;->access$getMeProfile$p(Lcom/cloverchat/app/ChatActivity;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "name"

    if-eqz v1, :cond_1

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "text"

    .line 889
    iget-object v2, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->$text:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 890
    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->$stored:Lorg/json/JSONObject;

    const-string v2, "time"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "_key"

    .line 891
    iget-object v2, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->$userKey:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 892
    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->$quote:Lorg/json/JSONObject;

    if-eqz v1, :cond_2

    const-string v2, "replyTo"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 893
    :cond_2
    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v1}, Lcom/cloverchat/app/ChatActivity;->access$getMessages$p(Lcom/cloverchat/app/ChatActivity;)Ljava/util/LinkedHashMap;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "local-user-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->$userKey:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 894
    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->$userKey:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v1, v2, v0, v3}, Lcom/cloverchat/app/ChatActivity;->access$addBubble(Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;Lorg/json/JSONObject;Z)V

    move-object v4, v0

    invoke-static {v1}, Lcom/cloverchat/app/ChatActivity;->access$getStore$p(Lcom/cloverchat/app/ChatActivity;)Lcom/cloverchat/app/Store;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v0

    const-string v2, "user"

    invoke-static {v1, v0, v2, v4}, Lcom/cloverchat/app/AiCache;->saveBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 895
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$clearReply(Lcom/cloverchat/app/ChatActivity;)V

    return-void
.end method
