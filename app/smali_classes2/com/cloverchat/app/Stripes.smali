.class public final Lcom/cloverchat/app/Stripes;
.super Landroid/graphics/drawable/Drawable;
.source "Stripes.java"


# static fields
.field private static final GREEN:I = -0xe73087

.field private static final LIGHT:I = -0x701647

.field private static final TRACK:I = 0x3320d887


# instance fields
.field private final density:F

.field private final fill:Landroid/graphics/Paint;

.field private final light:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private phase:F

.field private final rect:Landroid/graphics/RectF;

.field private final track:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(F)V
    .locals 4

    .line 30
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 22
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/cloverchat/app/Stripes;->fill:Landroid/graphics/Paint;

    .line 23
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/cloverchat/app/Stripes;->light:Landroid/graphics/Paint;

    .line 24
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lcom/cloverchat/app/Stripes;->track:Landroid/graphics/Paint;

    .line 25
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Lcom/cloverchat/app/Stripes;->path:Landroid/graphics/Path;

    .line 26
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/cloverchat/app/Stripes;->rect:Landroid/graphics/RectF;

    const/4 v1, 0x0

    .line 28
    iput v1, p0, Lcom/cloverchat/app/Stripes;->phase:F

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 31
    :cond_0
    iput p1, p0, Lcom/cloverchat/app/Stripes;->density:F

    const p1, -0xe73087

    .line 32
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    const p1, -0x701647

    .line 33
    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setColor(I)V

    const p1, 0x3320d887

    .line 34
    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 48
    invoke-virtual {p0}, Lcom/cloverchat/app/Stripes;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 49
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-gtz v1, :cond_0

    goto/16 :goto_1

    .line 52
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 53
    iget-object v2, p0, Lcom/cloverchat/app/Stripes;->rect:Landroid/graphics/RectF;

    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    iget v5, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    iget v6, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 54
    iget-object v2, p0, Lcom/cloverchat/app/Stripes;->rect:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/cloverchat/app/Stripes;->track:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 55
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/cloverchat/app/Stripes;->getLevel()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x461c4000    # 10000.0f

    div-float/2addr v3, v4

    mul-float v2, v2, v3

    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_1

    return-void

    .line 59
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v3

    .line 60
    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    iget v6, v0, Landroid/graphics/Rect;->left:I

    int-to-float v6, v6

    add-float/2addr v6, v2

    iget v7, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v7, v7

    invoke-virtual {p1, v4, v5, v6, v7}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 61
    iget-object v4, p0, Lcom/cloverchat/app/Stripes;->rect:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/cloverchat/app/Stripes;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v1, v1, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 62
    iget v1, p0, Lcom/cloverchat/app/Stripes;->density:F

    const/high16 v4, 0x41100000    # 9.0f

    mul-float v4, v4, v1

    const/high16 v5, 0x40e00000    # 7.0f

    mul-float v1, v1, v5

    .line 64
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3f99999a    # 1.2f

    mul-float v5, v5, v6

    .line 65
    iget-object v6, p0, Lcom/cloverchat/app/Stripes;->path:Landroid/graphics/Path;

    invoke-virtual {v6}, Landroid/graphics/Path;->reset()V

    .line 66
    iget v6, v0, Landroid/graphics/Rect;->left:I

    int-to-float v6, v6

    sub-float/2addr v6, v5

    iget v7, p0, Lcom/cloverchat/app/Stripes;->phase:F

    add-float/2addr v1, v4

    rem-float/2addr v7, v1

    add-float/2addr v6, v7

    :goto_0
    iget v7, v0, Landroid/graphics/Rect;->left:I

    int-to-float v7, v7

    add-float/2addr v7, v2

    add-float/2addr v7, v5

    cmpg-float v7, v6, v7

    if-ltz v7, :cond_2

    .line 73
    iget-object v0, p0, Lcom/cloverchat/app/Stripes;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/cloverchat/app/Stripes;->light:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 74
    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void

    .line 67
    :cond_2
    iget-object v7, p0, Lcom/cloverchat/app/Stripes;->path:Landroid/graphics/Path;

    iget v8, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v8, v8

    invoke-virtual {v7, v6, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 68
    iget-object v7, p0, Lcom/cloverchat/app/Stripes;->path:Landroid/graphics/Path;

    add-float v8, v6, v4

    iget v9, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v9, v9

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 69
    iget-object v7, p0, Lcom/cloverchat/app/Stripes;->path:Landroid/graphics/Path;

    add-float/2addr v8, v5

    iget v9, v0, Landroid/graphics/Rect;->top:I

    int-to-float v9, v9

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 70
    iget-object v7, p0, Lcom/cloverchat/app/Stripes;->path:Landroid/graphics/Path;

    add-float v8, v6, v5

    iget v9, v0, Landroid/graphics/Rect;->top:I

    int-to-float v9, v9

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 71
    iget-object v7, p0, Lcom/cloverchat/app/Stripes;->path:Landroid/graphics/Path;

    invoke-virtual {v7}, Landroid/graphics/Path;->close()V

    add-float/2addr v6, v1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public isStateful()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public phase()F
    .locals 1

    .line 43
    iget v0, p0, Lcom/cloverchat/app/Stripes;->phase:F

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method

.method public setPhase(F)V
    .locals 0

    .line 38
    iput p1, p0, Lcom/cloverchat/app/Stripes;->phase:F

    .line 39
    invoke-virtual {p0}, Lcom/cloverchat/app/Stripes;->invalidateSelf()V

    return-void
.end method
