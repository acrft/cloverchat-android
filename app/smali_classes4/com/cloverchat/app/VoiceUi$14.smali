.class Lcom/cloverchat/app/VoiceUi$14;
.super Ljava/lang/Object;
.source "VoiceUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/VoiceUi;->fixBottomInset()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/VoiceUi;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/VoiceUi;)V
    .locals 0

    .line 560
    iput-object p1, p0, Lcom/cloverchat/app/VoiceUi$14;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const-string v0, "CloverChat"

    .line 564
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_0

    .line 565
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi$14;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v1}, Lcom/cloverchat/app/VoiceUi;->access$31(Lcom/cloverchat/app/VoiceUi;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 566
    invoke-virtual {v1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 568
    :goto_0
    iget-object v2, p0, Lcom/cloverchat/app/VoiceUi$14;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v2}, Lcom/cloverchat/app/VoiceUi;->access$2(Lcom/cloverchat/app/VoiceUi;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-nez v2, :cond_1

    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/cloverchat/app/VoiceUi$14;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v2}, Lcom/cloverchat/app/VoiceUi;->access$2(Lcom/cloverchat/app/VoiceUi;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    :goto_1
    if-nez v2, :cond_2

    return-void

    :cond_2
    const/4 v3, 0x2

    new-array v4, v3, [I

    .line 571
    iget-object v5, p0, Lcom/cloverchat/app/VoiceUi$14;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v5}, Lcom/cloverchat/app/VoiceUi;->access$31(Lcom/cloverchat/app/VoiceUi;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v5, 0x1

    aget v4, v4, v5

    .line 572
    iget-object v6, p0, Lcom/cloverchat/app/VoiceUi$14;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v6}, Lcom/cloverchat/app/VoiceUi;->access$31(Lcom/cloverchat/app/VoiceUi;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v6

    add-int/2addr v4, v6

    new-array v3, v3, [I

    .line 574
    invoke-virtual {v2, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v3, v3, v5

    .line 575
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    add-int/2addr v3, v2

    sub-int/2addr v3, v1

    sub-int/2addr v4, v3

    if-lez v4, :cond_3

    .line 578
    iget-object v2, p0, Lcom/cloverchat/app/VoiceUi$14;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v2}, Lcom/cloverchat/app/VoiceUi;->access$31(Lcom/cloverchat/app/VoiceUi;)Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, Lcom/cloverchat/app/VoiceUi$14;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v3}, Lcom/cloverchat/app/VoiceUi;->access$31(Lcom/cloverchat/app/VoiceUi;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    iget-object v5, p0, Lcom/cloverchat/app/VoiceUi$14;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v5}, Lcom/cloverchat/app/VoiceUi;->access$31(Lcom/cloverchat/app/VoiceUi;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    .line 579
    iget-object v6, p0, Lcom/cloverchat/app/VoiceUi$14;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v6}, Lcom/cloverchat/app/VoiceUi;->access$31(Lcom/cloverchat/app/VoiceUi;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getPaddingRight()I

    move-result v6

    iget-object v7, p0, Lcom/cloverchat/app/VoiceUi$14;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v7}, Lcom/cloverchat/app/VoiceUi;->access$31(Lcom/cloverchat/app/VoiceUi;)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    add-int/2addr v7, v4

    .line 578
    invoke-virtual {v2, v3, v5, v6, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 580
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "composer lifted by "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "px (inset "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    .line 583
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "composer inset check failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_2
    return-void
.end method
