.class Lcom/cloverchat/app/ImageViewer$5;
.super Ljava/lang/Object;
.source "ImageViewer.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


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

    .line 139
    iput-object p1, p0, Lcom/cloverchat/app/ImageViewer$5;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 141
    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$5;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-static {p1}, Lcom/cloverchat/app/ImageViewer;->access$8(Lcom/cloverchat/app/ImageViewer;)Landroid/view/ScaleGestureDetector;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 142
    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$5;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-static {p1}, Lcom/cloverchat/app/ImageViewer;->access$9(Lcom/cloverchat/app/ImageViewer;)Landroid/view/GestureDetector;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1
.end method
