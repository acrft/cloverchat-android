.class public final Lcom/cloverchat/app/MsgHeader;
.super Ljava/lang/Object;
.source "MsgHeader.java"


# static fields
.field private static final NOT_NAMES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "CloverChat"


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const-string v0, "voice message"

    const-string v1, "Voice message"

    const-string v2, "\u0631\u0633\u0627\u0644\u0629 \u0635\u0648\u062a\u064a\u0629"

    const-string v3, "\u0631\u0633\u0627\u0644\u0629 \u0635\u0648\u062a\u064a\u0651\u0629"

    const-string v4, "\u0631\u0633\u0627\u0644\u0629 \u0635\u0648\u062a\u064a\u0647"

    .line 31
    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 26
    sput-object v0, Lcom/cloverchat/app/MsgHeader;->NOT_NAMES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Landroid/view/View;)V
    .locals 0

    .line 58
    invoke-static {p0}, Lcom/cloverchat/app/MsgHeader;->sweep(Landroid/view/View;)V

    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .locals 3

    const-string v0, "CloverChat"

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v1, "msgs"

    .line 39
    invoke-static {p0, v1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 40
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-nez v1, :cond_1

    const-string p0, "msg header: no msgs container"

    .line 41
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 44
    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    .line 45
    new-instance v1, Lcom/cloverchat/app/MsgHeader$1;

    invoke-direct {v1}, Lcom/cloverchat/app/MsgHeader$1;-><init>()V

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    const/4 v1, 0x0

    .line 51
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lt v1, v2, :cond_2

    .line 52
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "msg header: watching "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " rows"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 51
    :cond_2
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/cloverchat/app/MsgHeader;->sweep(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 54
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "msg header attach failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method private static collect(Landroid/view/View;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;)V"
        }
    .end annotation

    .line 86
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 87
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 90
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 91
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lt v0, v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/cloverchat/app/MsgHeader;->collect(Landroid/view/View;Ljava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private static isNotAName(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 79
    :goto_0
    sget-object v2, Lcom/cloverchat/app/MsgHeader;->NOT_NAMES:[Ljava/lang/String;

    array-length v3, v2

    if-lt v1, v3, :cond_0

    return v0

    .line 80
    :cond_0
    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private static sweep(Landroid/view/View;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    .line 60
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 61
    invoke-static {p0, v0}, Lcom/cloverchat/app/MsgHeader;->collect(Landroid/view/View;Ljava/util/List;)V

    const/4 p0, 0x0

    .line 62
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lt p0, v1, :cond_1

    return-void

    .line 63
    :cond_1
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 64
    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_1

    .line 66
    :cond_2
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 67
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x18

    if-le v3, v4, :cond_3

    goto :goto_1

    .line 69
    :cond_3
    invoke-virtual {v1}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 70
    invoke-virtual {v1}, Landroid/widget/TextView;->getTextSize()F

    move-result v4

    const/high16 v5, 0x41380000    # 11.5f

    mul-float v3, v3, v5

    cmpl-float v3, v4, v3

    if-lez v3, :cond_4

    goto :goto_1

    .line 71
    :cond_4
    invoke-static {v2}, Lcom/cloverchat/app/MsgHeader;->isNotAName(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v3

    if-nez v3, :cond_5

    const/16 v3, 0x8

    .line 72
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 73
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "msg header: hid label \""

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CloverChat"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0
.end method
