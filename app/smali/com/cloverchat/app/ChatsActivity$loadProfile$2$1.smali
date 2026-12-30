.class final Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatsActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatsActivity$loadProfile$2;->invoke()V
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
    value = "SMAP\nChatsActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChatsActivity.kt\ncom/cloverchat/app/ChatsActivity$loadProfile$2$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,737:1\n1#2:738\n*E\n"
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
.field final synthetic $av:Landroid/widget/ImageView;

.field final synthetic $nameView:Landroid/widget/TextView;

.field final synthetic $peerUid:Ljava/lang/String;

.field final synthetic $profile:Lorg/json/JSONObject;

.field final synthetic $row:Landroid/view/View;

.field final synthetic this$0:Lcom/cloverchat/app/ChatsActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatsActivity;Lorg/json/JSONObject;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->$profile:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->$row:Landroid/view/View;

    iput-object p4, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->$nameView:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->$av:Landroid/widget/ImageView;

    iput-object p6, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->$peerUid:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 639
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 9

    .line 640
    iget-object v0, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatsActivity;->access$getPendingProfiles$p(Lcom/cloverchat/app/ChatsActivity;)Ljava/util/HashSet;

    move-result-object v0

    iget-object v1, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    iget-object v2, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->$peerUid:Ljava/lang/String;

    monitor-enter v0

    :try_start_0
    invoke-static {v1}, Lcom/cloverchat/app/ChatsActivity;->access$getPendingProfiles$p(Lcom/cloverchat/app/ChatsActivity;)Ljava/util/HashSet;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    .line 641
    iget-object v8, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->$profile:Lorg/json/JSONObject;

    if-eqz v8, :cond_0

    iget-object v3, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    iget-object v4, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->$row:Landroid/view/View;

    iget-object v5, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->$nameView:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->$av:Landroid/widget/ImageView;

    iget-object v7, p0, Lcom/cloverchat/app/ChatsActivity$loadProfile$2$1;->$peerUid:Ljava/lang/String;

    invoke-static/range {v3 .. v8}, Lcom/cloverchat/app/ChatsActivity;->access$bindRow(Lcom/cloverchat/app/ChatsActivity;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/ImageView;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void

    :catchall_0
    move-exception v1

    .line 640
    monitor-exit v0

    throw v1
.end method
