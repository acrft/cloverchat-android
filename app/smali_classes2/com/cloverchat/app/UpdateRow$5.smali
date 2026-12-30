.class Lcom/cloverchat/app/UpdateRow$5;
.super Ljava/lang/Object;
.source "UpdateRow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/UpdateRow;->auto(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$btn:Landroid/widget/TextView;

.field private final synthetic val$last:Landroid/widget/TextView;

.field private final synthetic val$status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 391
    iput-object p1, p0, Lcom/cloverchat/app/UpdateRow$5;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/UpdateRow$5;->val$status:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/cloverchat/app/UpdateRow$5;->val$last:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/cloverchat/app/UpdateRow$5;->val$btn:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 394
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$5;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 397
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$5;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$5;->val$status:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/cloverchat/app/UpdateRow$5;->val$last:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/cloverchat/app/UpdateRow$5;->val$btn:Landroid/widget/TextView;

    invoke-static {v0, v1, v2, v3}, Lcom/cloverchat/app/UpdateRow;->start(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
