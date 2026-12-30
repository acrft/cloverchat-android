.class public final Lcom/cloverchat/app/BackBtn;
.super Ljava/lang/Object;
.source "BackBtn.java"


# static fields
.field private static final INK:I = -0x12080e

.field private static final SIZE_DP:F = 20.0f

.field private static final STROKE_DP:F = 2.4f

.field private static final VIEWPORT:F = 24.0f

.field private static final XS:[F

.field private static final YS:[F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x3

    new-array v1, v0, [F

    .line 26
    fill-array-data v1, :array_0

    sput-object v1, Lcom/cloverchat/app/BackBtn;->XS:[F

    new-array v0, v0, [F

    .line 27
    fill-array-data v0, :array_1

    sput-object v0, Lcom/cloverchat/app/BackBtn;->YS:[F

    return-void

    :array_0
    .array-data 4
        0x41100000    # 9.0f
        0x41700000    # 15.0f
        0x41100000    # 9.0f
    .end array-data

    :array_1
    .array-data 4
        0x40c00000    # 6.0f
        0x41400000    # 12.0f
        0x41900000    # 18.0f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/app/Activity;)V
    .locals 8

    if-nez p0, :cond_0

    return-void

    .line 41
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "btnBack"

    const-string v2, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 45
    :cond_1
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    .line 50
    :cond_2
    instance-of v1, v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_5

    .line 51
    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v4, 0x0

    .line 52
    :goto_0
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-lt v4, v5, :cond_3

    move-object v5, v3

    goto :goto_1

    .line 53
    :cond_3
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 54
    instance-of v6, v5, Landroid/widget/ImageView;

    if-eqz v6, :cond_4

    .line 55
    check-cast v5, Landroid/widget/ImageView;

    :goto_1
    if-nez v5, :cond_6

    .line 60
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 61
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {p0, v6}, Lcom/cloverchat/app/BackBtn;->dp(Landroid/app/Activity;F)I

    move-result v7

    invoke-static {p0, v6}, Lcom/cloverchat/app/BackBtn;->dp(Landroid/app/Activity;F)I

    move-result v6

    invoke-direct {v4, v7, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x11

    .line 62
    iput v6, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 63
    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_2

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    move-object v5, v3

    :cond_6
    :goto_2
    if-nez v5, :cond_7

    return-void

    .line 70
    :cond_7
    invoke-static {v5, p0}, Lcom/cloverchat/app/BackBtn;->fix(Landroid/widget/ImageView;Landroid/app/Activity;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 72
    :try_start_1
    invoke-virtual {v5, v3}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 77
    :catchall_0
    :try_start_2
    invoke-static {p0}, Lcom/cloverchat/app/BackBtn;->chevron(Landroid/app/Activity;)Landroid/graphics/drawable/Drawable;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    nop

    :goto_3
    if-eqz v3, :cond_8

    .line 82
    :try_start_3
    invoke-virtual {v5, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_4

    .line 84
    :cond_8
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v3, "ic_back"

    const-string v4, "drawable"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v3, v4, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_9

    .line 86
    invoke-virtual {v5, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_9
    :goto_4
    const/high16 p0, 0x3f800000    # 1.0f

    .line 89
    invoke-virtual {v5, p0}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 90
    invoke-virtual {v5, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 91
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    return-void
.end method

.method private static chevron(Landroid/app/Activity;)Landroid/graphics/drawable/Drawable;
    .locals 10

    .line 97
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    :cond_0
    const/high16 v1, 0x41a00000    # 20.0f

    mul-float v1, v1, v0

    .line 101
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v2, 0x8

    if-ge v1, v2, :cond_1

    const/16 v1, 0x8

    .line 105
    :cond_1
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 106
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 107
    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    const v6, -0x12080e

    .line 108
    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 109
    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v6, 0x4019999a    # 2.4f

    mul-float v0, v0, v6

    .line 110
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 111
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 112
    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    int-to-float v0, v1

    const/high16 v1, 0x41c00000    # 24.0f

    div-float/2addr v0, v1

    .line 114
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 115
    sget-object v6, Lcom/cloverchat/app/BackBtn;->XS:[F

    const/4 v7, 0x0

    aget v8, v6, v7

    mul-float v8, v8, v0

    sget-object v9, Lcom/cloverchat/app/BackBtn;->YS:[F

    aget v7, v9, v7

    mul-float v7, v7, v0

    invoke-virtual {v1, v8, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 116
    aget v7, v6, v5

    mul-float v7, v7, v0

    aget v5, v9, v5

    mul-float v5, v5, v0

    invoke-virtual {v1, v7, v5}, Landroid/graphics/Path;->lineTo(FF)V

    const/4 v5, 0x2

    .line 117
    aget v6, v6, v5

    mul-float v6, v6, v0

    aget v5, v9, v5

    mul-float v5, v5, v0

    invoke-virtual {v1, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 118
    invoke-virtual {v3, v1, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 119
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {v0, p0, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method private static dp(Landroid/app/Activity;F)I
    .locals 0

    .line 142
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p0, p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/high16 p0, 0x40000000    # 2.0f

    mul-float p1, p1, p0

    .line 144
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static fix(Landroid/widget/ImageView;Landroid/app/Activity;)Landroid/view/ViewGroup$LayoutParams;
    .locals 2

    const/high16 v0, 0x41a00000    # 20.0f

    .line 123
    invoke-static {p1, v0}, Lcom/cloverchat/app/BackBtn;->dp(Landroid/app/Activity;F)I

    move-result p1

    .line 124
    invoke-virtual {p0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const/16 v0, 0x11

    if-nez p0, :cond_0

    .line 126
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, p1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 127
    iput v0, p0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    return-object p0

    .line 130
    :cond_0
    iget v1, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v1, p1, :cond_1

    iget v1, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v1, p1, :cond_2

    .line 131
    :cond_1
    iput p1, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 132
    iput p1, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 134
    :cond_2
    instance-of p1, p0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz p1, :cond_3

    .line 135
    move-object p1, p0

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    :cond_3
    return-object p0
.end method
