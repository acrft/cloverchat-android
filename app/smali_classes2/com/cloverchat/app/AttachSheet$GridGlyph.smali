.class public final Lcom/cloverchat/app/AttachSheet$GridGlyph;
.super Landroid/view/View;
.source "AttachSheet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cloverchat/app/AttachSheet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "GridGlyph"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1395
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1392
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet$GridGlyph;->p:Landroid/graphics/Paint;

    const/4 v0, -0x1

    .line 1396
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 1400
    invoke-virtual {p0}, Lcom/cloverchat/app/AttachSheet$GridGlyph;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3df5c28f    # 0.12f

    mul-float v1, v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v2, v2, v1

    sub-float/2addr v0, v2

    const/high16 v2, 0x40400000    # 3.0f

    div-float/2addr v0, v2

    .line 1403
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x3

    if-lt v4, v5, :cond_0

    return-void

    :cond_0
    const/4 v6, 0x0

    :goto_1
    if-lt v6, v5, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    int-to-float v7, v4

    add-float v8, v0, v1

    mul-float v7, v7, v8

    int-to-float v9, v6

    mul-float v9, v9, v8

    add-float v8, v7, v0

    add-float v10, v9, v0

    .line 1406
    invoke-virtual {v2, v7, v9, v8, v10}, Landroid/graphics/RectF;->set(FFFF)V

    const v7, 0x3e8f5c29    # 0.28f

    mul-float v7, v7, v0

    .line 1407
    iget-object v8, p0, Lcom/cloverchat/app/AttachSheet$GridGlyph;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v7, v7, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1
.end method
