.class Lcom/cloverchat/app/Install$1$2;
.super Ljava/lang/Object;
.source "Install.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Install$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/Install$1;

.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$bar:Landroid/widget/ProgressBar;

.field private final synthetic val$btn:Landroid/widget/TextView;

.field private final synthetic val$e:Ljava/lang/String;

.field private final synthetic val$pct:Landroid/widget/TextView;

.field private final synthetic val$status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/Install$1;Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lcom/cloverchat/app/Install$1$2;->this$1:Lcom/cloverchat/app/Install$1;

    iput-object p2, p0, Lcom/cloverchat/app/Install$1$2;->val$btn:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/cloverchat/app/Install$1$2;->val$a:Landroid/app/Activity;

    iput-object p4, p0, Lcom/cloverchat/app/Install$1$2;->val$status:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/cloverchat/app/Install$1$2;->val$bar:Landroid/widget/ProgressBar;

    iput-object p6, p0, Lcom/cloverchat/app/Install$1$2;->val$pct:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/cloverchat/app/Install$1$2;->val$e:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v0, 0x0

    .line 261
    :try_start_0
    invoke-static {v0}, Lcom/cloverchat/app/Install;->access$0(Z)V

    const/4 v0, 0x0

    .line 262
    invoke-static {v0}, Lcom/cloverchat/app/Install;->access$1(Ljava/net/HttpURLConnection;)V

    .line 263
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$2;->val$btn:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 264
    invoke-static {}, Lcom/cloverchat/app/StripeAnim;->stop()V

    .line 265
    sget-boolean v0, Lcom/cloverchat/app/Install;->cancelled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_0

    .line 267
    :try_start_1
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$2;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/Prefetch;->clearPart(Landroid/app/Activity;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 270
    :catchall_0
    :try_start_2
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$2;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/Install$1$2;->val$status:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/cloverchat/app/Install$1$2;->val$btn:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/cloverchat/app/Install$1$2;->val$bar:Landroid/widget/ProgressBar;

    iget-object v4, p0, Lcom/cloverchat/app/Install$1$2;->val$pct:Landroid/widget/TextView;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/cloverchat/app/UpdateRow;->afterCancel(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    return-void

    .line 273
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$2;->val$bar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    if-eqz v0, :cond_1

    .line 274
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 276
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$2;->val$pct:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 277
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 279
    :cond_2
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$2;->val$e:Ljava/lang/String;

    if-nez v0, :cond_3

    .line 280
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$2;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/Install$1$2;->val$btn:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/cloverchat/app/UpdateRow;->setInstallReady(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 281
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$2;->val$status:Landroid/widget/TextView;

    const-string v1, "\u062a\u0645 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u2014 \u0627\u0641\u062a\u062d \u0627\u0644\u0645\u062b\u0628\u0651\u062a \u0648\u0627\u062a\u0628\u0639 \u0627\u0644\u062e\u0637\u0648\u0627\u062a"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/cloverchat/app/Install$1$2;->val$a:Landroid/app/Activity;

    const-string v1, "\u062a\u0645 \u062a\u0646\u0632\u064a\u0644 \u0627\u0644\u062a\u062d\u062f\u064a\u062b \u2014 \u0627\u0641\u062a\u062d \u0627\u0644\u0645\u062b\u0628\u0651\u062a"

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_0

    .line 283
    :cond_3
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$2;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/Install$1$2;->val$btn:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/cloverchat/app/UpdateRow;->resetButton(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 284
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$2;->val$status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/cloverchat/app/Install$1$2;->val$e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/cloverchat/app/Install$1$2;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/Install$1$2;->val$e:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :goto_0
    return-void
.end method
