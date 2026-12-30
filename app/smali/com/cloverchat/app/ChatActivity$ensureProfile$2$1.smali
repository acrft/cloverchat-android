.class final Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatActivity$ensureProfile$2;->invoke()V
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
    value = "SMAP\nChatActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChatActivity.kt\ncom/cloverchat/app/ChatActivity$ensureProfile$2$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1132:1\n1#2:1133\n1855#3,2:1134\n*S KotlinDebug\n*F\n+ 1 ChatActivity.kt\ncom/cloverchat/app/ChatActivity$ensureProfile$2$1\n*L\n498#1:1134,2\n*E\n"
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

.field final synthetic this$0:Lcom/cloverchat/app/ChatActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatActivity;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->$profile:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->$uid:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 491
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 5

    .line 492
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getProfilePending$p(Lcom/cloverchat/app/ChatActivity;)Ljava/util/HashSet;

    move-result-object v0

    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    iget-object v2, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->$uid:Ljava/lang/String;

    monitor-enter v0

    :try_start_0
    invoke-static {v1}, Lcom/cloverchat/app/ChatActivity;->access$getProfilePending$p(Lcom/cloverchat/app/ChatActivity;)Ljava/util/HashSet;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v0

    .line 493
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->$profile:Lorg/json/JSONObject;

    if-eqz v0, :cond_4

    const-string v1, "name"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "optString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_4

    .line 494
    :try_start_1
    sget-object v0, Lcom/cloverchat/app/Cache;->INSTANCE:Lcom/cloverchat/app/Cache;

    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    move-object v2, v1

    check-cast v2, Landroid/content/Context;

    invoke-static {v1}, Lcom/cloverchat/app/ChatActivity;->access$getStore$p(Lcom/cloverchat/app/ChatActivity;)Lcom/cloverchat/app/Store;

    move-result-object v1

    if-nez v1, :cond_1

    const-string v1, "store"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_1
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->$uid:Ljava/lang/String;

    iget-object v4, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->$profile:Lorg/json/JSONObject;

    invoke-virtual {v0, v2, v1, v3, v4}, Lcom/cloverchat/app/Cache;->saveProfile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 495
    :catch_0
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->$profile:Lorg/json/JSONObject;

    const-string v1, "photo"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 496
    sget-object v1, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    iget-object v2, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->$profile:Lorg/json/JSONObject;

    invoke-virtual {v1, v2}, Lcom/cloverchat/app/Users;->displayName(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    .line 497
    iget-object v2, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v2}, Lcom/cloverchat/app/ChatActivity;->access$getAvatarViews$p(Lcom/cloverchat/app/ChatActivity;)Ljava/util/HashMap;

    move-result-object v2

    iget-object v3, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    iget-object v4, p0, Lcom/cloverchat/app/ChatActivity$ensureProfile$2$1;->$uid:Ljava/lang/String;

    monitor-enter v2

    :try_start_2
    invoke-static {v3}, Lcom/cloverchat/app/ChatActivity;->access$getAvatarViews$p(Lcom/cloverchat/app/ChatActivity;)Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_2

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    if-nez v3, :cond_3

    :cond_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_3
    monitor-exit v2

    .line 498
    check-cast v3, Ljava/lang/Iterable;

    .line 1134
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 498
    sget-object v4, Lcom/cloverchat/app/Avatars;->INSTANCE:Lcom/cloverchat/app/Avatars;

    invoke-virtual {v4, v3, v0, v1}, Lcom/cloverchat/app/Avatars;->load(Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 497
    monitor-exit v2

    throw v0

    :cond_4
    return-void

    :catchall_1
    move-exception v1

    .line 492
    monitor-exit v0

    throw v1
.end method
