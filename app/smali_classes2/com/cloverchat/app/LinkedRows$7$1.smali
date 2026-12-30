.class Lcom/cloverchat/app/LinkedRows$7$1;
.super Ljava/lang/Object;
.source "LinkedRows.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LinkedRows$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/LinkedRows$7;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$done:Z

.field private final synthetic val$label:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/LinkedRows$7;ZLandroid/widget/TextView;Landroid/app/Activity;)V
    .locals 0

    .line 807
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$7$1;->this$1:Lcom/cloverchat/app/LinkedRows$7;

    iput-boolean p2, p0, Lcom/cloverchat/app/LinkedRows$7$1;->val$done:Z

    iput-object p3, p0, Lcom/cloverchat/app/LinkedRows$7$1;->val$label:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/cloverchat/app/LinkedRows$7$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 810
    :try_start_0
    iget-boolean v0, p0, Lcom/cloverchat/app/LinkedRows$7$1;->val$done:Z

    if-eqz v0, :cond_1

    .line 811
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$7$1;->val$label:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const-string v1, "\u0631\u0628\u0637 Telegram"

    .line 812
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 814
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$7$1;->val$act:Landroid/app/Activity;

    const-string v1, "\u062a\u0645 \u0625\u0644\u063a\u0627\u0621 \u0631\u0628\u0637 \u062a\u0644\u062c\u0631\u0627\u0645"

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_0

    .line 816
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$7$1;->val$act:Landroid/app/Activity;

    const-string v1, "\u062a\u0639\u0630\u0631 \u0625\u0644\u063a\u0627\u0621 \u0631\u0628\u0637 \u0627\u0644\u0631\u0642\u0645"

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method
