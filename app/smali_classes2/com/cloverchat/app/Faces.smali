.class public final Lcom/cloverchat/app/Faces;
.super Ljava/lang/Object;
.source "Faces.java"


# static fields
.field private static bold:Landroid/graphics/Typeface;

.field private static regular:Landroid/graphics/Typeface;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bold(Landroid/widget/TextView;)V
    .locals 1

    const/4 v0, 0x1

    .line 54
    invoke-static {p0, v0}, Lcom/cloverchat/app/Faces;->style(Landroid/widget/TextView;I)V

    return-void
.end method

.method public static face(Landroid/content/Context;Z)Landroid/graphics/Typeface;
    .locals 0

    if-eqz p1, :cond_1

    .line 23
    :try_start_0
    sget-object p1, Lcom/cloverchat/app/Faces;->bold:Landroid/graphics/Typeface;

    if-nez p1, :cond_0

    .line 24
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string p1, "fonts/Tajawal-Bold.ttf"

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    sput-object p0, Lcom/cloverchat/app/Faces;->bold:Landroid/graphics/Typeface;

    .line 26
    :cond_0
    sget-object p0, Lcom/cloverchat/app/Faces;->bold:Landroid/graphics/Typeface;

    if-eqz p0, :cond_3

    return-object p0

    .line 30
    :cond_1
    sget-object p1, Lcom/cloverchat/app/Faces;->regular:Landroid/graphics/Typeface;

    if-nez p1, :cond_2

    .line 31
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string p1, "fonts/Tajawal-Regular.ttf"

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    sput-object p0, Lcom/cloverchat/app/Faces;->regular:Landroid/graphics/Typeface;

    .line 33
    :cond_2
    sget-object p0, Lcom/cloverchat/app/Faces;->regular:Landroid/graphics/Typeface;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_3

    return-object p0

    .line 39
    :catchall_0
    :cond_3
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    return-object p0
.end method

.method public static regular(Landroid/widget/TextView;)V
    .locals 1

    const/4 v0, 0x0

    .line 58
    invoke-static {p0, v0}, Lcom/cloverchat/app/Faces;->style(Landroid/widget/TextView;I)V

    return-void
.end method

.method public static style(Landroid/widget/TextView;I)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 48
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    and-int/2addr p1, v1

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-static {v0, v1}, Lcom/cloverchat/app/Faces;->face(Landroid/content/Context;Z)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
