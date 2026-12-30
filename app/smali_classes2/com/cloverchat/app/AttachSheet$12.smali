.class Lcom/cloverchat/app/AttachSheet$12;
.super Ljava/lang/Object;
.source "AttachSheet.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AttachSheet;->growTo(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/AttachSheet;

.field private final synthetic val$from:I

.field private final synthetic val$t0:J

.field private final synthetic val$target:I


# direct methods
.method constructor <init>(Lcom/cloverchat/app/AttachSheet;JII)V
    .locals 0

    .line 776
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet$12;->this$0:Lcom/cloverchat/app/AttachSheet;

    iput-wide p2, p0, Lcom/cloverchat/app/AttachSheet$12;->val$t0:J

    iput p4, p0, Lcom/cloverchat/app/AttachSheet$12;->val$from:I

    iput p5, p0, Lcom/cloverchat/app/AttachSheet$12;->val$target:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 778
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$12;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$14(Lcom/cloverchat/app/AttachSheet;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 781
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/cloverchat/app/AttachSheet$12;->val$t0:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x435c0000    # 220.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 782
    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet$12;->this$0:Lcom/cloverchat/app/AttachSheet;

    iget v3, p0, Lcom/cloverchat/app/AttachSheet$12;->val$from:I

    iget v4, p0, Lcom/cloverchat/app/AttachSheet$12;->val$target:I

    sub-int/2addr v4, v3

    int-to-float v4, v4

    mul-float v4, v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/2addr v3, v4

    invoke-static {v2, v3}, Lcom/cloverchat/app/AttachSheet;->access$15(Lcom/cloverchat/app/AttachSheet;I)V

    const/high16 v2, 0x3f200000    # 0.625f

    div-float v2, v0, v2

    .line 783
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sub-float v2, v1, v2

    .line 784
    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet$12;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v3}, Lcom/cloverchat/app/AttachSheet;->access$16(Lcom/cloverchat/app/AttachSheet;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 785
    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet$12;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v3}, Lcom/cloverchat/app/AttachSheet;->access$16(Lcom/cloverchat/app/AttachSheet;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->setAlpha(F)V

    .line 787
    :cond_1
    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet$12;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v3}, Lcom/cloverchat/app/AttachSheet;->access$17(Lcom/cloverchat/app/AttachSheet;)Landroid/widget/FrameLayout;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 788
    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet$12;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v3}, Lcom/cloverchat/app/AttachSheet;->access$17(Lcom/cloverchat/app/AttachSheet;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    :cond_2
    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    .line 791
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$12;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$0(Lcom/cloverchat/app/AttachSheet;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 793
    :cond_3
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$12;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$16(Lcom/cloverchat/app/AttachSheet;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 794
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$12;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$16(Lcom/cloverchat/app/AttachSheet;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 796
    :cond_4
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$12;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$17(Lcom/cloverchat/app/AttachSheet;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 797
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$12;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$17(Lcom/cloverchat/app/AttachSheet;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    :cond_5
    :goto_0
    return-void
.end method
