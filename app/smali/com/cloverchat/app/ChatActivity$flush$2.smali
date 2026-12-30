.class final Lcom/cloverchat/app/ChatActivity$flush$2;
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
.field final synthetic $sent:Lkotlin/jvm/internal/Ref$IntRef;

.field final synthetic this$0:Lcom/cloverchat/app/ChatActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatActivity;Lkotlin/jvm/internal/Ref$IntRef;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatActivity$flush$2;->this$0:Lcom/cloverchat/app/ChatActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ChatActivity$flush$2;->$sent:Lkotlin/jvm/internal/Ref$IntRef;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 783
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatActivity$flush$2;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 2

    .line 790
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$flush$2;->this$0:Lcom/cloverchat/app/ChatActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cloverchat/app/ChatActivity;->access$setFlushing$p(Lcom/cloverchat/app/ChatActivity;Z)V

    .line 791
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$flush$2;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getPending$p(Lcom/cloverchat/app/ChatActivity;)Ljava/util/HashSet;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 792
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$flush$2;->$sent:Lkotlin/jvm/internal/Ref$IntRef;

    iget v0, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$flush$2;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$flush(Lcom/cloverchat/app/ChatActivity;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$flush$2;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$scheduleRetry(Lcom/cloverchat/app/ChatActivity;)V

    :cond_1
    :goto_0
    return-void
.end method
