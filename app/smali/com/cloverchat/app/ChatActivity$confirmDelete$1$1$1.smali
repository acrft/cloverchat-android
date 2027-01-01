.class final Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1;->invoke()V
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
    value = "SMAP\nChatActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChatActivity.kt\ncom/cloverchat/app/ChatActivity$confirmDelete$1$1$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1132:1\n1045#2:1133\n*S KotlinDebug\n*F\n+ 1 ChatActivity.kt\ncom/cloverchat/app/ChatActivity$confirmDelete$1$1$1\n*L\n694#1:1133\n*E\n"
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
.field final synthetic $key:Ljava/lang/String;

.field final synthetic this$0:Lcom/cloverchat/app/ChatActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->$key:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 688
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 7

    .line 689
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getMessages$p(Lcom/cloverchat/app/ChatActivity;)Ljava/util/LinkedHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->$key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 690
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getMsgs$p(Lcom/cloverchat/app/ChatActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "msgs"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_0
    iget-object v3, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->$key:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 691
    iget-object v3, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v3}, Lcom/cloverchat/app/ChatActivity;->access$getMsgs$p(Lcom/cloverchat/app/ChatActivity;)Landroid/widget/LinearLayout;

    move-result-object v3

    if-nez v3, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    :cond_1
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 692
    :cond_2
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getMode$p(Lcom/cloverchat/app/ChatActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ai"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 694
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getMessages$p(Lcom/cloverchat/app/ChatActivity;)Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    const-string v1, "<get-entries>(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 1133
    new-instance v1, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1$invoke$$inlined$sortedBy$1;

    invoke-direct {v1}, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1$invoke$$inlined$sortedBy$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 695
    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v1}, Lcom/cloverchat/app/ChatActivity;->access$getAiHistory$p(Lcom/cloverchat/app/ChatActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 696
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 697
    iget-object v3, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v3}, Lcom/cloverchat/app/ChatActivity;->access$getAiHistory$p(Lcom/cloverchat/app/ChatActivity;)Ljava/util/ArrayList;

    move-result-object v3

    .line 698
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "uid"

    .line 699
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v6}, Lcom/cloverchat/app/ChatActivity;->access$getStore$p(Lcom/cloverchat/app/ChatActivity;)Lcom/cloverchat/app/Store;

    move-result-object v6

    if-nez v6, :cond_3

    const-string v6, "store"

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v2

    :cond_3
    invoke-virtual {v6}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const-string v5, "user"

    goto :goto_1

    :cond_4
    const-string v5, "assistant"

    :goto_1
    const-string v6, "role"

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "text"

    .line 700
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "content"

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 697
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 704
    :cond_5
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    check-cast v0, Landroid/app/Activity;

    const-string v1, "\u062a\u0645 \u062d\u0630\u0641 \u0627\u0644\u0631\u0633\u0627\u0644\u0629"

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$confirmDelete$1$1$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$persistThread(Lcom/cloverchat/app/ChatActivity;)V

    return-void
.end method
