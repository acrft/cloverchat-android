.class public final Lcom/cloverchat/app/VoiceWave;
.super Landroid/view/View;
.source "VoiceWave.java"


# instance fields
.field private amp:[I

.field private bars:I

.field private final paint:Landroid/graphics/Paint;

.field private played:I

.field private progress:F

.field private rest:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 19
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    new-array p1, p1, [I

    .line 12
    iput-object p1, p0, Lcom/cloverchat/app/VoiceWave;->amp:[I

    const/16 p1, 0x2c

    .line 13
    iput p1, p0, Lcom/cloverchat/app/VoiceWave;->bars:I

    .line 15
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/cloverchat/app/VoiceWave;->paint:Landroid/graphics/Paint;

    const p1, -0xe73087

    .line 16
    iput p1, p0, Lcom/cloverchat/app/VoiceWave;->played:I

    const p1, -0xc5b5b4

    .line 17
    iput p1, p0, Lcom/cloverchat/app/VoiceWave;->rest:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    new-array p1, p1, [I

    .line 12
    iput-object p1, p0, Lcom/cloverchat/app/VoiceWave;->amp:[I

    const/16 p1, 0x2c

    .line 13
    iput p1, p0, Lcom/cloverchat/app/VoiceWave;->bars:I

    .line 15
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/cloverchat/app/VoiceWave;->paint:Landroid/graphics/Paint;

    const p1, -0xe73087

    .line 16
    iput p1, p0, Lcom/cloverchat/app/VoiceWave;->played:I

    const p1, -0xc5b5b4

    .line 17
    iput p1, p0, Lcom/cloverchat/app/VoiceWave;->rest:I

    return-void
.end method

.method private dp(F)F
    .locals 1

    .line 40
    invoke-virtual {p0}, Lcom/cloverchat/app/VoiceWave;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    .line 45
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 46
    invoke-virtual/range {p0 .. p0}, Lcom/cloverchat/app/VoiceWave;->getWidth()I

    move-result v1

    .line 47
    invoke-virtual/range {p0 .. p0}, Lcom/cloverchat/app/VoiceWave;->getHeight()I

    move-result v2

    if-lez v1, :cond_6

    if-gtz v2, :cond_0

    goto/16 :goto_5

    .line 49
    :cond_0
    iget-object v3, v0, Lcom/cloverchat/app/VoiceWave;->amp:[I

    array-length v4, v3

    if-lez v4, :cond_1

    array-length v4, v3

    goto :goto_0

    :cond_1
    iget v4, v0, Lcom/cloverchat/app/VoiceWave;->bars:I

    .line 50
    :goto_0
    array-length v3, v3

    const/4 v5, 0x0

    if-nez v3, :cond_2

    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    int-to-float v1, v1

    int-to-float v6, v4

    div-float v6, v1, v6

    const v7, 0x3f0ccccd    # 0.55f

    mul-float v7, v7, v6

    const/high16 v8, 0x40000000    # 2.0f

    .line 52
    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    int-to-float v9, v2

    div-float/2addr v9, v8

    .line 54
    iget v10, v0, Lcom/cloverchat/app/VoiceWave;->progress:F

    mul-float v10, v10, v1

    :goto_2
    if-lt v5, v4, :cond_3

    return-void

    :cond_3
    if-eqz v3, :cond_4

    const/16 v1, 0xa

    goto :goto_3

    .line 56
    :cond_4
    iget-object v1, v0, Lcom/cloverchat/app/VoiceWave;->amp:[I

    aget v1, v1, v5

    :goto_3
    const/high16 v11, 0x40200000    # 2.5f

    .line 57
    invoke-direct {v0, v11}, Lcom/cloverchat/app/VoiceWave;->dp(F)F

    move-result v11

    add-int/lit8 v12, v2, -0x4

    int-to-float v12, v12

    int-to-float v1, v1

    const/high16 v13, 0x42c80000    # 100.0f

    div-float/2addr v1, v13

    mul-float v12, v12, v1

    invoke-static {v11, v12}, Ljava/lang/Math;->max(FF)F

    move-result v1

    int-to-float v11, v5

    mul-float v11, v11, v6

    sub-float v12, v6, v7

    div-float/2addr v12, v8

    add-float v14, v11, v12

    .line 59
    iget-object v11, v0, Lcom/cloverchat/app/VoiceWave;->paint:Landroid/graphics/Paint;

    div-float v19, v7, v8

    add-float v12, v14, v19

    cmpg-float v12, v12, v10

    if-gtz v12, :cond_5

    iget v12, v0, Lcom/cloverchat/app/VoiceWave;->played:I

    goto :goto_4

    :cond_5
    iget v12, v0, Lcom/cloverchat/app/VoiceWave;->rest:I

    :goto_4
    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    div-float/2addr v1, v8

    sub-float v15, v9, v1

    add-float v16, v14, v7

    add-float v17, v9, v1

    .line 60
    iget-object v1, v0, Lcom/cloverchat/app/VoiceWave;->paint:Landroid/graphics/Paint;

    move-object/from16 v13, p1

    move/from16 v18, v19

    move-object/from16 v20, v1

    invoke-virtual/range {v13 .. v20}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_6
    :goto_5
    return-void
.end method

.method public setColors(II)V
    .locals 0

    .line 34
    iput p1, p0, Lcom/cloverchat/app/VoiceWave;->played:I

    .line 35
    iput p2, p0, Lcom/cloverchat/app/VoiceWave;->rest:I

    .line 36
    invoke-virtual {p0}, Lcom/cloverchat/app/VoiceWave;->invalidate()V

    return-void
.end method

.method public setProgress(F)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    const/high16 p1, 0x3f800000    # 1.0f

    .line 29
    :cond_1
    :goto_0
    iput p1, p0, Lcom/cloverchat/app/VoiceWave;->progress:F

    .line 30
    invoke-virtual {p0}, Lcom/cloverchat/app/VoiceWave;->invalidate()V

    return-void
.end method

.method public setWave([I)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    new-array p1, p1, [I

    .line 24
    :cond_0
    iput-object p1, p0, Lcom/cloverchat/app/VoiceWave;->amp:[I

    .line 25
    invoke-virtual {p0}, Lcom/cloverchat/app/VoiceWave;->invalidate()V

    return-void
.end method
