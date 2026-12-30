.class final Lcom/cloverchat/app/ProfileActivity$refreshPhone$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ProfileActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfileActivity;->refreshPhone()V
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
.field final synthetic this$0:Lcom/cloverchat/app/ProfileActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ProfileActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ProfileActivity$refreshPhone$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 187
    invoke-virtual {p0}, Lcom/cloverchat/app/ProfileActivity$refreshPhone$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 6

    .line 188
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$refreshPhone$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ProfileActivity;->access$getStore$p(Lcom/cloverchat/app/ProfileActivity;)Lcom/cloverchat/app/Store;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "store"

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v0

    .line 189
    sget-object v3, Lcom/cloverchat/app/Worker;->INSTANCE:Lcom/cloverchat/app/Worker;

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "idToken"

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "put(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "/phone/me"

    invoke-virtual {v3, v4, v0}, Lcom/cloverchat/app/Worker;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "phone"

    .line 190
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 191
    iget-object v3, p0, Lcom/cloverchat/app/ProfileActivity$refreshPhone$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v3}, Lcom/cloverchat/app/ProfileActivity;->access$getStore$p(Lcom/cloverchat/app/ProfileActivity;)Lcom/cloverchat/app/Store;

    move-result-object v3

    if-nez v3, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v1, v3

    :goto_0
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Lcom/cloverchat/app/Store;->savePhone(Ljava/lang/String;)V

    .line 192
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$refreshPhone$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/cloverchat/app/ProfileActivity$refreshPhone$1$1;

    iget-object v2, p0, Lcom/cloverchat/app/ProfileActivity$refreshPhone$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-direct {v1, v2}, Lcom/cloverchat/app/ProfileActivity$refreshPhone$1$1;-><init>(Lcom/cloverchat/app/ProfileActivity;)V

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method
