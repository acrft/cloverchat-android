.class final Lcom/cloverchat/app/ProfileActivity$linkPhone$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ProfileActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfileActivity$linkPhone$1;->invoke()V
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
.field final synthetic $link:Ljava/lang/String;

.field final synthetic this$0:Lcom/cloverchat/app/ProfileActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ProfileActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ProfileActivity$linkPhone$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ProfileActivity$linkPhone$1$1;->$link:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 327
    invoke-virtual {p0}, Lcom/cloverchat/app/ProfileActivity$linkPhone$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 3

    .line 328
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$linkPhone$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/ProfileActivity$linkPhone$1$1;->$link:Ljava/lang/String;

    const-string v2, "$link"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->openTelegram(Landroid/app/Activity;Ljava/lang/String;)V

    .line 329
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$linkPhone$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    check-cast v0, Landroid/app/Activity;

    const-string v1, "\u0627\u0641\u062a\u062d \u0627\u0644\u0628\u0648\u062a\u060c \u0627\u0636\u063a\u0637 Start\u060c \u0648\u0634\u0627\u0631\u0643 \u0631\u0642\u0645\u0643"

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
