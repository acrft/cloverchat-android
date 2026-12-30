.class Lcom/cloverchat/app/UpdateRow$7;
.super Ljava/lang/Object;
.source "UpdateRow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/UpdateRow;->start(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$btn:Landroid/widget/TextView;

.field private final synthetic val$installed:I

.field private final synthetic val$last:Landroid/widget/TextView;

.field private final synthetic val$status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(ILandroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 499
    iput p1, p0, Lcom/cloverchat/app/UpdateRow$7;->val$installed:I

    iput-object p2, p0, Lcom/cloverchat/app/UpdateRow$7;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/cloverchat/app/UpdateRow$7;->val$btn:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/cloverchat/app/UpdateRow$7;->val$status:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/cloverchat/app/UpdateRow$7;->val$last:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 503
    :try_start_0
    iget v0, p0, Lcom/cloverchat/app/UpdateRow$7;->val$installed:I

    invoke-static {v0}, Lcom/cloverchat/app/UpdateRow;->fetch(I)Lcom/cloverchat/app/UpdateRow$Result;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 505
    :catchall_0
    new-instance v0, Lcom/cloverchat/app/UpdateRow$Result;

    invoke-direct {v0}, Lcom/cloverchat/app/UpdateRow$Result;-><init>()V

    const/4 v1, 0x4

    .line 506
    iput v1, v0, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    :goto_0
    move-object v5, v0

    .line 509
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/cloverchat/app/UpdateRow$7$1;

    iget-object v4, p0, Lcom/cloverchat/app/UpdateRow$7;->val$btn:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/cloverchat/app/UpdateRow$7;->val$status:Landroid/widget/TextView;

    iget-object v8, p0, Lcom/cloverchat/app/UpdateRow$7;->val$last:Landroid/widget/TextView;

    move-object v2, v1

    move-object v3, p0

    move-object v7, v0

    invoke-direct/range {v2 .. v8}, Lcom/cloverchat/app/UpdateRow$7$1;-><init>(Lcom/cloverchat/app/UpdateRow$7;Landroid/widget/TextView;Lcom/cloverchat/app/UpdateRow$Result;Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
