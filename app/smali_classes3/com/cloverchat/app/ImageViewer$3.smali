.class Lcom/cloverchat/app/ImageViewer$3;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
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

    .line 102
    iput-object p1, p0, Lcom/cloverchat/app/ImageViewer$3;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer$3;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-static {v0}, Lcom/cloverchat/app/ImageViewer;->access$0(Lcom/cloverchat/app/ImageViewer;)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    mul-float v0, v0, p1

    .line 105
    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$3;->this$0:Lcom/cloverchat/app/ImageViewer;

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {p1, v0}, Lcom/cloverchat/app/ImageViewer;->access$1(Lcom/cloverchat/app/ImageViewer;F)V

    .line 106
    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$3;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-static {p1}, Lcom/cloverchat/app/ImageViewer;->access$2(Lcom/cloverchat/app/ImageViewer;)V

    .line 107
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "zoom pinch scale="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer$3;->this$0:Lcom/cloverchat/app/ImageViewer;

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
