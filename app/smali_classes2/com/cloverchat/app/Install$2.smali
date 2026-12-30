.class Lcom/cloverchat/app/Install$2;
.super Ljava/lang/Object;
.source "Install.java"

# interfaces
.implements Lcom/cloverchat/app/Install$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Install;->download(Ljava/lang/String;Ljava/io/File;Landroid/app/Activity;Landroid/widget/ProgressBar;Landroid/widget/TextView;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$bar:Landroid/widget/ProgressBar;

.field private final synthetic val$pct:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 0

    .line 421
    iput-object p1, p0, Lcom/cloverchat/app/Install$2;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/Install$2;->val$bar:Landroid/widget/ProgressBar;

    iput-object p3, p0, Lcom/cloverchat/app/Install$2;->val$pct:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public on(JJ)V
    .locals 11

    .line 423
    iget-object v9, p0, Lcom/cloverchat/app/Install$2;->val$act:Landroid/app/Activity;

    if-nez v9, :cond_0

    return-void

    .line 426
    :cond_0
    new-instance v10, Lcom/cloverchat/app/Install$2$1;

    iget-object v6, p0, Lcom/cloverchat/app/Install$2;->val$bar:Landroid/widget/ProgressBar;

    iget-object v7, p0, Lcom/cloverchat/app/Install$2;->val$pct:Landroid/widget/TextView;

    move-object v0, v10

    move-object v1, p0

    move-wide v2, p3

    move-wide v4, p1

    move-object v8, v9

    invoke-direct/range {v0 .. v8}, Lcom/cloverchat/app/Install$2$1;-><init>(Lcom/cloverchat/app/Install$2;JJLandroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/app/Activity;)V

    invoke-virtual {v9, v10}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
