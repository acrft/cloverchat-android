.class Lcom/cloverchat/app/NavAvatar$2$1;
.super Ljava/lang/Object;
.source "NavAvatar.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/NavAvatar$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/NavAvatar$2;

.field private final synthetic val$fb:Landroid/graphics/Bitmap;

.field private final synthetic val$u:Ljava/lang/String;

.field private final synthetic val$v:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/NavAvatar$2;Landroid/widget/TextView;Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lcom/cloverchat/app/NavAvatar$2$1;->this$1:Lcom/cloverchat/app/NavAvatar$2;

    iput-object p2, p0, Lcom/cloverchat/app/NavAvatar$2$1;->val$v:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/cloverchat/app/NavAvatar$2$1;->val$fb:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/cloverchat/app/NavAvatar$2$1;->val$u:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 151
    iget-object v0, p0, Lcom/cloverchat/app/NavAvatar$2$1;->val$v:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/cloverchat/app/NavAvatar$2$1;->val$fb:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/cloverchat/app/NavAvatar$2$1;->val$u:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/cloverchat/app/NavAvatar;->access$4(Landroid/widget/TextView;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    return-void
.end method
