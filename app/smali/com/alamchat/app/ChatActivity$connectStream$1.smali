.class final Lcom/alamchat/app/ChatActivity$connectStream$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alamchat/app/ChatActivity;->connectStream()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "why",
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

    iput-object p1, p0, Lcom/alamchat/app/ChatActivity$connectStream$1;->this$0:Lcom/alamchat/app/ChatActivity;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 229
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/alamchat/app/ChatActivity$connectStream$1;->invoke(Ljava/lang/String;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 3

    const-string v0, "why"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 231
    sget-object v0, Lcom/alamchat/app/Outbox;->INSTANCE:Lcom/alamchat/app/Outbox;

    iget-object v1, p0, Lcom/alamchat/app/ChatActivity$connectStream$1;->this$0:Lcom/alamchat/app/ChatActivity;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/alamchat/app/Outbox;->online(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    # الرسايل وصلت خلاص؟ يبقى فشل قراءة تانية (poll) مالوش لازمة يطلع رسالة تكذّب الشاشة
    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$connectStream$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-static {v0}, Lcom/alamchat/app/ChatActivity;->access$getMessages$p(Lcom/alamchat/app/ChatActivity;)Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    # ولا وهي مش قدامه: شات اتقفل والـpoll بتاعه لسه بيرجع غلط مايطلعش رسالة على القايمة
    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$connectStream$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/alamchat/app/ChatActivity$connectStream$1;->this$0:Lcom/alamchat/app/ChatActivity;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/alamchat/app/ChatActivity$connectStream$1$1;

    iget-object v2, p0, Lcom/alamchat/app/ChatActivity$connectStream$1;->this$0:Lcom/alamchat/app/ChatActivity;

    invoke-direct {v1, v2, p1}, Lcom/alamchat/app/ChatActivity$connectStream$1$1;-><init>(Lcom/alamchat/app/ChatActivity;Ljava/lang/String;)V

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {v0, v1}, Lcom/alamchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    :cond_0
    return-void
.end method
