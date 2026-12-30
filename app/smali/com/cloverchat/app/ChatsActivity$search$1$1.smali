.class final Lcom/cloverchat/app/ChatsActivity$search$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatsActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatsActivity$search$1;->invoke()V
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChatsActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChatsActivity.kt\ncom/cloverchat/app/ChatsActivity$search$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,737:1\n1#2:738\n*E\n"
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

.field final synthetic $uid:Ljava/lang/String;

.field final synthetic this$0:Lcom/cloverchat/app/ChatsActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatsActivity;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatsActivity$search$1$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ChatsActivity$search$1$1;->$uid:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/ChatsActivity$search$1$1;->$profile:Lorg/json/JSONObject;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 669
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatsActivity$search$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 6

    .line 670
    iget-object v0, p0, Lcom/cloverchat/app/ChatsActivity$search$1$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatsActivity;->access$getSearchInput$p(Lcom/cloverchat/app/ChatsActivity;)Landroid/widget/EditText;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "searchInput"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    const-string v2, ""

    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 671
    iget-object v0, p0, Lcom/cloverchat/app/ChatsActivity$search$1$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    iget-object v3, p0, Lcom/cloverchat/app/ChatsActivity$search$1$1;->$uid:Ljava/lang/String;

    const-string v4, "$uid"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/cloverchat/app/ChatsActivity$search$1$1;->$profile:Lorg/json/JSONObject;

    if-eqz v4, :cond_1

    sget-object v5, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    invoke-virtual {v5, v4}, Lcom/cloverchat/app/Users;->displayName(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2

    :cond_1
    const-string v4, "\u0645\u0633\u062a\u062e\u062f\u0645"

    :cond_2
    iget-object v5, p0, Lcom/cloverchat/app/ChatsActivity$search$1$1;->$profile:Lorg/json/JSONObject;

    if-eqz v5, :cond_3

    const-string v1, "photo"

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_3
    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    move-object v2, v1

    :goto_0
    const-string v1, "dm"

    invoke-static {v0, v3, v4, v2, v1}, Lcom/cloverchat/app/ChatsActivity;->access$openChat(Lcom/cloverchat/app/ChatsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
