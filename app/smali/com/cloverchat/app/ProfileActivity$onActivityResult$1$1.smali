.class final Lcom/cloverchat/app/ProfileActivity$onActivityResult$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ProfileActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfileActivity$onActivityResult$1;->invoke()V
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
.field final synthetic $dataUrl:Ljava/lang/String;

.field final synthetic this$0:Lcom/cloverchat/app/ProfileActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ProfileActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1$1;->$dataUrl:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 268
    invoke-virtual {p0}, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 4

    .line 269
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    iget-object v1, p0, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1$1;->$dataUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/ProfileActivity;->access$setNewPhoto$p(Lcom/cloverchat/app/ProfileActivity;Ljava/lang/String;)V

    .line 270
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ProfileActivity;->access$getAvatar$p(Lcom/cloverchat/app/ProfileActivity;)Landroid/widget/ImageView;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "avatar"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    sget-object v1, Lcom/cloverchat/app/Avatars;->INSTANCE:Lcom/cloverchat/app/Avatars;

    iget-object v2, p0, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1$1;->$dataUrl:Ljava/lang/String;

    const-string v3, "you"

    invoke-virtual {v1, v2, v3}, Lcom/cloverchat/app/Avatars;->build(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$onActivityResult$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ProfileActivity;->savePickedPhoto(Lcom/cloverchat/app/ProfileActivity;)V

    return-void
.end method
