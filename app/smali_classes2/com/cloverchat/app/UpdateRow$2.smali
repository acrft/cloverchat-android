.class Lcom/cloverchat/app/UpdateRow$2;
.super Ljava/lang/Object;
.source "UpdateRow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/UpdateRow;->bind(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$bar:Landroid/widget/ProgressBar;

.field private final synthetic val$btn:Landroid/widget/TextView;

.field private final synthetic val$pct:Landroid/widget/TextView;

.field private final synthetic val$status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/cloverchat/app/UpdateRow$2;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/UpdateRow$2;->val$status:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/cloverchat/app/UpdateRow$2;->val$bar:Landroid/widget/ProgressBar;

    iput-object p4, p0, Lcom/cloverchat/app/UpdateRow$2;->val$pct:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/cloverchat/app/UpdateRow$2;->val$btn:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 88
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$2;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 91
    :cond_0
    invoke-static {}, Lcom/cloverchat/app/Install;->isRunning()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {}, Lcom/cloverchat/app/Prefetch;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 92
    invoke-static {}, Lcom/cloverchat/app/Prefetch;->progressLine()Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 94
    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$2;->val$status:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    :cond_1
    invoke-static {}, Lcom/cloverchat/app/Prefetch;->progressPct()I

    move-result v0

    .line 97
    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$2;->val$bar:Landroid/widget/ProgressBar;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 98
    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    if-ltz v0, :cond_2

    .line 100
    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$2;->val$bar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 101
    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$2;->val$bar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    goto :goto_0

    .line 103
    :cond_2
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$2;->val$bar:Landroid/widget/ProgressBar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 106
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$2;->val$pct:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 107
    invoke-static {}, Lcom/cloverchat/app/Prefetch;->progressDetail()Ljava/lang/String;

    move-result-object v0

    .line 108
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4

    .line 109
    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$2;->val$pct:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$2;->val$pct:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 117
    :catchall_0
    :cond_4
    :try_start_1
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$2;->val$btn:Landroid/widget/TextView;

    const-wide/16 v1, 0x320

    invoke-virtual {v0, p0, v1, v2}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method
