.class Lcom/cloverchat/app/FullPhoto$1$1;
.super Ljava/lang/Object;
.source "FullPhoto.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/FullPhoto$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/FullPhoto$1;

.field private final synthetic val$out:Landroid/graphics/Bitmap;

.field private final synthetic val$view:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/FullPhoto$1;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/cloverchat/app/FullPhoto$1$1;->this$1:Lcom/cloverchat/app/FullPhoto$1;

    iput-object p2, p0, Lcom/cloverchat/app/FullPhoto$1$1;->val$view:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/cloverchat/app/FullPhoto$1$1;->val$out:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 44
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/FullPhoto$1$1;->val$view:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/cloverchat/app/FullPhoto$1$1;->val$out:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
