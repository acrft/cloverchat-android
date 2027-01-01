.class Lcom/cloverchat/app/ImageViewer$6$1$1;
.super Ljava/lang/Object;
.source "ImageViewer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ImageViewer$6$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/cloverchat/app/ImageViewer$6$1;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ImageViewer$6$1;)V
    .locals 0

    .line 201
    iput-object p1, p0, Lcom/cloverchat/app/ImageViewer$6$1$1;->this$2:Lcom/cloverchat/app/ImageViewer$6$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 203
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer$6$1$1;->this$2:Lcom/cloverchat/app/ImageViewer$6$1;

    invoke-static {v0}, Lcom/cloverchat/app/ImageViewer$6$1;->access$0(Lcom/cloverchat/app/ImageViewer$6$1;)Lcom/cloverchat/app/ImageViewer$6;

    move-result-object v0

    invoke-static {v0}, Lcom/cloverchat/app/ImageViewer$6;->access$0(Lcom/cloverchat/app/ImageViewer$6;)Lcom/cloverchat/app/ImageViewer;

    move-result-object v0

    invoke-static {v0}, Lcom/cloverchat/app/ImageViewer;->access$2(Lcom/cloverchat/app/ImageViewer;)V

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "viewer drawn w="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/cloverchat/app/ImageViewer$6$1$1;->this$2:Lcom/cloverchat/app/ImageViewer$6$1;

    invoke-static {v1}, Lcom/cloverchat/app/ImageViewer$6$1;->access$0(Lcom/cloverchat/app/ImageViewer$6$1;)Lcom/cloverchat/app/ImageViewer$6;

    move-result-object v1

    invoke-static {v1}, Lcom/cloverchat/app/ImageViewer$6;->access$0(Lcom/cloverchat/app/ImageViewer$6;)Lcom/cloverchat/app/ImageViewer;

    move-result-object v1

    invoke-static {v1}, Lcom/cloverchat/app/ImageViewer;->access$14(Lcom/cloverchat/app/ImageViewer;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " h="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/cloverchat/app/ImageViewer$6$1$1;->this$2:Lcom/cloverchat/app/ImageViewer$6$1;

    invoke-static {v1}, Lcom/cloverchat/app/ImageViewer$6$1;->access$0(Lcom/cloverchat/app/ImageViewer$6$1;)Lcom/cloverchat/app/ImageViewer$6;

    move-result-object v1

    invoke-static {v1}, Lcom/cloverchat/app/ImageViewer$6;->access$0(Lcom/cloverchat/app/ImageViewer$6;)Lcom/cloverchat/app/ImageViewer;

    move-result-object v1

    invoke-static {v1}, Lcom/cloverchat/app/ImageViewer;->access$14(Lcom/cloverchat/app/ImageViewer;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " fit="

    .line 205
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/cloverchat/app/ImageViewer$6$1$1;->this$2:Lcom/cloverchat/app/ImageViewer$6$1;

    invoke-static {v1}, Lcom/cloverchat/app/ImageViewer$6$1;->access$0(Lcom/cloverchat/app/ImageViewer$6$1;)Lcom/cloverchat/app/ImageViewer$6;

    move-result-object v1

    invoke-static {v1}, Lcom/cloverchat/app/ImageViewer$6;->access$0(Lcom/cloverchat/app/ImageViewer$6;)Lcom/cloverchat/app/ImageViewer;

    move-result-object v1

    invoke-static {v1}, Lcom/cloverchat/app/ImageViewer;->access$15(Lcom/cloverchat/app/ImageViewer;)F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " scale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/cloverchat/app/ImageViewer$6$1$1;->this$2:Lcom/cloverchat/app/ImageViewer$6$1;

    invoke-static {v1}, Lcom/cloverchat/app/ImageViewer$6$1;->access$0(Lcom/cloverchat/app/ImageViewer$6$1;)Lcom/cloverchat/app/ImageViewer$6;

    move-result-object v1

    invoke-static {v1}, Lcom/cloverchat/app/ImageViewer$6;->access$0(Lcom/cloverchat/app/ImageViewer$6;)Lcom/cloverchat/app/ImageViewer;

    move-result-object v1

    invoke-static {v1}, Lcom/cloverchat/app/ImageViewer;->access$0(Lcom/cloverchat/app/ImageViewer;)F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloverChat"

    .line 204
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
