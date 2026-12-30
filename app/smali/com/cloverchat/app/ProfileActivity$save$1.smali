.class final Lcom/cloverchat/app/ProfileActivity$save$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ProfileActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfileActivity;->save()V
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
.field final synthetic $bio:Ljava/lang/String;

.field final synthetic $name:Ljava/lang/String;

.field final synthetic $newUser:Ljava/lang/String;

.field final synthetic $oldUser:Ljava/lang/String;

.field final synthetic this$0:Lcom/cloverchat/app/ProfileActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ProfileActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$name:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$bio:Ljava/lang/String;

    iput-object p4, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$newUser:Ljava/lang/String;

    iput-object p5, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$oldUser:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 286
    invoke-virtual {p0}, Lcom/cloverchat/app/ProfileActivity$save$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 9

    .line 287
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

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

    .line 288
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 289
    iget-object v4, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$name:Ljava/lang/String;

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-lez v4, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_2

    const-string v4, "name"

    iget-object v7, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$name:Ljava/lang/String;

    invoke-virtual {v3, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    const-string v4, "bio"

    .line 290
    iget-object v7, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$bio:Ljava/lang/String;

    invoke-virtual {v3, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 291
    iget-object v4, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v4}, Lcom/cloverchat/app/ProfileActivity;->access$getNewPhoto$p(Lcom/cloverchat/app/ProfileActivity;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3

    const-string v7, "photo"

    .line 292
    invoke-virtual {v3, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 293
    :cond_3
    iget-object v4, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$newUser:Ljava/lang/String;

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_4

    const/4 v4, 0x1

    goto :goto_1

    :cond_4
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_7

    iget-object v4, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$newUser:Ljava/lang/String;

    iget-object v7, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$oldUser:Ljava/lang/String;

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 294
    sget-object v4, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    iget-object v7, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$newUser:Ljava/lang/String;

    iget-object v8, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v8}, Lcom/cloverchat/app/ProfileActivity;->access$getStore$p(Lcom/cloverchat/app/ProfileActivity;)Lcom/cloverchat/app/Store;

    move-result-object v8

    if-nez v8, :cond_5

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v8, v2

    :cond_5
    invoke-virtual {v8}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v7, v8, v0}, Lcom/cloverchat/app/Fs;->claimUsername(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    const-string v4, "username"

    .line 296
    iget-object v7, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$newUser:Ljava/lang/String;

    invoke-virtual {v3, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 295
    :cond_6
    new-instance v0, Lcom/cloverchat/app/ApiError;

    const-string v1, "\u0627\u0633\u0645 \u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645 \u062f\u0647 \u0645\u062d\u062c\u0648\u0632\u060c \u062c\u0631\u0651\u0628 \u063a\u064a\u0631\u0647"

    const/4 v3, 0x2

    invoke-direct {v0, v1, v6, v3, v2}, Lcom/cloverchat/app/ApiError;-><init>(Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0

    .line 298
    :cond_7
    :goto_2
    sget-object v4, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    iget-object v7, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v7}, Lcom/cloverchat/app/ProfileActivity;->access$getStore$p(Lcom/cloverchat/app/ProfileActivity;)Lcom/cloverchat/app/Store;

    move-result-object v7

    if-nez v7, :cond_8

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v2

    :cond_8
    invoke-virtual {v7}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7, v0, v3}, Lcom/cloverchat/app/Fs;->updateProfile(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 299
    iget-object v3, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$newUser:Ljava/lang/String;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_9

    const/4 v3, 0x1

    goto :goto_3

    :cond_9
    const/4 v3, 0x0

    :goto_3
    if-eqz v3, :cond_b

    iget-object v3, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$newUser:Ljava/lang/String;

    iget-object v4, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$oldUser:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    iget-object v3, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$oldUser:Ljava/lang/String;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_a

    goto :goto_4

    :cond_a
    const/4 v5, 0x0

    :goto_4
    if-eqz v5, :cond_b

    .line 301
    :try_start_0
    sget-object v3, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    iget-object v4, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->$oldUser:Ljava/lang/String;

    invoke-virtual {v3, v4, v0}, Lcom/cloverchat/app/Fs;->releaseUsername(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    iget-object v0, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v0}, Lcom/cloverchat/app/SaveFail;->handle(Landroid/app/Activity;)V

    return-void

    .line 305
    :cond_b
    :goto_5
    sget-object v3, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    iget-object v4, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v4}, Lcom/cloverchat/app/ProfileActivity;->access$getStore$p(Lcom/cloverchat/app/ProfileActivity;)Lcom/cloverchat/app/Store;

    move-result-object v4

    if-nez v4, :cond_c

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v2

    :cond_c
    invoke-virtual {v4}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v0}, Lcom/cloverchat/app/Fs;->profile(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 307
    iget-object v3, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v3}, Lcom/cloverchat/app/ProfileActivity;->access$getStore$p(Lcom/cloverchat/app/ProfileActivity;)Lcom/cloverchat/app/Store;

    move-result-object v3

    if-nez v3, :cond_d

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    :cond_d
    invoke-virtual {v3, v0}, Lcom/cloverchat/app/Store;->saveProfile(Lorg/json/JSONObject;)V

    .line 308
    sget-object v3, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    iget-object v4, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {v4}, Lcom/cloverchat/app/ProfileActivity;->access$getStore$p(Lcom/cloverchat/app/ProfileActivity;)Lcom/cloverchat/app/Store;

    move-result-object v4

    if-nez v4, :cond_e

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_6

    :cond_e
    move-object v2, v4

    :goto_6
    invoke-virtual {v2}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1, v0}, Lcom/cloverchat/app/Users;->put(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 310
    :cond_f
    iget-object v1, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    check-cast v1, Landroid/app/Activity;

    new-instance v2, Lcom/cloverchat/app/ProfileActivity$save$1$1;

    iget-object v3, p0, Lcom/cloverchat/app/ProfileActivity$save$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-direct {v2, v3, v0}, Lcom/cloverchat/app/ProfileActivity$save$1$1;-><init>(Lcom/cloverchat/app/ProfileActivity;Lorg/json/JSONObject;)V

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-static {v1, v2}, Lcom/cloverchat/app/UiKt;->ui(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method
