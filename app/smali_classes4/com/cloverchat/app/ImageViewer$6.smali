.class Lcom/cloverchat/app/ImageViewer$6;
.super Ljava/lang/Object;
.source "ImageViewer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ImageViewer;->load(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/ImageViewer;

.field private final synthetic val$src:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ImageViewer;Ljava/lang/String;)V
    .locals 0

    .line 190
    iput-object p1, p0, Lcom/cloverchat/app/ImageViewer$6;->this$0:Lcom/cloverchat/app/ImageViewer;

    iput-object p2, p0, Lcom/cloverchat/app/ImageViewer$6;->val$src:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cloverchat/app/ImageViewer$6;)Lcom/cloverchat/app/ImageViewer;
    .locals 0

    .line 190
    iget-object p0, p0, Lcom/cloverchat/app/ImageViewer$6;->this$0:Lcom/cloverchat/app/ImageViewer;

    return-object p0
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 192
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer$6;->this$0:Lcom/cloverchat/app/ImageViewer;

    iget-object v1, p0, Lcom/cloverchat/app/ImageViewer$6;->val$src:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/ImageViewer;->access$10(Lcom/cloverchat/app/ImageViewer;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 193
    iget-object v1, p0, Lcom/cloverchat/app/ImageViewer$6;->this$0:Lcom/cloverchat/app/ImageViewer;

    new-instance v2, Lcom/cloverchat/app/ImageViewer$6$1;

    invoke-direct {v2, p0, v0}, Lcom/cloverchat/app/ImageViewer$6$1;-><init>(Lcom/cloverchat/app/ImageViewer$6;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Lcom/cloverchat/app/ImageViewer;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
