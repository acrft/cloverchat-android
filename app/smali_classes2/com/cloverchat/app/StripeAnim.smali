.class public final Lcom/cloverchat/app/StripeAnim;
.super Ljava/lang/Object;
.source "StripeAnim.java"


# static fields
.field private static final STEP_MS:J = 0x50L

.field private static final STEP_PX:F = 1.6f

.field private static handler:Landroid/os/Handler;

.field private static tick:Ljava/lang/Runnable;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0()Landroid/os/Handler;
    .locals 1

    .line 13
    sget-object v0, Lcom/cloverchat/app/StripeAnim;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method public static start(Landroid/view/View;Lcom/cloverchat/app/Stripes;)V
    .locals 3

    .line 20
    invoke-static {}, Lcom/cloverchat/app/StripeAnim;->stop()V

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 24
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/cloverchat/app/StripeAnim;->handler:Landroid/os/Handler;

    .line 25
    new-instance v0, Lcom/cloverchat/app/StripeAnim$1;

    invoke-direct {v0, p1, p0}, Lcom/cloverchat/app/StripeAnim$1;-><init>(Lcom/cloverchat/app/Stripes;Landroid/view/View;)V

    sput-object v0, Lcom/cloverchat/app/StripeAnim;->tick:Ljava/lang/Runnable;

    .line 37
    sget-object p0, Lcom/cloverchat/app/StripeAnim;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x50

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static stop()V
    .locals 2

    .line 42
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/StripeAnim;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/cloverchat/app/StripeAnim;->tick:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    .line 43
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    .line 47
    sput-object v0, Lcom/cloverchat/app/StripeAnim;->handler:Landroid/os/Handler;

    .line 48
    sput-object v0, Lcom/cloverchat/app/StripeAnim;->tick:Ljava/lang/Runnable;

    return-void
.end method
