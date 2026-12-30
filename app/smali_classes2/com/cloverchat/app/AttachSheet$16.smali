.class Lcom/cloverchat/app/AttachSheet$16;
.super Ljava/lang/Object;
.source "AttachSheet.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AttachSheet;->bindCamera()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/AttachSheet;

.field private final synthetic val$f:Lcom/google/common/util/concurrent/ListenableFuture;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/AttachSheet;Lcom/google/common/util/concurrent/ListenableFuture;)V
    .locals 0

    .line 933
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet$16;->this$0:Lcom/cloverchat/app/AttachSheet;

    iput-object p2, p0, Lcom/cloverchat/app/AttachSheet$16;->val$f:Lcom/google/common/util/concurrent/ListenableFuture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 936
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$16;->this$0:Lcom/cloverchat/app/AttachSheet;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet$16;->val$f:Lcom/google/common/util/concurrent/ListenableFuture;

    invoke-interface {v1}, Lcom/google/common/util/concurrent/ListenableFuture;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/camera/lifecycle/ProcessCameraProvider;

    invoke-static {v0, v1}, Lcom/cloverchat/app/AttachSheet;->access$27(Lcom/cloverchat/app/AttachSheet;Landroidx/camera/lifecycle/ProcessCameraProvider;)V

    .line 937
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$16;->this$0:Lcom/cloverchat/app/AttachSheet;

    new-instance v1, Landroidx/camera/core/Preview$Builder;

    invoke-direct {v1}, Landroidx/camera/core/Preview$Builder;-><init>()V

    invoke-virtual {v1}, Landroidx/camera/core/Preview$Builder;->build()Landroidx/camera/core/Preview;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/cloverchat/app/AttachSheet;->access$28(Lcom/cloverchat/app/AttachSheet;Landroidx/camera/core/Preview;)V

    .line 938
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$16;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$29(Lcom/cloverchat/app/AttachSheet;)Landroidx/camera/core/Preview;

    move-result-object v0

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet$16;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v1}, Lcom/cloverchat/app/AttachSheet;->access$30(Lcom/cloverchat/app/AttachSheet;)Landroidx/camera/view/PreviewView;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/camera/view/PreviewView;->getSurfaceProvider()Landroidx/camera/core/Preview$SurfaceProvider;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/camera/core/Preview;->setSurfaceProvider(Landroidx/camera/core/Preview$SurfaceProvider;)V

    .line 939
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$16;->this$0:Lcom/cloverchat/app/AttachSheet;

    new-instance v1, Landroidx/camera/core/ImageCapture$Builder;

    invoke-direct {v1}, Landroidx/camera/core/ImageCapture$Builder;-><init>()V

    const/4 v2, 0x1

    .line 940
    invoke-virtual {v1, v2}, Landroidx/camera/core/ImageCapture$Builder;->setCaptureMode(I)Landroidx/camera/core/ImageCapture$Builder;

    move-result-object v1

    .line 941
    invoke-virtual {v1}, Landroidx/camera/core/ImageCapture$Builder;->build()Landroidx/camera/core/ImageCapture;

    move-result-object v1

    .line 939
    invoke-static {v0, v1}, Lcom/cloverchat/app/AttachSheet;->access$31(Lcom/cloverchat/app/AttachSheet;Landroidx/camera/core/ImageCapture;)V

    .line 942
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$16;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$32(Lcom/cloverchat/app/AttachSheet;)Landroidx/camera/lifecycle/ProcessCameraProvider;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/camera/lifecycle/ProcessCameraProvider;->unbindAll()V

    .line 943
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$16;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$32(Lcom/cloverchat/app/AttachSheet;)Landroidx/camera/lifecycle/ProcessCameraProvider;

    move-result-object v0

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet$16;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v1}, Lcom/cloverchat/app/AttachSheet;->access$33(Lcom/cloverchat/app/AttachSheet;)Landroidx/camera/core/CameraSelector;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Landroidx/camera/core/UseCase;

    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet$16;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v5}, Lcom/cloverchat/app/AttachSheet;->access$29(Lcom/cloverchat/app/AttachSheet;)Landroidx/camera/core/Preview;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet$16;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v5}, Lcom/cloverchat/app/AttachSheet;->access$34(Lcom/cloverchat/app/AttachSheet;)Landroidx/camera/core/ImageCapture;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-virtual {v0, v1, v3, v4}, Landroidx/camera/lifecycle/ProcessCameraProvider;->bindToLifecycle(Landroidx/lifecycle/LifecycleOwner;Landroidx/camera/core/CameraSelector;[Landroidx/camera/core/UseCase;)Landroidx/camera/core/Camera;

    .line 944
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$16;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0, v2}, Lcom/cloverchat/app/AttachSheet;->access$35(Lcom/cloverchat/app/AttachSheet;Z)V

    .line 945
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$16;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$21(Lcom/cloverchat/app/AttachSheet;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 947
    :catchall_0
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$16;->this$0:Lcom/cloverchat/app/AttachSheet;

    const-string v1, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u0641\u062a\u062d \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    invoke-static {v0, v1}, Lcom/cloverchat/app/AttachSheet;->access$26(Lcom/cloverchat/app/AttachSheet;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
