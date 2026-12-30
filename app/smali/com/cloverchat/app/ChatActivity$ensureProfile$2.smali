.class final Lcom/cloverchat/app/ChatActivity$ensureProfile$2;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatActivity;->ensureProfile(Ljava/lang/String;)V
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
.field final synthetic $uid:Ljava/lang/String;

.field final synthetic this$0:Lcom/cloverchat/app/ChatActivity;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/cloverchat/app/ChatActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2;->$uid:Ljava/lang/String;

    iput-object p2, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2;->this$0:Lcom/cloverchat/app/ChatActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 488
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatActivity$ensureProfile$2;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 5

    .line 490
    sget-object v0, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2;->$uid:Ljava/lang/String;

    iget-object v2, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v2}, Lcom/cloverchat/app/ChatActivity;->access$getStore$p(Lcom/cloverchat/app/ChatActivity;)Lcom/cloverchat/app/Store;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v2, "store"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_0
    invoke-virtual {v2}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/cloverchat/app/Users;->fetch(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 491
    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2;->this$0:Lcom/cloverchat/app/ChatActivity;

    check-cast v1, Landroid/app/Activity;

    new-instance v2, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;

    iget-object v3, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2;->this$0:Lcom/cloverchat/app/ChatActivity;

    iget-object v4, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2;->$uid:Ljava/lang/String;

    invoke-direct {v2, v3, v0, v4}, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;-><init>(Lcom/cloverchat/app/ChatActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-static {v1, v2}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method
