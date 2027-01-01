.class Lcom/cloverchat/app/ImageViewer$4;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "ImageViewer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ImageViewer;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/ImageViewer;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ImageViewer;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/cloverchat/app/ImageViewer$4;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 113
    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$4;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-static {p1}, Lcom/cloverchat/app/ImageViewer;->access$0(Lcom/cloverchat/app/ImageViewer;)F

    move-result v0

    const v1, 0x3f99999a    # 1.2f

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x40200000    # 2.5f

    :goto_0
    invoke-static {p1, v0}, Lcom/cloverchat/app/ImageViewer;->access$1(Lcom/cloverchat/app/ImageViewer;F)V

    .line 114
    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$4;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-static {p1}, Lcom/cloverchat/app/ImageViewer;->access$0(Lcom/cloverchat/app/ImageViewer;)F

    move-result p1

    cmpl-float p1, p1, v2

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$4;->this$0:Lcom/cloverchat/app/ImageViewer;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/cloverchat/app/ImageViewer;->access$3(Lcom/cloverchat/app/ImageViewer;F)V

    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$4;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-static {p1, v0}, Lcom/cloverchat/app/ImageViewer;->access$4(Lcom/cloverchat/app/ImageViewer;F)V

    .line 115
    :cond_1
    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$4;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-static {p1}, Lcom/cloverchat/app/ImageViewer;->access$2(Lcom/cloverchat/app/ImageViewer;)V

    .line 116
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "zoom doubletap scale="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer$4;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-static {v0}, Lcom/cloverchat/app/ImageViewer;->access$0(Lcom/cloverchat/app/ImageViewer;)F

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CloverChat"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 130
    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$4;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-static {p1}, Lcom/cloverchat/app/ImageViewer;->access$0(Lcom/cloverchat/app/ImageViewer;)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    .line 131
    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$4;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-static {p1}, Lcom/cloverchat/app/ImageViewer;->access$6(Lcom/cloverchat/app/ImageViewer;)F

    move-result p2

    sub-float/2addr p2, p3

    invoke-static {p1, p2}, Lcom/cloverchat/app/ImageViewer;->access$3(Lcom/cloverchat/app/ImageViewer;F)V

    .line 132
    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$4;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-static {p1}, Lcom/cloverchat/app/ImageViewer;->access$7(Lcom/cloverchat/app/ImageViewer;)F

    move-result p2

    sub-float/2addr p2, p4

    invoke-static {p1, p2}, Lcom/cloverchat/app/ImageViewer;->access$4(Lcom/cloverchat/app/ImageViewer;F)V

    .line 133
    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$4;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-static {p1}, Lcom/cloverchat/app/ImageViewer;->access$2(Lcom/cloverchat/app/ImageViewer;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer$4;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/cloverchat/app/ImageViewer;->access$5(Lcom/cloverchat/app/ImageViewer;FF)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "CloverChat"

    const-string v0, "viewer tap outside image, closing"

    .line 123
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$4;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-virtual {p1}, Lcom/cloverchat/app/ImageViewer;->finish()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
