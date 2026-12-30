.class Lcom/cloverchat/app/AttachSheet$22;
.super Ljava/lang/Object;
.source "AttachSheet.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AttachSheet;->thumb(Landroid/net/Uri;Landroid/widget/ImageView;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/AttachSheet;

.field private final synthetic val$iv:Landroid/widget/ImageView;

.field private final synthetic val$size:I

.field private final synthetic val$u:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/AttachSheet;Landroid/net/Uri;ILandroid/widget/ImageView;)V
    .locals 0

    .line 1127
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet$22;->this$0:Lcom/cloverchat/app/AttachSheet;

    iput-object p2, p0, Lcom/cloverchat/app/AttachSheet$22;->val$u:Landroid/net/Uri;

    iput p3, p0, Lcom/cloverchat/app/AttachSheet$22;->val$size:I

    iput-object p4, p0, Lcom/cloverchat/app/AttachSheet$22;->val$iv:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "r"

    const/4 v1, 0x0

    .line 1131
    :try_start_0
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v3, 0x1

    .line 1132
    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1133
    iget-object v4, p0, Lcom/cloverchat/app/AttachSheet$22;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v4}, Lcom/cloverchat/app/AttachSheet;->access$36(Lcom/cloverchat/app/AttachSheet;)Landroid/app/Activity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet$22;->val$u:Landroid/net/Uri;

    invoke-virtual {v4, v5, v0}, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v4

    .line 1134
    invoke-virtual {v4}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-static {v5, v1, v2}, Landroid/graphics/BitmapFactory;->decodeFileDescriptor(Ljava/io/FileDescriptor;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 1135
    invoke-virtual {v4}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 1137
    :goto_0
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    mul-int/lit8 v5, v3, 0x2

    div-int/2addr v4, v5

    iget v6, p0, Lcom/cloverchat/app/AttachSheet$22;->val$size:I

    if-ge v4, v6, :cond_0

    .line 1140
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1141
    iput v3, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1142
    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet$22;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v3}, Lcom/cloverchat/app/AttachSheet;->access$36(Lcom/cloverchat/app/AttachSheet;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v4, p0, Lcom/cloverchat/app/AttachSheet$22;->val$u:Landroid/net/Uri;

    invoke-virtual {v3, v4, v0}, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v0

    .line 1143
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-static {v3, v1, v2}, Landroid/graphics/BitmapFactory;->decodeFileDescriptor(Ljava/io/FileDescriptor;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 1144
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v2

    goto :goto_1

    :cond_0
    move v3, v5

    goto :goto_0

    :catchall_0
    nop

    :goto_1
    if-nez v1, :cond_1

    return-void

    .line 1152
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$22;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$0(Lcom/cloverchat/app/AttachSheet;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/cloverchat/app/AttachSheet$22$1;

    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet$22;->val$iv:Landroid/widget/ImageView;

    invoke-direct {v2, p0, v3, v1}, Lcom/cloverchat/app/AttachSheet$22$1;-><init>(Lcom/cloverchat/app/AttachSheet$22;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
