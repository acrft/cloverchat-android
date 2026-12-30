.class Lcom/cloverchat/app/LinkedRows$9;
.super Ljava/lang/Object;
.source "LinkedRows.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LinkedRows;->decorate(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$row:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 943
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$9;->val$row:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 945
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$9;->val$row:Landroid/view/View;

    check-cast v0, Landroid/widget/TextView;

    .line 946
    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 947
    invoke-static {v0}, Lcom/cloverchat/app/LinkedRows;->decorate(Landroid/view/View;)V

    goto :goto_0

    .line 949
    :cond_0
    invoke-static {v0}, Lcom/cloverchat/app/LinkedRows;->access$27(Landroid/widget/TextView;)V

    :goto_0
    return-void
.end method
