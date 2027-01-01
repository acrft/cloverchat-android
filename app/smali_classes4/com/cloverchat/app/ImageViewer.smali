.class public Lcom/cloverchat/app/ImageViewer;
.super Landroid/app/Activity;
.source "ImageViewer.java"


# static fields
.field private static final MAX_PIXELS:I = 0x800

.field private static final TAG:Ljava/lang/String; = "CloverChat"


# instance fields
.field private bmp:Landroid/graphics/Bitmap;

.field private drawnScale:F

.field private drawnX:F

.field private drawnY:F

.field private fit:F

.field private final matrix:Landroid/graphics/Matrix;

.field private note:Landroid/widget/TextView;

.field private offX:F

.field private offY:F

.field private pinch:Landroid/view/ScaleGestureDetector;

.field private scale:F

.field private taps:Landroid/view/GestureDetector;

.field private view:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 42
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/cloverchat/app/ImageViewer;->matrix:Landroid/graphics/Matrix;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 43
    iput v0, p0, Lcom/cloverchat/app/ImageViewer;->fit:F

    .line 44
    iput v0, p0, Lcom/cloverchat/app/ImageViewer;->scale:F

    const/4 v0, 0x0

    .line 45
    iput v0, p0, Lcom/cloverchat/app/ImageViewer;->offX:F

    iput v0, p0, Lcom/cloverchat/app/ImageViewer;->offY:F

    return-void
.end method

.method static synthetic access$0(Lcom/cloverchat/app/ImageViewer;)F
    .locals 0

    .line 44
    iget p0, p0, Lcom/cloverchat/app/ImageViewer;->scale:F

    return p0
.end method

.method static synthetic access$1(Lcom/cloverchat/app/ImageViewer;F)V
    .locals 0

    .line 44
    iput p1, p0, Lcom/cloverchat/app/ImageViewer;->scale:F

    return-void
.end method

