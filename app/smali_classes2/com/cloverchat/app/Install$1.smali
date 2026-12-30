.class Lcom/cloverchat/app/Install$1;
.super Ljava/lang/Object;
.source "Install.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Install;->start(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$bar:Landroid/widget/ProgressBar;

.field private final synthetic val$btn:Landroid/widget/TextView;

.field private final synthetic val$md5:Ljava/lang/String;

.field private final synthetic val$pct:Landroid/widget/TextView;

.field private final synthetic val$status:Landroid/widget/TextView;

.field private final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 215
    iput-object p1, p0, Lcom/cloverchat/app/Install$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/Install$1;->val$md5:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/Install$1;->val$url:Ljava/lang/String;

    iput-object p4, p0, Lcom/cloverchat/app/Install$1;->val$bar:Landroid/widget/ProgressBar;

    iput-object p5, p0, Lcom/cloverchat/app/Install$1;->val$pct:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/cloverchat/app/Install$1;->val$btn:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/cloverchat/app/Install$1;->val$status:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 219
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/Install$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/Install$1;->val$md5:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/Install;->hasVerified(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 221
    iget-object v0, p0, Lcom/cloverchat/app/Install$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/Install;->installNow(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v8

    .line 223
    iget-object v0, p0, Lcom/cloverchat/app/Install$1;->val$a:Landroid/app/Activity;

    new-instance v9, Lcom/cloverchat/app/Install$1$1;

    iget-object v3, p0, Lcom/cloverchat/app/Install$1;->val$btn:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/cloverchat/app/Install$1;->val$bar:Landroid/widget/ProgressBar;

    iget-object v5, p0, Lcom/cloverchat/app/Install$1;->val$pct:Landroid/widget/TextView;

    iget-object v7, p0, Lcom/cloverchat/app/Install$1;->val$status:Landroid/widget/TextView;

    move-object v1, v9

    move-object v2, p0

    move-object v6, v0

    invoke-direct/range {v1 .. v8}, Lcom/cloverchat/app/Install$1$1;-><init>(Lcom/cloverchat/app/Install$1;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 236
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/Install$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "\u0645\u0641\u064a\u0634 \u0645\u0643\u0627\u0646 \u0645\u0624\u0642\u062a \u0641\u064a \u0627\u0644\u062c\u0647\u0627\u0632"

    goto :goto_0

    .line 240
    :cond_1
    invoke-static {}, Lcom/cloverchat/app/Prefetch;->yieldToInstall()V

    .line 241
    sget-object v0, Lcom/cloverchat/app/Prefetch;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 242
    :try_start_1
    invoke-static {}, Lcom/cloverchat/app/Prefetch;->resumeBackground()V

    .line 243
    iget-object v1, p0, Lcom/cloverchat/app/Install$1;->val$a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/cloverchat/app/Install$1;->val$url:Ljava/lang/String;

    iget-object v3, p0, Lcom/cloverchat/app/Install$1;->val$md5:Ljava/lang/String;

    iget-object v4, p0, Lcom/cloverchat/app/Install$1;->val$bar:Landroid/widget/ProgressBar;

    iget-object v5, p0, Lcom/cloverchat/app/Install$1;->val$pct:Landroid/widget/TextView;

    invoke-static {v1, v2, v3, v4, v5}, Lcom/cloverchat/app/Install;->fetch(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ProgressBar;Landroid/widget/TextView;)Ljava/lang/String;

    move-result-object v1

    .line 241
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 245
    :try_start_2
    sget-boolean v0, Lcom/cloverchat/app/Install;->cancelled:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    if-nez v1, :cond_3

    .line 248
    iget-object v0, p0, Lcom/cloverchat/app/Install$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/Install;->installNow(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    move-object v8, v1

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 241
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    .line 255
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0641\u0634\u0644 \u0627\u0644\u062a\u0646\u0632\u064a\u0644: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v8, v0

    .line 258
    :goto_1
    iget-object v0, p0, Lcom/cloverchat/app/Install$1;->val$a:Landroid/app/Activity;

    new-instance v9, Lcom/cloverchat/app/Install$1$2;

    iget-object v3, p0, Lcom/cloverchat/app/Install$1;->val$btn:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/cloverchat/app/Install$1;->val$status:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/cloverchat/app/Install$1;->val$bar:Landroid/widget/ProgressBar;

    iget-object v7, p0, Lcom/cloverchat/app/Install$1;->val$pct:Landroid/widget/TextView;

    move-object v1, v9

    move-object v2, p0

    move-object v4, v0

    invoke-direct/range {v1 .. v8}, Lcom/cloverchat/app/Install$1$2;-><init>(Lcom/cloverchat/app/Install$1;Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
