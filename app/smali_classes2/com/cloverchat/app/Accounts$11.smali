.class Lcom/cloverchat/app/Accounts$11;
.super Ljava/lang/Object;
.source "Accounts.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Accounts;->avatar(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$c:Landroid/content/Context;

.field private final synthetic val$iv:Landroid/widget/ImageView;

.field private final synthetic val$name:Ljava/lang/String;

.field private final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0

    .line 796
    iput-object p1, p0, Lcom/cloverchat/app/Accounts$11;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lcom/cloverchat/app/Accounts$11;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/Accounts$11;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lcom/cloverchat/app/Accounts$11;->val$iv:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 799
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Avatars;->INSTANCE:Lcom/cloverchat/app/Avatars;

    iget-object v1, p0, Lcom/cloverchat/app/Accounts$11;->val$c:Landroid/content/Context;

    iget-object v2, p0, Lcom/cloverchat/app/Accounts$11;->val$url:Ljava/lang/String;

    iget-object v3, p0, Lcom/cloverchat/app/Accounts$11;->val$name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/cloverchat/app/Avatars;->build(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 800
    iget-object v1, p0, Lcom/cloverchat/app/Accounts$11;->val$c:Landroid/content/Context;

    instance-of v2, v1, Landroid/app/Activity;

    if-eqz v2, :cond_0

    .line 801
    check-cast v1, Landroid/app/Activity;

    new-instance v2, Lcom/cloverchat/app/Accounts$11$1;

    iget-object v3, p0, Lcom/cloverchat/app/Accounts$11;->val$iv:Landroid/widget/ImageView;

    invoke-direct {v2, p0, v3, v0}, Lcom/cloverchat/app/Accounts$11$1;-><init>(Lcom/cloverchat/app/Accounts$11;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
