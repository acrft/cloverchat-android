.class final Lcom/cloverchat/app/ChatActivity$onMessageEvent$3;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatActivity;->onMessageEvent(Ljava/lang/String;Ljava/lang/String;)V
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

.field final synthetic $message:Lorg/json/JSONObject;

.field final synthetic this$0:Lcom/cloverchat/app/ChatActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatActivity$onMessageEvent$3;->this$0:Lcom/cloverchat/app/ChatActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ChatActivity$onMessageEvent$3;->$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/ChatActivity$onMessageEvent$3;->$message:Lorg/json/JSONObject;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 306
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatActivity$onMessageEvent$3;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 4

    .line 308
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$onMessageEvent$3;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getMsgs$p(Lcom/cloverchat/app/ChatActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "msgs"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$onMessageEvent$3;->$key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 309
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$onMessageEvent$3;->this$0:Lcom/cloverchat/app/ChatActivity;

    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$onMessageEvent$3;->$key:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/ChatActivity;->access$markSent(Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;)V

    goto :goto_0

    .line 311
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$onMessageEvent$3;->this$0:Lcom/cloverchat/app/ChatActivity;

    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$onMessageEvent$3;->$key:Ljava/lang/String;

    iget-object v2, p0, Lcom/cloverchat/app/ChatActivity$onMessageEvent$3;->$message:Lorg/json/JSONObject;

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/cloverchat/app/ChatActivity;->access$addBubble(Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;Lorg/json/JSONObject;Z)V

    :goto_0
    return-void
.end method
