.class final Lcom/cloverchat/app/ProfileActivity$loadProviders$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ProfileActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfileActivity;->loadProviders()V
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

    iput-object p1, p0, Lcom/cloverchat/app/ProfileActivity$loadProviders$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 197
    invoke-virtual {p0}, Lcom/cloverchat/app/ProfileActivity$loadProviders$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 4

    .line 199
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Fb;->INSTANCE:Lcom/cloverchat/app/Fb;

    iget-object v1, p0, Lcom/cloverchat/app/ProfileActivity$loadProviders$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v1}, Lcom/cloverchat/app/ProfileActivity;->access$getStore$p(Lcom/cloverchat/app/ProfileActivity;)Lcom/cloverchat/app/Store;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v1, "store"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_0
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cloverchat/app/Fb;->providers(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 201
    :catch_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 203
    :goto_0
    iget-object v1, p0, Lcom/cloverchat/app/ProfileActivity$loadProviders$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    check-cast v1, Landroid/app/Activity;

    new-instance v2, Lcom/cloverchat/app/ProfileActivity$loadProviders$1$1;

    iget-object v3, p0, Lcom/cloverchat/app/ProfileActivity$loadProviders$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-direct {v2, v3, v0}, Lcom/cloverchat/app/ProfileActivity$loadProviders$1$1;-><init>(Lcom/cloverchat/app/ProfileActivity;Ljava/util/List;)V

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-static {v1, v2}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method
