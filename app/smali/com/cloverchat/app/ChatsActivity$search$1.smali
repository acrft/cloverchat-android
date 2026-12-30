.class final Lcom/cloverchat/app/ChatsActivity$search$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatsActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatsActivity;->search()V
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
.field final synthetic $digits:Ljava/lang/String;

.field final synthetic this$0:Lcom/cloverchat/app/ChatsActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatsActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatsActivity$search$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ChatsActivity$search$1;->$digits:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 661
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatsActivity$search$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 7

    .line 662
    iget-object v0, p0, Lcom/cloverchat/app/ChatsActivity$search$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatsActivity;->access$getStore$p(Lcom/cloverchat/app/ChatsActivity;)Lcom/cloverchat/app/Store;

    move-result-object v0

    const-string v1, "store"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_0
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v0

    .line 663
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "idToken"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "phone"

    iget-object v5, p0, Lcom/cloverchat/app/ChatsActivity$search$1;->$digits:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 664
    sget-object v4, Lcom/cloverchat/app/Worker;->INSTANCE:Lcom/cloverchat/app/Worker;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v5, "/phone/find"

    invoke-virtual {v4, v5, v3}, Lcom/cloverchat/app/Worker;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "uid"

    .line 665
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 666
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    const/4 v6, 0x2

    if-nez v4, :cond_4

    .line 667
    iget-object v4, p0, Lcom/cloverchat/app/ChatsActivity$search$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v4}, Lcom/cloverchat/app/ChatsActivity;->access$getStore$p(Lcom/cloverchat/app/ChatsActivity;)Lcom/cloverchat/app/Store;

    move-result-object v4

    if-nez v4, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v2

    :cond_2
    invoke-virtual {v4}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 668
    sget-object v1, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    invoke-virtual {v1, v3, v0}, Lcom/cloverchat/app/Users;->fetch(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 669
    iget-object v1, p0, Lcom/cloverchat/app/ChatsActivity$search$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    check-cast v1, Landroid/app/Activity;

    new-instance v2, Lcom/cloverchat/app/ChatsActivity$search$1$1;

    iget-object v4, p0, Lcom/cloverchat/app/ChatsActivity$search$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-direct {v2, v4, v3, v0}, Lcom/cloverchat/app/ChatsActivity$search$1$1;-><init>(Lcom/cloverchat/app/ChatsActivity;Ljava/lang/String;Lorg/json/JSONObject;)V

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-static {v1, v2}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    return-void

    .line 667
    :cond_3
    new-instance v0, Lcom/cloverchat/app/ApiError;

    const-string v1, "\u062f\u0647 \u062d\u0633\u0627\u0628\u0643"

    invoke-direct {v0, v1, v5, v6, v2}, Lcom/cloverchat/app/ApiError;-><init>(Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0

    .line 666
    :cond_4
    new-instance v0, Lcom/cloverchat/app/ApiError;

    const-string v1, "\u0645\u0641\u064a\u0634 \u0645\u0633\u062a\u062e\u062f\u0645 \u0628\u0627\u0644\u0631\u0642\u0645 \u062f\u0647"

    invoke-direct {v0, v1, v5, v6, v2}, Lcom/cloverchat/app/ApiError;-><init>(Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0
.end method
