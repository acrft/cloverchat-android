.class public final Lcom/cloverchat/app/CcRender;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Landroid/app/Activity;

.field private final b:Lkotlin/jvm/functions/Function0;

.field private c:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cloverchat/app/CcRender;->a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/CcRender;->b:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public static final post(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V
    .locals 2

    :try_start_0
    new-instance v0, Lcom/cloverchat/app/CcRender;

    invoke-direct {v0, p0, p1}, Lcom/cloverchat/app/CcRender;-><init>(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/CcRender;->a:Landroid/app/Activity;

    if-eqz v0, :cond_done

    instance-of v1, v0, Lcom/cloverchat/app/ChatActivity;

    if-eqz v1, :cond_invoke

    move-object v1, v0

    check-cast v1, Lcom/cloverchat/app/ChatActivity;

    invoke-virtual {v1}, Lcom/cloverchat/app/ChatActivity;->ccMsgs()Landroid/widget/LinearLayout;

    move-result-object v2

    if-nez v2, :cond_invoke

    iget v2, p0, Lcom/cloverchat/app/CcRender;->c:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/cloverchat/app/CcRender;->c:I

    const/16 v3, 0x3c

    if-ge v2, v3, :cond_give

    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-wide/16 v4, 0x32

    invoke-virtual {v3, p0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_give
    const-string v2, "CCRENDER"

    const-string v3, "no message container, gave up"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_invoke
    iget-object v1, p0, Lcom/cloverchat/app/CcRender;->b:Lkotlin/jvm/functions/Function0;

    if-eqz v1, :cond_done

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_done
    return-void
.end method
