.class final Lcom/cloverchat/app/ProfileActivity$onActivityResult$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ProfileActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfileActivity;->onActivityResult(IILandroid/content/Intent;)V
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
.field final synthetic $uri:Landroid/net/Uri;

.field final synthetic this$0:Lcom/cloverchat/app/ProfileActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ProfileActivity;Landroid/net/Uri;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1;->$uri:Landroid/net/Uri;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 265
    invoke-virtual {p0}, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 5

    .line 266
    sget-object v0, Lcom/cloverchat/app/Images;->INSTANCE:Lcom/cloverchat/app/Images;

    iget-object v1, p0, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    check-cast v1, Landroid/content/Context;

    iget-object v2, p0, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1;->$uri:Landroid/net/Uri;

    const/16 v3, 0xc0

    const/16 v4, 0x50

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cloverchat/app/Images;->toDataUrl(Landroid/content/Context;Landroid/net/Uri;II)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 268
    iget-object v1, p0, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    check-cast v1, Landroid/app/Activity;

    new-instance v2, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1$1;

    iget-object v3, p0, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-direct {v2, v3, v0}, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1$1;-><init>(Lcom/cloverchat/app/ProfileActivity;Ljava/lang/String;)V

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-static {v1, v2}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    return-void

    .line 267
    :cond_0
    new-instance v0, Lcom/cloverchat/app/ApiError;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const-string v3, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u0642\u0631\u0623 \u0627\u0644\u0635\u0648\u0631\u0629 \u062f\u064a"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/cloverchat/app/ApiError;-><init>(Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0
.end method
