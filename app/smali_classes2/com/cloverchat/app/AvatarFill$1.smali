.class Lcom/cloverchat/app/AvatarFill$1;
.super Ljava/lang/Object;
.source "AvatarFill.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AvatarFill;->apply(Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$key:Ljava/lang/String;

.field private final synthetic val$name:Ljava/lang/String;

.field private final synthetic val$v:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/cloverchat/app/AvatarFill$1;->val$v:Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/cloverchat/app/AvatarFill$1;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/AvatarFill$1;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 56
    :try_start_0
    invoke-static {}, Lcom/cloverchat/app/AvatarFill;->access$0()Ljava/util/WeakHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/cloverchat/app/AvatarFill$1;->val$v:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 57
    iget-object v1, p0, Lcom/cloverchat/app/AvatarFill$1;->val$key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/AvatarFill$1;->val$v:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_1

    .line 62
    iget-object v0, p0, Lcom/cloverchat/app/AvatarFill$1;->val$v:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/cloverchat/app/AvatarFill$1;->val$name:Ljava/lang/String;

    invoke-static {v1}, Lcom/cloverchat/app/AvatarFill;->letter(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method
