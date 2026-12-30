.class Lcom/cloverchat/app/NavAvatar$1;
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
.field private final synthetic val$probe:Landroid/widget/ImageView;

.field private final synthetic val$u:Ljava/lang/String;

.field private final synthetic val$v:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/ImageView;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/cloverchat/app/NavAvatar$1;->val$probe:Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/cloverchat/app/NavAvatar$1;->val$u:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/NavAvatar$1;->val$v:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 94
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/NavAvatar$1;->val$probe:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 95
    iget-object v1, p0, Lcom/cloverchat/app/NavAvatar$1;->val$u:Ljava/lang/String;

    iget-object v2, p0, Lcom/cloverchat/app/NavAvatar$1;->val$probe:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    iget-object v1, p0, Lcom/cloverchat/app/NavAvatar$1;->val$v:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    iget-object v1, p0, Lcom/cloverchat/app/NavAvatar$1;->val$v:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 101
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 103
    invoke-static {}, Lcom/cloverchat/app/NavAvatar;->access$0()Landroid/util/LruCache;

    move-result-object v1

    iget-object v2, p0, Lcom/cloverchat/app/NavAvatar$1;->val$u:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method
