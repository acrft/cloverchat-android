.class final Lcom/cloverchat/app/ProfileActivity$renderLinked$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ProfileActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfileActivity;->renderLinked()V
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
.field final synthetic $phone:Ljava/lang/String;

.field final synthetic this$0:Lcom/cloverchat/app/ProfileActivity;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/cloverchat/app/ProfileActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ProfileActivity$renderLinked$1;->$phone:Ljava/lang/String;

    iput-object p2, p0, Lcom/cloverchat/app/ProfileActivity$renderLinked$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 224
    invoke-virtual {p0}, Lcom/cloverchat/app/ProfileActivity$renderLinked$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 1

    .line 225
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$renderLinked$1;->$phone:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$renderLinked$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ProfileActivity;->access$linkPhone(Lcom/cloverchat/app/ProfileActivity;)V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$renderLinked$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ProfileActivity;->access$confirmUnlinkPhone(Lcom/cloverchat/app/ProfileActivity;)V

    :goto_1
    return-void
.end method
