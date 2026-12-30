.class Lcom/cloverchat/app/FullPhoto$1;
.super Ljava/lang/Object;
.source "FullPhoto.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/FullPhoto;->load(Landroid/widget/ImageView;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$ui:Landroid/os/Handler;

.field private final synthetic val$urlOrPath:Ljava/lang/String;

.field private final synthetic val$view:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Landroid/widget/ImageView;Ljava/lang/String;Landroid/os/Handler;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/cloverchat/app/FullPhoto$1;->val$view:Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/cloverchat/app/FullPhoto$1;->val$urlOrPath:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/FullPhoto$1;->val$ui:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 34
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/FullPhoto$1;->val$view:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/cloverchat/app/FullPhoto$1;->val$urlOrPath:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/FullPhoto;->access$0(Landroid/widget/ImageView;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 38
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "decoded="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v0, :cond_0

    const-string v2, "null"

    goto :goto_1

    .line 39
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FullPhoto"

    .line 38
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_1

    .line 41
    iget-object v1, p0, Lcom/cloverchat/app/FullPhoto$1;->val$ui:Landroid/os/Handler;

    new-instance v2, Lcom/cloverchat/app/FullPhoto$1$1;

    iget-object v3, p0, Lcom/cloverchat/app/FullPhoto$1;->val$view:Landroid/widget/ImageView;

    invoke-direct {v2, p0, v3, v0}, Lcom/cloverchat/app/FullPhoto$1$1;-><init>(Lcom/cloverchat/app/FullPhoto$1;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method
