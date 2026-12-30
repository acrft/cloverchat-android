.class final Lcom/cloverchat/app/ProfileActivity$linkPhone$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ProfileActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfileActivity;->linkPhone()V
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

    iput-object p1, p0, Lcom/cloverchat/app/ProfileActivity$linkPhone$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 321
    invoke-virtual {p0}, Lcom/cloverchat/app/ProfileActivity$linkPhone$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 15

    .line 322
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$linkPhone$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ProfileActivity;->access$getStore$p(Lcom/cloverchat/app/ProfileActivity;)Lcom/cloverchat/app/Store;

    move-result-object v0

    const-string v1, "store"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_0
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v0

    .line 323
    sget-object v3, Lcom/cloverchat/app/Worker;->INSTANCE:Lcom/cloverchat/app/Worker;

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "idToken"

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "put(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "/phone/link/start"

    invoke-virtual {v3, v6, v0}, Lcom/cloverchat/app/Worker;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "link"

    .line 324
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "requestId"

    .line 325
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 326
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v3

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-nez v7, :cond_1

    const/4 v7, 0x1

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    :goto_0
    const/4 v10, 0x2

    if-nez v7, :cond_7

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v0

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_2

    goto :goto_1

    :cond_2
    const/4 v8, 0x0

    :goto_1
    if-nez v8, :cond_7

    .line 327
    iget-object v7, p0, Lcom/cloverchat/app/ProfileActivity$linkPhone$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    check-cast v7, Landroid/app/Activity;

    new-instance v8, Lcom/cloverchat/app/ProfileActivity$linkPhone$1$1;

    iget-object v11, p0, Lcom/cloverchat/app/ProfileActivity$linkPhone$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-direct {v8, v11, v3}, Lcom/cloverchat/app/ProfileActivity$linkPhone$1$1;-><init>(Lcom/cloverchat/app/ProfileActivity;Ljava/lang/String;)V

    check-cast v8, Lkotlin/jvm/functions/Function0;

    invoke-static {v7, v8}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    .line 331
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 332
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sub-long/2addr v11, v7

    const-wide/32 v13, 0x1d4c0

    cmp-long v3, v11, v13

    if-gez v3, :cond_6

    const-wide/16 v11, 0x9c4

    .line 333
    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V

    .line 334
    iget-object v3, p0, Lcom/cloverchat/app/ProfileActivity$linkPhone$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v3}, Lcom/cloverchat/app/ProfileActivity;->access$getStore$p(Lcom/cloverchat/app/ProfileActivity;)Lcom/cloverchat/app/Store;

    move-result-object v3

    if-nez v3, :cond_4

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    :cond_4
    invoke-virtual {v3}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v3

    .line 335
    sget-object v11, Lcom/cloverchat/app/Worker;->INSTANCE:Lcom/cloverchat/app/Worker;

    .line 337
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v12, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v12, "/phone/link/status"

    .line 335
    invoke-virtual {v11, v12, v3}, Lcom/cloverchat/app/Worker;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v11, "status"

    .line 339
    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "linked"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 340
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$linkPhone$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ProfileActivity;->access$getStore$p(Lcom/cloverchat/app/ProfileActivity;)Lcom/cloverchat/app/Store;

    move-result-object v0

    if-nez v0, :cond_5

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    move-object v2, v0

    :goto_2
    const-string v0, "phone"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "optString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Lcom/cloverchat/app/Store;->savePhone(Ljava/lang/String;)V

    .line 341
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$linkPhone$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/cloverchat/app/ProfileActivity$linkPhone$1$2;

    iget-object v2, p0, Lcom/cloverchat/app/ProfileActivity$linkPhone$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-direct {v1, v2}, Lcom/cloverchat/app/ProfileActivity$linkPhone$1$2;-><init>(Lcom/cloverchat/app/ProfileActivity;)V

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    return-void

    .line 348
    :cond_6
    new-instance v0, Lcom/cloverchat/app/ApiError;

    const-string v1, "\u0627\u0646\u062a\u0647\u062a \u0645\u062f\u0629 \u0627\u0644\u0627\u0646\u062a\u0638\u0627\u0631\u060c \u0627\u0628\u062f\u0623 \u0645\u0646 \u062c\u062f\u064a\u062f"

    invoke-direct {v0, v1, v9, v10, v2}, Lcom/cloverchat/app/ApiError;-><init>(Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0

    .line 326
    :cond_7
    new-instance v0, Lcom/cloverchat/app/ApiError;

    const-string v1, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0637\u0644\u0628 \u0631\u0628\u0637 \u062a\u0644\u062c\u0631\u0627\u0645"

    invoke-direct {v0, v1, v9, v10, v2}, Lcom/cloverchat/app/ApiError;-><init>(Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0
.end method
