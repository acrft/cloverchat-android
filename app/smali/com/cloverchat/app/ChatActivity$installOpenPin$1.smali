.class public final Lcom/cloverchat/app/ChatActivity$installOpenPin$1;
.super Ljava/lang/Object;
.source "ChatActivity.kt"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatActivity;->installOpenPin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/cloverchat/app/ChatActivity$installOpenPin$1",
        "Landroid/view/ViewTreeObserver$OnPreDrawListener;",
        "onPreDraw",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $reveal:Ljava/lang/Runnable;

.field final synthetic this$0:Lcom/cloverchat/app/ChatActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatActivity;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatActivity$installOpenPin$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ChatActivity$installOpenPin$1;->$reveal:Ljava/lang/Runnable;

    .line 1043
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 6

    .line 1045
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$installOpenPin$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getOpening$p(Lcom/cloverchat/app/ChatActivity;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "scroll"

    if-nez v0, :cond_1

    .line 1046
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$installOpenPin$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getScroll$p(Lcom/cloverchat/app/ChatActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    invoke-virtual {v2}, Landroid/widget/ScrollView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    move-object v2, p0

    check-cast v2, Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return v1

    .line 1049
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$installOpenPin$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getScroll$p(Lcom/cloverchat/app/ChatActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_2
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_3

    return v1

    .line 1050
    :cond_3
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    iget-object v5, p0, Lcom/cloverchat/app/ChatActivity$installOpenPin$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v5}, Lcom/cloverchat/app/ChatActivity;->access$getScroll$p(Lcom/cloverchat/app/ChatActivity;)Landroid/widget/ScrollView;

    move-result-object v5

    if-nez v5, :cond_4

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v2

    :cond_4
    invoke-virtual {v5}, Landroid/widget/ScrollView;->getHeight()I

    move-result v5

    sub-int/2addr v0, v5

    if-lez v0, :cond_c

    .line 1052
    iget-object v5, p0, Lcom/cloverchat/app/ChatActivity$installOpenPin$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v5}, Lcom/cloverchat/app/ChatActivity;->access$getScroll$p(Lcom/cloverchat/app/ChatActivity;)Landroid/widget/ScrollView;

    move-result-object v5

    if-nez v5, :cond_5

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v2

    :cond_5
    invoke-virtual {v5}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v5

    if-eq v5, v0, :cond_7

    iget-object v5, p0, Lcom/cloverchat/app/ChatActivity$installOpenPin$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v5}, Lcom/cloverchat/app/ChatActivity;->access$getScroll$p(Lcom/cloverchat/app/ChatActivity;)Landroid/widget/ScrollView;

    move-result-object v5

    if-nez v5, :cond_6

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v2

    :cond_6
    invoke-virtual {v5, v4, v0}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 1053
    :cond_7
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$installOpenPin$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getScroll$p(Lcom/cloverchat/app/ChatActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    if-nez v0, :cond_8

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_8
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getAlpha()F

    move-result v0

    const/4 v5, 0x0

    cmpg-float v0, v0, v5

    if-nez v0, :cond_9

    const/4 v4, 0x1

    :cond_9
    if-eqz v4, :cond_c

    .line 1054
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$installOpenPin$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getScroll$p(Lcom/cloverchat/app/ChatActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    if-nez v0, :cond_a

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_a
    iget-object v4, p0, Lcom/cloverchat/app/ChatActivity$installOpenPin$1;->$reveal:Ljava/lang/Runnable;

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1055
    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$installOpenPin$1;->this$0:Lcom/cloverchat/app/ChatActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ChatActivity;->access$getScroll$p(Lcom/cloverchat/app/ChatActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    if-nez v0, :cond_b

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_b
    move-object v2, v0

    :goto_1
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->setAlpha(F)V

    :cond_c
    return v1
.end method
