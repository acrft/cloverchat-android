.class Lcom/cloverchat/app/AttachSheet$13;
.super Ljava/lang/Object;
.source "AttachSheet.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AttachSheet;->animateTo(I)V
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

    .line 815
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet$13;->this$0:Lcom/cloverchat/app/AttachSheet;

    iput-wide p2, p0, Lcom/cloverchat/app/AttachSheet$13;->val$t0:J

    iput p4, p0, Lcom/cloverchat/app/AttachSheet$13;->val$from:I

    iput p5, p0, Lcom/cloverchat/app/AttachSheet$13;->val$target:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 817
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$13;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$14(Lcom/cloverchat/app/AttachSheet;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 820
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/cloverchat/app/AttachSheet$13;->val$t0:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x43340000    # 180.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 821
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v2, v0}, Landroid/view/animation/DecelerateInterpolator;->getInterpolation(F)F

    move-result v2

    .line 822
    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet$13;->this$0:Lcom/cloverchat/app/AttachSheet;

    iget v4, p0, Lcom/cloverchat/app/AttachSheet$13;->val$from:I

    iget v5, p0, Lcom/cloverchat/app/AttachSheet$13;->val$target:I

    sub-int/2addr v5, v4

    int-to-float v5, v5

    mul-float v5, v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v4, v2

    invoke-static {v3, v4}, Lcom/cloverchat/app/AttachSheet;->access$15(Lcom/cloverchat/app/AttachSheet;I)V

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 824
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$13;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$0(Lcom/cloverchat/app/AttachSheet;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method
