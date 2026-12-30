.class final Lcom/cloverchat/app/ProfileActivity$save$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ProfileActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfileActivity$save$1;->invoke()V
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
.field final synthetic $fresh:Lorg/json/JSONObject;

.field final synthetic this$0:Lcom/cloverchat/app/ProfileActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ProfileActivity;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ProfileActivity$save$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ProfileActivity$save$1$1;->$fresh:Lorg/json/JSONObject;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 310
    invoke-virtual {p0}, Lcom/cloverchat/app/ProfileActivity$save$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 2

    .line 311
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$save$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    iget-object v1, p0, Lcom/cloverchat/app/ProfileActivity$save$1$1;->$fresh:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lcom/cloverchat/app/ProfileActivity;->access$setProfile$p(Lcom/cloverchat/app/ProfileActivity;Lorg/json/JSONObject;)V

    .line 312
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$save$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cloverchat/app/ProfileActivity;->access$setNewPhoto$p(Lcom/cloverchat/app/ProfileActivity;Ljava/lang/String;)V

    .line 313
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$save$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    check-cast v0, Landroid/app/Activity;

    const-string v1, "\u062a\u0645 \u0627\u0644\u062d\u0641\u0638"

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 314
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$save$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-virtual {v0}, Lcom/cloverchat/app/ProfileActivity;->finish()V

    return-void
.end method
