.class Lcom/cloverchat/app/NavAvatar$2;
.super Ljava/lang/Object;
.source "NavAvatar.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/NavAvatar;->fill(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$u:Ljava/lang/String;

.field private final synthetic val$v:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/cloverchat/app/NavAvatar$2;->val$u:Ljava/lang/String;

    iput-object p2, p0, Lcom/cloverchat/app/NavAvatar$2;->val$v:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 139
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/NavAvatar$2;->val$u:Ljava/lang/String;

    invoke-static {v0}, Lcom/cloverchat/app/NavAvatar;->access$1(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 142
    :goto_0
    invoke-static {}, Lcom/cloverchat/app/NavAvatar;->access$2()Ljava/util/Set;

    move-result-object v1

    iget-object v2, p0, Lcom/cloverchat/app/NavAvatar$2;->val$u:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    if-nez v0, :cond_0

    return-void

    .line 146
    :cond_0
    invoke-static {}, Lcom/cloverchat/app/NavAvatar;->access$3()Landroid/util/LruCache;

    move-result-object v1

    iget-object v2, p0, Lcom/cloverchat/app/NavAvatar$2;->val$u:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    :try_start_1
    iget-object v1, p0, Lcom/cloverchat/app/NavAvatar$2;->val$v:Landroid/widget/TextView;

    new-instance v2, Lcom/cloverchat/app/NavAvatar$2$1;

    iget-object v3, p0, Lcom/cloverchat/app/NavAvatar$2;->val$u:Ljava/lang/String;

    invoke-direct {v2, p0, v1, v0, v3}, Lcom/cloverchat/app/NavAvatar$2$1;-><init>(Lcom/cloverchat/app/NavAvatar$2;Landroid/widget/TextView;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method
