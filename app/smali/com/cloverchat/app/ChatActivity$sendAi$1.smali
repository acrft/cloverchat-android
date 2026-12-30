.class final Lcom/cloverchat/app/ChatActivity$sendAi$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatActivity;->sendAi(Ljava/lang/String;)V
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

.field final synthetic $text:Ljava/lang/String;

.field final synthetic this$0:Lcom/cloverchat/app/ChatActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->$text:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->$quote:Lorg/json/JSONObject;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 873
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatActivity$sendAi$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 16

    move-object/from16 v0, p0

    .line 874
    iget-object v1, v0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v1}, Lcom/cloverchat/app/ChatActivity;->access$getStore$p(Lcom/cloverchat/app/ChatActivity;)Lcom/cloverchat/app/Store;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v1, "store"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_0
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v1

    .line 875
    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, v0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v4}, Lcom/cloverchat/app/ChatActivity;->access$getAiHistory$p(Lcom/cloverchat/app/ChatActivity;)Ljava/util/ArrayList;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 876
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "role"

    const-string v6, "user"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    iget-object v7, v0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->$text:Ljava/lang/String;

    const-string v8, "content"

    invoke-virtual {v4, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v11

    .line 877
    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 878
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 879
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    .line 880
    iget-object v6, v0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->$text:Ljava/lang/String;

    invoke-virtual {v4, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    .line 881
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-string v15, "time"

    invoke-virtual {v4, v15, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v13

    .line 882
    iget-object v4, v0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->$quote:Lorg/json/JSONObject;

    if-eqz v4, :cond_1

    const-string v6, "replyTo"

    invoke-virtual {v13, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 883
    :cond_1
    iget-object v4, v0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v4, v1, v13}, Lcom/cloverchat/app/ChatActivity;->access$aiWrite(Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v14

    .line 884
    iget-object v4, v0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    check-cast v4, Landroid/app/Activity;

    new-instance v6, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;

    iget-object v10, v0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    iget-object v12, v0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->$text:Ljava/lang/String;

    iget-object v7, v0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->$quote:Lorg/json/JSONObject;

    move-object v9, v6

    move-object v2, v15

    move-object v15, v7

    invoke-direct/range {v9 .. v15}, Lcom/cloverchat/app/ChatActivity$sendAi$1$1;-><init>(Lcom/cloverchat/app/ChatActivity;Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    check-cast v6, Lkotlin/jvm/functions/Function0;

    invoke-static {v4, v6}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    .line 897
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 898
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/16 v7, 0x12

    if-le v6, v7, :cond_2

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    sub-int/2addr v6, v7

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-virtual {v3, v6, v7}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v3

    goto :goto_0

    :cond_2
    check-cast v3, Ljava/util/List;

    :goto_0
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 899
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    .line 901
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 902
    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v5, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    .line 903
    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    .line 900
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    .line 906
    :cond_3
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "idToken"

    invoke-virtual {v3, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v6, "messages"

    invoke-virtual {v3, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 907
    sget-object v4, Lcom/cloverchat/app/Worker;->INSTANCE:Lcom/cloverchat/app/Worker;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v6, "/ai/chat"

    invoke-virtual {v4, v6, v3}, Lcom/cloverchat/app/Worker;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "reply"

    .line 908
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 909
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const/4 v6, 0x0

    if-nez v4, :cond_4

    const/4 v4, 0x1

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    :goto_2
    if-nez v4, :cond_5

    .line 910
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "assistant"

    .line 911
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    .line 912
    invoke-virtual {v4, v8, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    .line 913
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v2

    .line 914
    iget-object v4, v0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v4, v1, v2}, Lcom/cloverchat/app/ChatActivity;->access$aiWrite(Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    .line 915
    iget-object v4, v0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    check-cast v4, Landroid/app/Activity;

    new-instance v5, Lcom/cloverchat/app/ChatActivity$sendAi$1$2;

    iget-object v6, v0, Lcom/cloverchat/app/ChatActivity$sendAi$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-direct {v5, v6, v3, v2, v1}, Lcom/cloverchat/app/ChatActivity$sendAi$1$2;-><init>(Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    invoke-static {v4, v5}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    return-void

    .line 909
    :cond_5
    new-instance v1, Lcom/cloverchat/app/ApiError;

    const-string v2, "Clover AI \u0645\u0631\u062f\u0634\u060c \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-direct {v1, v2, v6, v3, v4}, Lcom/cloverchat/app/ApiError;-><init>(Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v1
.end method
