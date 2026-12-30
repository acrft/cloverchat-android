.class Lcom/cloverchat/app/NavAvatar$Circle$1;
.super Landroid/graphics/drawable/Drawable$ConstantState;
.source "NavAvatar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/NavAvatar$Circle;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/NavAvatar$Circle;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/NavAvatar$Circle;)V
    .locals 0

    .line 265
    iput-object p1, p0, Lcom/cloverchat/app/NavAvatar$Circle$1;->this$1:Lcom/cloverchat/app/NavAvatar$Circle;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    return-void
.end method


# virtual methods
.method public getChangingConfigurations()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public newDrawable()Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 267
    new-instance v0, Lcom/cloverchat/app/NavAvatar$Circle;

    iget-object v1, p0, Lcom/cloverchat/app/NavAvatar$Circle$1;->this$1:Lcom/cloverchat/app/NavAvatar$Circle;

    invoke-static {v1}, Lcom/cloverchat/app/NavAvatar$Circle;->access$0(Lcom/cloverchat/app/NavAvatar$Circle;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/cloverchat/app/NavAvatar$Circle;-><init>(Landroid/graphics/Bitmap;)V

    return-object v0
.end method
