.class final Lcom/cloverchat/app/NavAvatar$Circle;
.super Landroid/graphics/drawable/Drawable;
.source "NavAvatar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cloverchat/app/NavAvatar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Circle"
.end annotation


# instance fields
.field private final bmp:Landroid/graphics/Bitmap;

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 229
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 226
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/cloverchat/app/NavAvatar$Circle;->paint:Landroid/graphics/Paint;

    .line 230
    iput-object p1, p0, Lcom/cloverchat/app/NavAvatar$Circle;->bmp:Landroid/graphics/Bitmap;

    return-void
.end method

.method static synthetic access$0(Lcom/cloverchat/app/NavAvatar$Circle;)Landroid/graphics/Bitmap;
    .locals 0

    .line 227
    iget-object p0, p0, Lcom/cloverchat/app/NavAvatar$Circle;->bmp:Landroid/graphics/Bitmap;

    return-object p0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 234
    invoke-virtual {p0}, Lcom/cloverchat/app/NavAvatar$Circle;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 235
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/cloverchat/app/NavAvatar$Circle;->bmp:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 238
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v1

    .line 239
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v2

    .line 240
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    .line 241
    new-instance v4, Landroid/graphics/BitmapShader;

    iget-object v5, p0, Lcom/cloverchat/app/NavAvatar$Circle;->bmp:Landroid/graphics/Bitmap;

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v4, v5, v6, v7}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 242
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 243
    iget-object v6, p0, Lcom/cloverchat/app/NavAvatar$Circle;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    iget-object v7, p0, Lcom/cloverchat/app/NavAvatar$Circle;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v6, v6

    mul-float v7, v0, v3

    div-float/2addr v7, v6

    .line 245
    invoke-virtual {v5, v7, v7}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 246
    iget-object v6, p0, Lcom/cloverchat/app/NavAvatar$Circle;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float v6, v6, v7

    div-float/2addr v6, v3

    sub-float v6, v1, v6

    iget-object v8, p0, Lcom/cloverchat/app/NavAvatar$Circle;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float v8, v8, v7

    div-float/2addr v8, v3

    sub-float v3, v2, v8

    invoke-virtual {v5, v6, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 247
    invoke-virtual {v4, v5}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 248
    iget-object v3, p0, Lcom/cloverchat/app/NavAvatar$Circle;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 249
    iget-object v3, p0, Lcom/cloverchat/app/NavAvatar$Circle;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    .locals 1

    .line 265
    new-instance v0, Lcom/cloverchat/app/NavAvatar$Circle$1;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/NavAvatar$Circle$1;-><init>(Lcom/cloverchat/app/NavAvatar$Circle;)V

    return-object v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 253
    iget-object v0, p0, Lcom/cloverchat/app/NavAvatar$Circle;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 257
    iget-object v0, p0, Lcom/cloverchat/app/NavAvatar$Circle;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
