.class Lcom/cloverchat/app/Install$2$1;
.super Ljava/lang/Object;
.source "Install.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Install$2;->on(JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/Install$2;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$all:J

.field private final synthetic val$bar:Landroid/widget/ProgressBar;

.field private final synthetic val$pct:Landroid/widget/TextView;

.field private final synthetic val$read:J


# direct methods
.method constructor <init>(Lcom/cloverchat/app/Install$2;JJLandroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/app/Activity;)V
    .locals 0

    .line 426
    iput-object p1, p0, Lcom/cloverchat/app/Install$2$1;->this$1:Lcom/cloverchat/app/Install$2;

    iput-wide p2, p0, Lcom/cloverchat/app/Install$2$1;->val$all:J

    iput-wide p4, p0, Lcom/cloverchat/app/Install$2$1;->val$read:J

    iput-object p6, p0, Lcom/cloverchat/app/Install$2$1;->val$bar:Landroid/widget/ProgressBar;

    iput-object p7, p0, Lcom/cloverchat/app/Install$2$1;->val$pct:Landroid/widget/TextView;

    iput-object p8, p0, Lcom/cloverchat/app/Install$2$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 429
    :try_start_0
    iget-wide v0, p0, Lcom/cloverchat/app/Install$2$1;->val$all:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_3

    .line 430
    iget-wide v2, p0, Lcom/cloverchat/app/Install$2$1;->val$read:J

    const-wide/16 v4, 0x64

    mul-long v2, v2, v4

    div-long/2addr v2, v0

    long-to-int v0, v2

    const/16 v1, 0x64

    if-le v0, v1, :cond_0

    const/16 v3, 0x64

    goto :goto_0

    :cond_0
    move v3, v0

    .line 434
    :goto_0
    iget-object v0, p0, Lcom/cloverchat/app/Install$2$1;->val$bar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 435
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 436
    iget-object v0, p0, Lcom/cloverchat/app/Install$2$1;->val$bar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 438
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/Install$2$1;->val$pct:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 439
    iget-wide v1, p0, Lcom/cloverchat/app/Install$2$1;->val$read:J

    iget-wide v4, p0, Lcom/cloverchat/app/Install$2$1;->val$all:J

    invoke-static {v3, v1, v2, v4, v5}, Lcom/cloverchat/app/Install;->progressLine(IJJ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 441
    :cond_2
    iget-object v2, p0, Lcom/cloverchat/app/Install$2$1;->val$act:Landroid/app/Activity;

    iget-wide v4, p0, Lcom/cloverchat/app/Install$2$1;->val$read:J

    iget-wide v6, p0, Lcom/cloverchat/app/Install$2$1;->val$all:J

    invoke-static/range {v2 .. v7}, Lcom/cloverchat/app/DownNotif;->progress(Landroid/content/Context;IJJ)V

    goto :goto_1

    .line 443
    :cond_3
    iget-object v0, p0, Lcom/cloverchat/app/Install$2$1;->val$bar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    .line 444
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 446
    :cond_4
    iget-object v0, p0, Lcom/cloverchat/app/Install$2$1;->val$pct:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 447
    iget-wide v1, p0, Lcom/cloverchat/app/Install$2$1;->val$read:J

    invoke-static {v1, v2}, Lcom/cloverchat/app/Install;->bytesText(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_5
    :goto_1
    return-void
.end method
