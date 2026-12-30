.class final Lcom/cloverchat/app/ChatsActivity$connect$2$2;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatsActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatsActivity$connect$2;->invoke()V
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
.field final synthetic $profile:Lorg/json/JSONObject;

.field final synthetic this$0:Lcom/cloverchat/app/ChatsActivity;


# direct methods
.method constructor <init>(Lorg/json/JSONObject;Lcom/cloverchat/app/ChatsActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatsActivity$connect$2$2;->$profile:Lorg/json/JSONObject;

    iput-object p2, p0, Lcom/cloverchat/app/ChatsActivity$connect$2$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 247
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatsActivity$connect$2$2;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 2

    .line 248
    iget-object v0, p0, Lcom/cloverchat/app/ChatsActivity$connect$2$2;->$profile:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    .line 249
    iget-object v1, p0, Lcom/cloverchat/app/ChatsActivity$connect$2$2;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v1, v0}, Lcom/cloverchat/app/ChatsActivity;->access$setMeProfile$p(Lcom/cloverchat/app/ChatsActivity;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method
