.class Lcom/cloverchat/app/Install$1$1;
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

.field private final synthetic val$pct:Landroid/widget/TextView;

.field private final synthetic val$status:Landroid/widget/TextView;

.field private final synthetic val$w:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/Install$1;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 223
    iput-object p1, p0, Lcom/cloverchat/app/Install$1$1;->this$1:Lcom/cloverchat/app/Install$1;

    iput-object p2, p0, Lcom/cloverchat/app/Install$1$1;->val$btn:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/cloverchat/app/Install$1$1;->val$bar:Landroid/widget/ProgressBar;

    iput-object p4, p0, Lcom/cloverchat/app/Install$1$1;->val$pct:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/cloverchat/app/Install$1$1;->val$a:Landroid/app/Activity;

    iput-object p6, p0, Lcom/cloverchat/app/Install$1$1;->val$status:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/cloverchat/app/Install$1$1;->val$w:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const/4 v0, 0x0

    .line 225
    invoke-static {v0}, Lcom/cloverchat/app/Install;->access$0(Z)V

    const/4 v0, 0x0

    .line 226
    invoke-static {v0}, Lcom/cloverchat/app/Install;->access$1(Ljava/net/HttpURLConnection;)V

    .line 227
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$1;->val$btn:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 228
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$1;->val$bar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 229
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$1;->val$pct:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 230
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/Install$1$1;->val$btn:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/cloverchat/app/UpdateRow;->setInstallReady(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 231
    iget-object v0, p0, Lcom/cloverchat/app/Install$1$1;->val$status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/cloverchat/app/Install$1$1;->val$w:Ljava/lang/String;

    if-nez v1, :cond_2

    const-string v1, "\u0627\u0641\u062a\u062d \u0627\u0644\u0645\u062b\u0628\u0651\u062a \u0648\u0627\u062a\u0628\u0639 \u0627\u0644\u062e\u0637\u0648\u0627\u062a"

    :cond_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
