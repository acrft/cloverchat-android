.class Lcom/cloverchat/app/LinkedRows$8$1;
.super Ljava/lang/Object;
.source "LinkedRows.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LinkedRows$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/LinkedRows$8;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$box:Landroid/widget/LinearLayout;

.field private final synthetic val$done:Z

.field private final synthetic val$label:Landroid/widget/TextView;

.field private final synthetic val$name:Ljava/lang/String;

.field private final synthetic val$why:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/LinkedRows$8;ZLandroid/widget/TextView;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 886
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$8$1;->this$1:Lcom/cloverchat/app/LinkedRows$8;

    iput-boolean p2, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$done:Z

    iput-object p3, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$label:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$name:Ljava/lang/String;

    iput-object p5, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$box:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$act:Landroid/app/Activity;

    iput-object p7, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$why:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 888
    iget-boolean v0, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$done:Z

    if-eqz v0, :cond_1

    .line 889
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$label:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0631\u0628\u0637 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 891
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$box:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_0

    .line 892
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$box:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->removeViewAt(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 896
    :catchall_0
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u062a\u0645 \u0625\u0644\u063a\u0627\u0621 \u0631\u0628\u0637 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_1

    .line 898
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u062a\u0639\u0630\u0631 \u0625\u0644\u063a\u0627\u0621 \u0631\u0628\u0637 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$why:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/cloverchat/app/LinkedRows$8$1;->val$why:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    const-string v2, ""

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
