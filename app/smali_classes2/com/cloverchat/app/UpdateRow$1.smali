.class Lcom/cloverchat/app/UpdateRow$1;
.super Ljava/lang/Object;
.source "UpdateRow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field private final synthetic val$last:Landroid/widget/TextView;

.field private final synthetic val$pct:Landroid/widget/TextView;

.field private final synthetic val$status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/UpdateRow$1;->val$status:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/cloverchat/app/UpdateRow$1;->val$btn:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/cloverchat/app/UpdateRow$1;->val$bar:Landroid/widget/ProgressBar;

    iput-object p5, p0, Lcom/cloverchat/app/UpdateRow$1;->val$pct:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/cloverchat/app/UpdateRow$1;->val$last:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 53
    invoke-static {}, Lcom/cloverchat/app/Install;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 54
    invoke-static {}, Lcom/cloverchat/app/Install;->cancel()V

    return-void

    .line 57
    :cond_0
    iget-object p1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/cloverchat/app/UpdateRow;->dropIfAlreadyInstalled(Landroid/app/Activity;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 58
    iget-object p1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$status:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0623\u0646\u062a \u0639\u0644\u0649 \u0623\u062d\u062f\u062b \u0625\u0635\u062f\u0627\u0631 ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/cloverchat/app/UpdateRow;->versionName(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    iget-object p1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$btn:Landroid/widget/TextView;

    const-string v0, "\u062a\u062d\u0642\u0642"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 62
    :cond_1
    iget-object p1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$a:Landroid/app/Activity;

    invoke-static {}, Lcom/cloverchat/app/UpdateRow;->access$0()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/cloverchat/app/Install;->hasVerified(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 63
    invoke-static {}, Lcom/cloverchat/app/UpdateRow;->access$1()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/cloverchat/app/Install;->hasFile(Landroid/app/Activity;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 75
    :cond_2
    invoke-static {}, Lcom/cloverchat/app/UpdateRow;->access$1()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 76
    invoke-static {}, Lcom/cloverchat/app/UpdateRow;->access$2()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/cloverchat/app/Install;->alt:Ljava/lang/String;

    .line 77
    invoke-static {}, Lcom/cloverchat/app/UpdateRow;->access$0()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/cloverchat/app/UpdateRow;->access$3()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/cloverchat/app/Install;->setExpect(Ljava/lang/String;J)V

    .line 78
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$1;->val$a:Landroid/app/Activity;

    const-string v1, "\u0628\u062f\u0623 \u062a\u0646\u0632\u064a\u0644 \u0627\u0644\u062a\u062d\u062f\u064a\u062b\u2026"

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/cloverchat/app/UpdateRow$1;->val$a:Landroid/app/Activity;

    invoke-static {}, Lcom/cloverchat/app/UpdateRow;->access$4()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/cloverchat/app/UpdateRow;->access$0()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/cloverchat/app/UpdateRow$1;->val$status:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/cloverchat/app/UpdateRow$1;->val$btn:Landroid/widget/TextView;

    iget-object v7, p0, Lcom/cloverchat/app/UpdateRow$1;->val$bar:Landroid/widget/ProgressBar;

    iget-object v8, p0, Lcom/cloverchat/app/UpdateRow$1;->val$pct:Landroid/widget/TextView;

    invoke-static/range {v2 .. v8}, Lcom/cloverchat/app/Install;->start(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    return-void

    .line 81
    :cond_3
    iget-object p1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$1;->val$status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$last:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/cloverchat/app/UpdateRow$1;->val$btn:Landroid/widget/TextView;

    invoke-static {p1, v0, v1, v2}, Lcom/cloverchat/app/UpdateRow;->start(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-void

    .line 64
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/cloverchat/app/Install;->canInstall(Landroid/app/Activity;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 65
    iget-object p1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$status:Landroid/widget/TextView;

    const-string v0, "\u0645\u062d\u062a\u0627\u062c \u062a\u0633\u0645\u062d \u0644\u0640\u2066CloverChat\u2069 \u0625\u0646\u0647 \u064a\u062b\u0628\u0651\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0645\u0646 \u0627\u0644\u0634\u0627\u0634\u0629 \u0627\u0644\u0644\u064a \u0647\u062a\u0641\u062a\u062d\u060c \u0648\u0628\u0639\u062f\u0647\u0627 \u0627\u0636\u063a\u0637 \u062a\u062b\u0628\u064a\u062a \u062a\u0627\u0646\u064a."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 66
    iget-object p1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/cloverchat/app/Install;->openInstallSettings(Landroid/app/Activity;)V

    .line 67
    iget-object p1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$1;->val$btn:Landroid/widget/TextView;

    invoke-static {p1, v0}, Lcom/cloverchat/app/UpdateRow;->setInstallReady(Landroid/app/Activity;Landroid/widget/TextView;)V

    return-void

    .line 70
    :cond_5
    iget-object p1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/cloverchat/app/Install;->installNow(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$1;->val$a:Landroid/app/Activity;

    if-eqz p1, :cond_6

    invoke-static {v0, p1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    const-string v1, "\u0627\u0641\u062a\u062d \u0627\u0644\u0645\u062b\u0628\u0651\u062a \u0648\u0627\u062a\u0628\u0639 \u0627\u0644\u062e\u0637\u0648\u0627\u062a"

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 71
    :goto_1
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$1;->val$btn:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/cloverchat/app/UpdateRow;->setInstallReady(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 72
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$1;->val$status:Landroid/widget/TextView;

    if-nez p1, :cond_7

    const-string p1, "\u0627\u0641\u062a\u062d \u0627\u0644\u0645\u062b\u0628\u0651\u062a \u0648\u0627\u062a\u0628\u0639 \u0627\u0644\u062e\u0637\u0648\u0627\u062a"

    :cond_7
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
