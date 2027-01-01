.class Lcom/cloverchat/app/ImageViewer$6$1;
.super Ljava/lang/Object;
.source "ImageViewer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ImageViewer$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/ImageViewer$6;

.field private final synthetic val$decoded:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ImageViewer$6;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/cloverchat/app/ImageViewer$6$1;->this$1:Lcom/cloverchat/app/ImageViewer$6;

    iput-object p2, p0, Lcom/cloverchat/app/ImageViewer$6$1;->val$decoded:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cloverchat/app/ImageViewer$6$1;)Lcom/cloverchat/app/ImageViewer$6;
    .locals 0

    .line 193
    iget-object p0, p0, Lcom/cloverchat/app/ImageViewer$6$1;->this$1:Lcom/cloverchat/app/ImageViewer$6;

    return-object p0
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 195
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer$6$1;->val$decoded:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 196
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer$6$1;->this$1:Lcom/cloverchat/app/ImageViewer$6;

    invoke-static {v0}, Lcom/cloverchat/app/ImageViewer$6;->access$0(Lcom/cloverchat/app/ImageViewer$6;)Lcom/cloverchat/app/ImageViewer;

    move-result-object v0

    const-string v1, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u0641\u062a\u062d \u0627\u0644\u0635\u0648\u0631\u0629"

    invoke-static {v0, v1}, Lcom/cloverchat/app/ImageViewer;->access$11(Lcom/cloverchat/app/ImageViewer;Ljava/lang/String;)V

    return-void

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer$6$1;->this$1:Lcom/cloverchat/app/ImageViewer$6;

    invoke-static {v0}, Lcom/cloverchat/app/ImageViewer$6;->access$0(Lcom/cloverchat/app/ImageViewer$6;)Lcom/cloverchat/app/ImageViewer;

    move-result-object v0

    iget-object v1, p0, Lcom/cloverchat/app/ImageViewer$6$1;->val$decoded:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lcom/cloverchat/app/ImageViewer;->access$12(Lcom/cloverchat/app/ImageViewer;Landroid/graphics/Bitmap;)V

    .line 200
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer$6$1;->this$1:Lcom/cloverchat/app/ImageViewer$6;

    invoke-static {v0}, Lcom/cloverchat/app/ImageViewer$6;->access$0(Lcom/cloverchat/app/ImageViewer$6;)Lcom/cloverchat/app/ImageViewer;

    move-result-object v0

    invoke-static {v0}, Lcom/cloverchat/app/ImageViewer;->access$13(Lcom/cloverchat/app/ImageViewer;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lcom/cloverchat/app/ImageViewer$6$1;->this$1:Lcom/cloverchat/app/ImageViewer$6;

    invoke-static {v1}, Lcom/cloverchat/app/ImageViewer$6;->access$0(Lcom/cloverchat/app/ImageViewer$6;)Lcom/cloverchat/app/ImageViewer;

    move-result-object v1

    invoke-static {v1}, Lcom/cloverchat/app/ImageViewer;->access$14(Lcom/cloverchat/app/ImageViewer;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 201
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer$6$1;->this$1:Lcom/cloverchat/app/ImageViewer$6;

    invoke-static {v0}, Lcom/cloverchat/app/ImageViewer$6;->access$0(Lcom/cloverchat/app/ImageViewer$6;)Lcom/cloverchat/app/ImageViewer;

    move-result-object v0

    invoke-static {v0}, Lcom/cloverchat/app/ImageViewer;->access$13(Lcom/cloverchat/app/ImageViewer;)Landroid/widget/ImageView;

    move-result-object v0

    new-instance v1, Lcom/cloverchat/app/ImageViewer$6$1$1;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/ImageViewer$6$1$1;-><init>(Lcom/cloverchat/app/ImageViewer$6$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
