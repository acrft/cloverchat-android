.class Lcom/cloverchat/app/Skeleton$1;
.super Ljava/lang/Object;
.source "Skeleton.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Skeleton;->showFirstPage(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field ticks:I

.field private final synthetic val$h:Landroid/os/Handler;

.field private final synthetic val$msgs:Landroid/view/ViewGroup;

.field private final synthetic val$rows:Ljava/util/List;


# direct methods
.method constructor <init>(Landroid/view/ViewGroup;Ljava/util/List;Landroid/os/Handler;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/cloverchat/app/Skeleton$1;->val$msgs:Landroid/view/ViewGroup;

    iput-object p2, p0, Lcom/cloverchat/app/Skeleton$1;->val$rows:Ljava/util/List;

    iput-object p3, p0, Lcom/cloverchat/app/Skeleton$1;->val$h:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 42
    iput p1, p0, Lcom/cloverchat/app/Skeleton$1;->ticks:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 44
    iget v0, p0, Lcom/cloverchat/app/Skeleton$1;->ticks:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cloverchat/app/Skeleton$1;->ticks:I

    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 46
    :goto_0
    iget-object v3, p0, Lcom/cloverchat/app/Skeleton$1;->val$msgs:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-lt v2, v3, :cond_0

    const/4 v3, 0x0

    goto :goto_1

    .line 47
    :cond_0
    iget-object v3, p0, Lcom/cloverchat/app/Skeleton$1;->val$msgs:Landroid/view/ViewGroup;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const v4, 0x7f0f0001

    .line 48
    invoke-virtual {v3, v4}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_4

    const/4 v3, 0x1

    :goto_1
    if-nez v3, :cond_2

    .line 50
    iget v0, p0, Lcom/cloverchat/app/Skeleton$1;->ticks:I

    const/16 v1, 0x32

    if-le v0, v1, :cond_1

    goto :goto_2

    .line 55
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/Skeleton$1;->val$h:Landroid/os/Handler;

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 51
    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/cloverchat/app/Skeleton$1;->val$rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "skeleton: removed (real="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloverChat"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 51
    :cond_3
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lcom/cloverchat/app/Skeleton$1;->val$msgs:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_3

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method
