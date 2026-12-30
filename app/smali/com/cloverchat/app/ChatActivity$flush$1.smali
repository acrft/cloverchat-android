.class final Lcom/cloverchat/app/ChatActivity$flush$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatActivity;->flush()V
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
.field final synthetic $app:Landroid/content/Context;

.field final synthetic $id:Ljava/lang/String;

.field final synthetic $sent:Lkotlin/jvm/internal/Ref$IntRef;

.field final synthetic $uid:Ljava/lang/String;

.field final synthetic this$0:Lcom/cloverchat/app/ChatActivity;


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$IntRef;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/cloverchat/app/ChatActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatActivity$flush$1;->$sent:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p2, p0, Lcom/cloverchat/app/ChatActivity$flush$1;->$app:Landroid/content/Context;

    iput-object p3, p0, Lcom/cloverchat/app/ChatActivity$flush$1;->$uid:Ljava/lang/String;

    iput-object p4, p0, Lcom/cloverchat/app/ChatActivity$flush$1;->$id:Ljava/lang/String;

    iput-object p5, p0, Lcom/cloverchat/app/ChatActivity$flush$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 783
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatActivity$flush$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 7

    .line 784
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$flush$1;->$sent:Lkotlin/jvm/internal/Ref$IntRef;

    sget-object v1, Lcom/cloverchat/app/Outbox;->INSTANCE:Lcom/cloverchat/app/Outbox;

    iget-object v2, p0, Lcom/cloverchat/app/ChatActivity$flush$1;->$app:Landroid/content/Context;

    const-string v3, "$app"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/cloverchat/app/ChatActivity$flush$1;->$uid:Ljava/lang/String;

    iget-object v4, p0, Lcom/cloverchat/app/ChatActivity$flush$1;->$id:Ljava/lang/String;

    new-instance v5, Lcom/cloverchat/app/ChatActivity$flush$1$1;

    iget-object v6, p0, Lcom/cloverchat/app/ChatActivity$flush$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-direct {v5, v6}, Lcom/cloverchat/app/ChatActivity$flush$1$1;-><init>(Lcom/cloverchat/app/ChatActivity;)V

    check-cast v5, Lkotlin/jvm/functions/Function1;

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/cloverchat/app/Outbox;->flush(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)I

    move-result v1

    iput v1, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 785
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$flush$1;->$sent:Lkotlin/jvm/internal/Ref$IntRef;

    iget v0, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-lez v0, :cond_0

    .line 786
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$flush$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$persistThread(Lcom/cloverchat/app/ChatActivity;)V

    .line 787
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$flush$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getStream$p(Lcom/cloverchat/app/ChatActivity;)Lcom/cloverchat/app/FsPoller;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/cloverchat/app/FsPoller;->refreshNow()V

    :cond_0
    return-void
.end method
