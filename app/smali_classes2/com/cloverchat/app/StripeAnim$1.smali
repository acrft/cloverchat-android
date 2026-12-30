.class Lcom/cloverchat/app/StripeAnim$1;
.super Ljava/lang/Object;
.source "StripeAnim.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/StripeAnim;->start(Landroid/view/View;Lcom/cloverchat/app/Stripes;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$bar:Landroid/view/View;

.field private final synthetic val$stripes:Lcom/cloverchat/app/Stripes;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/Stripes;Landroid/view/View;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/cloverchat/app/StripeAnim$1;->val$stripes:Lcom/cloverchat/app/Stripes;

    iput-object p2, p0, Lcom/cloverchat/app/StripeAnim$1;->val$bar:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 28
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/StripeAnim$1;->val$stripes:Lcom/cloverchat/app/Stripes;

    invoke-virtual {v0}, Lcom/cloverchat/app/Stripes;->phase()F

    move-result v1

    const v2, 0x3fcccccd    # 1.6f

    add-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/cloverchat/app/Stripes;->setPhase(F)V

    .line 29
    iget-object v0, p0, Lcom/cloverchat/app/StripeAnim$1;->val$bar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    .line 32
    :goto_0
    invoke-static {}, Lcom/cloverchat/app/StripeAnim;->access$0()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 33
    invoke-static {}, Lcom/cloverchat/app/StripeAnim;->access$0()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x50

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