.method static synthetic access$10(Lcom/cloverchat/app/ImageViewer;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    .line 214
    invoke-direct {p0, p1}, Lcom/cloverchat/app/ImageViewer;->decode(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$11(Lcom/cloverchat/app/ImageViewer;Ljava/lang/String;)V
    .locals 0

    .line 181
    invoke-direct {p0, p1}, Lcom/cloverchat/app/ImageViewer;->fail(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$12(Lcom/cloverchat/app/ImageViewer;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/cloverchat/app/ImageViewer;->bmp:Landroid/graphics/Bitmap;

    return-void
.end method

.method static synthetic access$13(Lcom/cloverchat/app/ImageViewer;)Landroid/widget/ImageView;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/cloverchat/app/ImageViewer;->view:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$14(Lcom/cloverchat/app/ImageViewer;)Landroid/graphics/Bitmap;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/cloverchat/app/ImageViewer;->bmp:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$15(Lcom/cloverchat/app/ImageViewer;)F
    .locals 0

    .line 43
    iget p0, p0, Lcom/cloverchat/app/ImageViewer;->fit:F

    return p0
.end method

.method static synthetic access$2(Lcom/cloverchat/app/ImageViewer;)V
    .locals 0

    .line 150
    invoke-direct {p0}, Lcom/cloverchat/app/ImageViewer;->apply()V

    return-void
.end method

.method static synthetic access$3(Lcom/cloverchat/app/ImageViewer;F)V
    .locals 0

    .line 45
    iput p1, p0, Lcom/cloverchat/app/ImageViewer;->offX:F

    return-void
.end method

.method static synthetic access$4(Lcom/cloverchat/app/ImageViewer;F)V
    .locals 0

    .line 45
    iput p1, p0, Lcom/cloverchat/app/ImageViewer;->offY:F

    return-void
.end method

.method static synthetic access$5(Lcom/cloverchat/app/ImageViewer;FF)Z
    .locals 0

    .line 168
    invoke-direct {p0, p1, p2}, Lcom/cloverchat/app/ImageViewer;->insideImage(FF)Z

    move-result p0

    return p0
.end method

.method static synthetic access$6(Lcom/cloverchat/app/ImageViewer;)F
    .locals 0

    .line 45
    iget p0, p0, Lcom/cloverchat/app/ImageViewer;->offX:F

    return p0
.end method

.method static synthetic access$7(Lcom/cloverchat/app/ImageViewer;)F
    .locals 0

    .line 45
    iget p0, p0, Lcom/cloverchat/app/ImageViewer;->offY:F

    return p0
.end method

.method static synthetic access$8(Lcom/cloverchat/app/ImageViewer;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/cloverchat/app/ImageViewer;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$9(Lcom/cloverchat/app/ImageViewer;)Landroid/view/GestureDetector;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/cloverchat/app/ImageViewer;->taps:Landroid/view/GestureDetector;

    return-object p0
.end method

.method private apply()V
    .locals 5

    .line 151
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer;->bmp:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 152
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer;->view:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/cloverchat/app/ImageViewer;->view:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getHeight()I

    move-result v1

    if-lez v0, :cond_2

    if-gtz v1, :cond_1

    goto :goto_0

    :cond_1
    int-to-float v0, v0

    .line 154
    iget-object v2, p0, Lcom/cloverchat/app/ImageViewer;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v0, v2

    int-to-float v1, v1

    iget-object v3, p0, Lcom/cloverchat/app/ImageViewer;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v1, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iput v2, p0, Lcom/cloverchat/app/ImageViewer;->fit:F

    .line 155
    iget v3, p0, Lcom/cloverchat/app/ImageViewer;->scale:F

    mul-float v2, v2, v3

    .line 156
    iget-object v3, p0, Lcom/cloverchat/app/ImageViewer;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v2

    sub-float/2addr v0, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    iget v4, p0, Lcom/cloverchat/app/ImageViewer;->offX:F

    add-float/2addr v0, v4

    .line 157
    iget-object v4, p0, Lcom/cloverchat/app/ImageViewer;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v2

    sub-float/2addr v1, v4

    div-float/2addr v1, v3

    iget v3, p0, Lcom/cloverchat/app/ImageViewer;->offY:F

    add-float/2addr v1, v3

    .line 158
    iget-object v3, p0, Lcom/cloverchat/app/ImageViewer;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, v2, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 159
    iget-object v3, p0, Lcom/cloverchat/app/ImageViewer;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 160
    iget-object v3, p0, Lcom/cloverchat/app/ImageViewer;->view:Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/cloverchat/app/ImageViewer;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 161
    iput v0, p0, Lcom/cloverchat/app/ImageViewer;->drawnX:F

    .line 162
    iput v1, p0, Lcom/cloverchat/app/ImageViewer;->drawnY:F

    .line 163
    iput v2, p0, Lcom/cloverchat/app/ImageViewer;->drawnScale:F

    :cond_2
    :goto_0
    return-void
.end method

.method private decode(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 9

    const-string v0, "CloverChat"

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "data:"

    .line 217
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    const/16 v2, 0x2c

    .line 218
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_0

    const-string p1, "image decode: data uri without comma"

    .line 220
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_0
    add-int/2addr v2, v4

    .line 223
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    goto :goto_1

    :cond_1
    const-string v2, "http"

    .line 224
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 225
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    const/16 v2, 0x3a98

    .line 226
    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x4e20

    .line 227
    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 228
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    .line 229
    invoke-direct {p0, p1}, Lcom/cloverchat/app/ImageViewer;->readAll(Ljava/io/InputStream;)[B

    move-result-object v2

    .line 230
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    goto :goto_0

    .line 232
    :cond_2
    invoke-virtual {p0}, Lcom/cloverchat/app/ImageViewer;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 233
    invoke-direct {p0, p1}, Lcom/cloverchat/app/ImageViewer;->readAll(Ljava/io/InputStream;)[B

    move-result-object v2

    if-eqz p1, :cond_3

    .line 234
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_3
    :goto_0
    move-object p1, v2

    :goto_1
    if-eqz p1, :cond_7

    .line 236
    array-length v2, p1

    if-nez v2, :cond_4

    goto :goto_3

    .line 240
    :cond_4
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 241
    iput-boolean v4, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 242
    array-length v5, p1

    invoke-static {p1, v3, v5, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    const/4 v5, 0x1

    .line 244
    :goto_2
    iget v6, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    mul-int/lit8 v7, v5, 0x2

    div-int/2addr v6, v7

    const/16 v8, 0x800

    if-ge v6, v8, :cond_6

    iget v6, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v6, v7

    if-ge v6, v8, :cond_6

    .line 247
    new-instance v6, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v6}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 248
    iput v5, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 249
    array-length v7, p1

    invoke-static {p1, v3, v7, v6}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 250
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "image decode bytes="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " w="

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " h="

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " sample="

    .line 251
    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ok="

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_5

    const/4 v3, 0x1

    :cond_5
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 250
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v6

    :cond_6
    move v5, v7

    goto :goto_2

    :cond_7
    :goto_3
    const-string p1, "image decode: empty payload"

    .line 237
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p1

    .line 254
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "image decode failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 268
    invoke-virtual {p0}, Lcom/cloverchat/app/ImageViewer;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private fail(Ljava/lang/String;)V
    .locals 2

    .line 182
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer;->note:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 183
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer;->note:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 184
    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private insideImage(FF)Z
    .locals 7

    .line 169
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer;->bmp:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 170
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer;->view:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    iget-object v2, p0, Lcom/cloverchat/app/ImageViewer;->view:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getHeight()I

    move-result v2

    const/4 v3, 0x1

    if-lez v0, :cond_3

    if-gtz v2, :cond_1

    goto :goto_0

    :cond_1
    int-to-float v0, v0

    .line 172
    iget-object v4, p0, Lcom/cloverchat/app/ImageViewer;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v0, v4

    int-to-float v2, v2

    iget-object v5, p0, Lcom/cloverchat/app/ImageViewer;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float v5, v2, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 173
    iget v5, p0, Lcom/cloverchat/app/ImageViewer;->scale:F

    mul-float v4, v4, v5

    .line 174
    iget-object v5, p0, Lcom/cloverchat/app/ImageViewer;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v4

    sub-float/2addr v0, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v0, v5

    iget v6, p0, Lcom/cloverchat/app/ImageViewer;->offX:F

    add-float/2addr v0, v6

    .line 175
    iget-object v6, p0, Lcom/cloverchat/app/ImageViewer;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float v6, v6, v4

    sub-float/2addr v2, v6

    div-float/2addr v2, v5

    iget v5, p0, Lcom/cloverchat/app/ImageViewer;->offY:F

    add-float/2addr v2, v5

    cmpl-float v5, p1, v0

    if-ltz v5, :cond_2

    .line 176
    iget-object v5, p0, Lcom/cloverchat/app/ImageViewer;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v4

    add-float/2addr v0, v5

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_2

    cmpl-float p1, p2, v2

    if-ltz p1, :cond_2

    .line 177
    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    mul-float p1, p1, v4

    add-float/2addr v2, p1

    cmpg-float p1, p2, v2

    if-gtz p1, :cond_2

    return v3

    :cond_2
    return v1

    :cond_3
    :goto_0
    return v3
.end method

.method private load(Ljava/lang/String;)V
    .locals 3

    if-eqz p1, :cond_1

    .line 188
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 189
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "viewer open src="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x28

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloverChat"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cloverchat/app/ImageViewer$6;

    invoke-direct {v1, p0, p1}, Lcom/cloverchat/app/ImageViewer$6;-><init>(Lcom/cloverchat/app/ImageViewer;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 211
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_1
    :goto_0
    const-string p1, "\u0627\u0644\u0635\u0648\u0631\u0629 \u0645\u0634 \u0645\u0648\u062c\u0648\u062f\u0629"

    .line 188
    invoke-direct {p0, p1}, Lcom/cloverchat/app/ImageViewer;->fail(Ljava/lang/String;)V

    return-void
.end method

.method private readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 260
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x4000

    new-array v1, v1, [B

    .line 263
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-gtz v2, :cond_0

    .line 264
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v3, 0x0

    .line 263
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0
.end method

.method public static wire(Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 52
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 53
    :cond_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 54
    new-instance v0, Lcom/cloverchat/app/ImageViewer$1;

    invoke-direct {v0, p1}, Lcom/cloverchat/app/ImageViewer$1;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 70
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 71
    invoke-virtual {p0}, Lcom/cloverchat/app/ImageViewer;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/cloverchat/app/ImageViewer;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "src"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 73
    :goto_0
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, -0x1000000

    .line 74
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 76
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/cloverchat/app/ImageViewer;->view:Landroid/widget/ImageView;

    .line 77
    sget-object v2, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 78
    iget-object v1, p0, Lcom/cloverchat/app/ImageViewer;->view:Landroid/widget/ImageView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/cloverchat/app/ImageViewer;->note:Landroid/widget/TextView;

    const v2, -0x444445

    .line 81
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 82
    iget-object v1, p0, Lcom/cloverchat/app/ImageViewer;->note:Landroid/widget/TextView;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 83
    iget-object v1, p0, Lcom/cloverchat/app/ImageViewer;->note:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 84
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x11

    .line 85
    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 86
    iget-object v4, p0, Lcom/cloverchat/app/ImageViewer;->note:Landroid/widget/TextView;

    invoke-virtual {v0, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "\u2715"

    .line 89
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41b00000    # 22.0f

    .line 91
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v3, 0x12

    .line 92
    invoke-direct {p0, v3}, Lcom/cloverchat/app/ImageViewer;->dp(I)I

    move-result v4

    const/16 v5, 0xe

    invoke-direct {p0, v5}, Lcom/cloverchat/app/ImageViewer;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/cloverchat/app/ImageViewer;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/cloverchat/app/ImageViewer;->dp(I)I

    move-result v5

    invoke-virtual {v1, v4, v6, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 93
    new-instance v3, Lcom/cloverchat/app/ImageViewer$2;

    invoke-direct {v3, p0}, Lcom/cloverchat/app/ImageViewer$2;-><init>(Lcom/cloverchat/app/ImageViewer;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v2, 0x800035

    .line 97
    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 98
    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    invoke-virtual {p0, v0}, Lcom/cloverchat/app/ImageViewer;->setContentView(Landroid/view/View;)V

    .line 102
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/cloverchat/app/ImageViewer$3;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/ImageViewer$3;-><init>(Lcom/cloverchat/app/ImageViewer;)V

    invoke-direct {v0, p0, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/cloverchat/app/ImageViewer;->pinch:Landroid/view/ScaleGestureDetector;

    .line 111
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/cloverchat/app/ImageViewer$4;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/ImageViewer$4;-><init>(Lcom/cloverchat/app/ImageViewer;)V

    invoke-direct {v0, p0, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/cloverchat/app/ImageViewer;->taps:Landroid/view/GestureDetector;

    .line 139
    iget-object v0, p0, Lcom/cloverchat/app/ImageViewer;->view:Landroid/widget/ImageView;

    new-instance v1, Lcom/cloverchat/app/ImageViewer$5;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/ImageViewer$5;-><init>(Lcom/cloverchat/app/ImageViewer;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 147
    invoke-direct {p0, p1}, Lcom/cloverchat/app/ImageViewer;->load(Ljava/lang/String;)V

    return-void
.end method
