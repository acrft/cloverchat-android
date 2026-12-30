.class final Lcom/cloverchat/app/ChatsActivity$loadProfile$2;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatsActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatsActivity;->loadProfile(Ljava/lang/String;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/ImageView;)V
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
.field final synthetic $av:Landroid/widget/ImageView;

.field final synthetic $nameView:Landroid/widget/TextView;

.field final synthetic $peerUid:Ljava/lang/String;

.field final synthetic $row:Landroid/view/View;

.field final synthetic this$0:Lcom/cloverchat/app/ChatsActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatsActivity;Ljava/lang/String;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/ImageView;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->$peerUid:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->$row:Landroid/view/View;

    iput-object p4, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->$nameView:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->$av:Landroid/widget/ImageView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 635
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 10

    .line 636
    iget-object v0, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatsActivity;->access$getStore$p(Lcom/cloverchat/app/ChatsActivity;)Lcom/cloverchat/app/Store;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "store"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v0

    .line 638
    sget-object v1, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    iget-object v2, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->$peerUid:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/cloverchat/app/Users;->fetch(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 639
    iget-object v0, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;

    iget-object v4, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    iget-object v6, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->$row:Landroid/view/View;

    iget-object v7, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->$nameView:Landroid/widget/TextView;

    iget-object v8, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->$av:Landroid/widget/ImageView;

    iget-object v9, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->$peerUid:Ljava/lang/String;

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;-><init>(Lcom/cloverchat/app/ChatsActivity;Lorg/json/JSONObject;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/ImageView;Ljava/lang/String;)V

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method
