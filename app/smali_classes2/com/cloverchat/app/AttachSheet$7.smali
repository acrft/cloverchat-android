.class Lcom/cloverchat/app/AttachSheet$7;
.super Ljava/lang/Object;
.source "AttachSheet.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AttachSheet;->watchCapture(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 459
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet$7;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 4

    .line 463
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$7;->val$a:Landroid/app/Activity;

    if-ne p1, v0, :cond_1

    invoke-static {}, Lcom/cloverchat/app/AttachSheet;->access$5()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/cloverchat/app/AttachSheet;->access$6()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 466
    :cond_0
    invoke-static {}, Lcom/cloverchat/app/AttachSheet;->access$5()Landroid/net/Uri;

    move-result-object p1

    const/4 v0, 0x1

    .line 467
    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$7(Z)V

    .line 468
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$7;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 469
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$7;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/cloverchat/app/AttachSheet$7$1;

    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet$7;->val$a:Landroid/app/Activity;

    invoke-direct {v1, p0, v2, p1}, Lcom/cloverchat/app/AttachSheet$7$1;-><init>(Lcom/cloverchat/app/AttachSheet$7;Landroid/app/Activity;Landroid/net/Uri;)V

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
