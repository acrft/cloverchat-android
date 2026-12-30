.class public final Lcom/cloverchat/app/MsgBodyKt;
.super Ljava/lang/Object;
.source "MsgBody.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMsgBody.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MsgBody.kt\ncom/cloverchat/app/MsgBodyKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,419:1\n1#2:420\n1559#3:421\n1590#3,3:422\n1549#3:425\n1620#3,3:426\n1593#3:429\n1559#3:430\n1590#3,3:431\n1549#3:434\n1620#3,3:435\n1593#3:438\n*S KotlinDebug\n*F\n+ 1 MsgBody.kt\ncom/cloverchat/app/MsgBodyKt\n*L\n114#1:421\n114#1:422,3\n114#1:425\n114#1:426,3\n114#1:429\n116#1:430\n116#1:431,3\n117#1:434\n117#1:435,3\n116#1:438\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u001a8\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\tH\u0002\u001a>\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\t2\u0006\u0010\u000f\u001a\u00020\t2\u0006\u0010\u0010\u001a\u00020\t\u001a@\u0010\u0011\u001a\u00020\r2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0012\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\t2\u0006\u0010\u000f\u001a\u00020\t2\u0006\u0010\u0010\u001a\u00020\tH\u0002\u001a\u0018\u0010\u0013\u001a\u00020\t2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u0015H\u0002\u001a\u0012\u0010\u0016\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u000e\u001a\u00020\u0007H\u0002\u001a \u0010\u0017\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0007H\u0002\u001aD\u0010\u001b\u001a\u00020\r2\u0006\u0010\u0004\u001a\u00020\u00052\u0012\u0010\u001c\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00070\u001d0\u001d2\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\t2\u0006\u0010\u0010\u001a\u00020\tH\u0002\u001aH\u0010\u001e\u001a\u00020\u001f2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010 \u001a\u00020!2\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\t2\u0006\u0010\"\u001a\u00020\t2\u0006\u0010#\u001a\u00020\tH\u0002\u001a\u0012\u0010$\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0012\u001a\u00020\u0007H\u0002\u00a8\u0006%"
    }
    d2 = {
        "addTextBlock",
        "",
        "root",
        "Landroid/widget/LinearLayout;",
        "ctx",
        "Landroid/content/Context;",
        "text",
        "",
        "accent",
        "",
        "codeBg",
        "ink",
        "buildMessageBody",
        "Landroid/view/View;",
        "raw",
        "muted",
        "maxWidth",
        "cardBlock",
        "url",
        "dp",
        "v",
        "",
        "firstLink",
        "loadThumb",
        "view",
        "Landroid/widget/ImageView;",
        "src",
        "tableBlock",
        "rows",
        "",
        "tableCell",
        "Landroid/widget/TextView;",
        "header",
        "",
        "padH",
        "padV",
        "ytVideoId",
        "app_release"
    }
    k = 0x2
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static synthetic $r8$lambda$EsEJ21agWYBWEwHSDk0ZzQHFGME(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/MsgBodyKt;->cardBlock$lambda$7(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JBiMRCzNpuFf-rJ2EuIC70cK77c(Lkotlin/Pair;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/MsgBodyKt;->cardBlock$lambda$10$lambda$9(Lkotlin/Pair;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TTytuxoRAAsouYXs7gO6mO680uY(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/cloverchat/app/MsgBodyKt;->cardBlock$lambda$10(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UYBJukSUA0NxGuGrXKS0cTzIRdE(Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;Landroid/widget/ImageView;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/cloverchat/app/MsgBodyKt;->loadThumb$lambda$13(Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;Landroid/widget/ImageView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XzhCpTumIsSJbJzdOsRItL0Pb-4(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/cloverchat/app/MsgBodyKt;->loadThumb$lambda$13$lambda$12(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private static final addTextBlock(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;III)V
    .locals 1

    .line 82
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 83
    invoke-static {p2, p3, p4, p1}, Lcom/cloverchat/app/UiKt;->formatMessage(Ljava/lang/String;IIZ)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    invoke-virtual {v0, p5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41700000    # 15.0f

    .line 85
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x4

    .line 86
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextDirection(I)V

    const/4 p1, 0x5

    .line 87
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextAlignment(I)V

    const/4 p1, 0x0

    const p2, 0x3f970a3d    # 1.18f

    .line 88
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 89
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 90
    check-cast v0, Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public static final buildMessageBody(Landroid/content/Context;Ljava/lang/String;IIIII)Landroid/view/View;
    .locals 16

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const-string v0, "ctx"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "raw"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 41
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 42
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 44
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "^https?://\\S+\\z"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v1, v7

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v10

    .line 45
    invoke-static/range {p1 .. p1}, Lcom/cloverchat/app/UiKt;->protectEscapes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/cloverchat/app/UiKt;->normalizeHtmlLines(Ljava/lang/String;)Ljava/util/List;

    move-result-object v11

    .line 46
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v13, 0x0

    const/4 v0, 0x0

    .line 49
    :goto_0
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    const-string v3, "toString(...)"

    if-ge v0, v1, :cond_4

    .line 50
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 51
    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    const-string v5, "|"

    move-object v14, v5

    check-cast v14, Ljava/lang/CharSequence;

    const/4 v15, 0x2

    const/4 v2, 0x0

    invoke-static {v4, v14, v13, v15, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    add-int/lit8 v4, v0, 0x1

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v14

    if-ge v4, v14, :cond_3

    invoke-static {}, Lcom/cloverchat/app/UiKt;->getTABLE_SEP()Lkotlin/text/Regex;

    move-result-object v14

    invoke-interface {v11, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v14, v4}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 52
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v14, v4

    check-cast v14, Ljava/util/List;

    .line 53
    invoke-static {v1}, Lcom/cloverchat/app/UiKt;->splitTableRow(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v14, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x2

    move v4, v0

    .line 55
    :goto_1
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_1

    invoke-interface {v11, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    move-object v1, v5

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v13, v15, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v11, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_1

    .line 56
    invoke-interface {v11, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/cloverchat/app/UiKt;->splitTableRow(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    if-nez v10, :cond_2

    .line 59
    move-object v0, v12

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/2addr v0, v9

    if-eqz v0, :cond_2

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v1, v9, [C

    const/16 v2, 0xa

    aput-char v2, v1, v13

    invoke-static {v0, v1}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v2

    move-object v0, v8

    move-object/from16 v1, p0

    move/from16 v3, p2

    move v15, v4

    move/from16 v4, p3

    move/from16 v5, p4

    invoke-static/range {v0 .. v5}, Lcom/cloverchat/app/MsgBodyKt;->addTextBlock(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;III)V

    goto :goto_3

    :cond_2
    move v15, v4

    .line 60
    :goto_3
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->setLength(I)V

    move-object/from16 v0, p0

    move-object v1, v14

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p6

    .line 61
    invoke-static/range {v0 .. v5}, Lcom/cloverchat/app/MsgBodyKt;->tableBlock(Landroid/content/Context;Ljava/util/List;IIII)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 62
    invoke-virtual {v8}, Landroid/widget/LinearLayout;->getChildCount()I

    move v0, v15

    goto/16 :goto_0

    .line 65
    :cond_3
    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_4
    if-nez v10, :cond_5

    .line 68
    move-object v0, v12

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/2addr v0, v9

    if-eqz v0, :cond_5

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v1, v9, [C

    const/16 v2, 0xa

    aput-char v2, v1, v13

    invoke-static {v0, v1}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v2

    move-object v0, v8

    move-object/from16 v1, p0

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    invoke-static/range {v0 .. v5}, Lcom/cloverchat/app/MsgBodyKt;->addTextBlock(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;III)V

    .line 71
    :cond_5
    invoke-static/range {p1 .. p1}, Lcom/cloverchat/app/MsgBodyKt;->firstLink(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    move-object/from16 v0, p0

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    .line 74
    invoke-static/range {v0 .. v6}, Lcom/cloverchat/app/MsgBodyKt;->cardBlock(Landroid/content/Context;Ljava/lang/String;IIIII)Landroid/view/View;

    move-result-object v0

    .line 75
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    move/from16 v3, p6

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    .line 73
    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    :cond_6
    check-cast v8, Landroid/view/View;

    return-object v8
.end method

.method private static final cardBlock(Landroid/content/Context;Ljava/lang/String;IIIII)Landroid/view/View;
    .locals 17

    move-object/from16 v2, p0

    move-object/from16 v1, p1

    move/from16 v0, p4

    move/from16 v3, p5

    const-string v4, ""

    .line 229
    invoke-static/range {p1 .. p1}, Lcom/cloverchat/app/MsgBodyKt;->ytVideoId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 230
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    .line 231
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 232
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 233
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v9, 0x41400000    # 12.0f

    .line 234
    invoke-static {v2, v9}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    move/from16 v10, p3

    .line 235
    invoke-virtual {v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 236
    check-cast v8, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 237
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 238
    new-instance v8, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda0;

    invoke-direct {v8, v2, v1}, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v11, 0x41580000    # 13.5f

    const/high16 v13, 0x41200000    # 10.0f

    const/high16 v12, 0x41100000    # 9.0f

    const/4 v15, 0x0

    const/4 v9, 0x0

    if-eqz v5, :cond_5

    .line 243
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 244
    invoke-virtual {v4, v9}, Landroid/widget/ImageView;->setLayoutDirection(I)V

    .line 245
    sget-object v14, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v14}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 v14, 0x28

    .line 246
    invoke-static {v14, v9, v9, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v14

    invoke-virtual {v4, v14}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    move/from16 v14, p6

    int-to-float v14, v14

    mul-float v14, v14, v12

    const/high16 v16, 0x41800000    # 16.0f

    div-float v14, v14, v16

    float-to-int v14, v14

    .line 248
    move-object v9, v4

    check-cast v9, Landroid/view/View;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v8, v10, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v7, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 250
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 251
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 252
    invoke-static {v2, v13}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v2, v10}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v2, v13}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v2, v12}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v8, v9, v10, v13, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 253
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 254
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 255
    invoke-virtual {v9, v15, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 256
    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v0, 0x4

    .line 257
    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setTextDirection(I)V

    const/4 v10, 0x5

    .line 258
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextAlignment(I)V

    const/4 v11, 0x3

    .line 259
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    const/16 v11, 0x8

    .line 260
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 261
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v13, 0x41400000    # 12.0f

    .line 262
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 263
    invoke-virtual {v12, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 264
    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 265
    invoke-virtual {v12, v10}, Landroid/widget/TextView;->setTextAlignment(I)V

    const/4 v0, 0x2

    .line 266
    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 267
    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 268
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    .line 269
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 270
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    const/16 v10, 0x10

    .line 271
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 272
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v11, 0x41300000    # 11.0f

    .line 273
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 274
    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v13, "youtube.com"

    .line 275
    check-cast v13, Ljava/lang/CharSequence;

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 276
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 277
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 278
    invoke-static/range {p5 .. p5}, Landroid/graphics/Color;->red(I)I

    move-result v11

    invoke-static/range {p5 .. p5}, Landroid/graphics/Color;->green(I)I

    move-result v14

    invoke-static/range {p5 .. p5}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    const/16 v15, 0xaa

    invoke-static {v15, v11, v14, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v3, 0x0

    .line 279
    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setLayoutDirection(I)V

    .line 280
    invoke-virtual {v13, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 281
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 282
    move-object v11, v1

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    check-cast v10, Landroid/view/View;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 284
    check-cast v13, Landroid/view/View;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v10, v3, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-static {v2, v3}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v10, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v13, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 285
    move-object v3, v9

    check-cast v3, Landroid/view/View;

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 286
    move-object v3, v12

    check-cast v3, Landroid/view/View;

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 287
    check-cast v0, Landroid/view/View;

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 288
    check-cast v8, Landroid/view/View;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 290
    sget-object v0, Lcom/cloverchat/app/YtCache;->INSTANCE:Lcom/cloverchat/app/YtCache;

    invoke-virtual {v0, v2, v5}, Lcom/cloverchat/app/YtCache;->get(Landroid/content/Context;Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 292
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_1

    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x0

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 293
    :cond_1
    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_2

    goto :goto_1

    :cond_2
    const/4 v6, 0x0

    :goto_1
    if-eqz v6, :cond_3

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v12, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x0

    invoke-virtual {v12, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 295
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "https://i.ytimg.com/vi/"

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/hqdefault.jpg"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v4, v3}, Lcom/cloverchat/app/MsgBodyKt;->loadThumb(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;)V

    if-nez v0, :cond_4

    .line 297
    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v4, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 298
    new-instance v8, Ljava/lang/Thread;

    .line 307
    new-instance v10, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda1;

    move-object v0, v10

    move-object/from16 v1, p1

    move-object/from16 v2, p0

    move-object v3, v5

    move-object v5, v9

    move-object v6, v12

    invoke-direct/range {v0 .. v6}, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 298
    invoke-direct {v8, v10}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 307
    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    .line 309
    :cond_4
    check-cast v7, Landroid/view/View;

    return-object v7

    .line 313
    :cond_5
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 314
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 315
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    const/16 v8, 0x10

    .line 316
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 317
    invoke-static {v2, v13}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v2, v12}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v2, v13}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v2, v12}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v5, v8, v9, v10, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 318
    :try_start_0
    new-instance v8, Ljava/net/URL;

    invoke-direct {v8, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v8

    const-string v9, "getHost(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "www."

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v8, v9}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    nop

    move-object v8, v4

    .line 319
    :goto_2
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v10, 0x41700000    # 15.0f

    .line 320
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 321
    invoke-virtual {v9, v15, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    move/from16 v10, p2

    .line 322
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v10, 0x11

    .line 323
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 324
    move-object v10, v8

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->firstOrNull(Ljava/lang/CharSequence;)Ljava/lang/Character;

    move-result-object v13

    if-eqz v13, :cond_6

    invoke-virtual {v13}, Ljava/lang/Character;->charValue()C

    move-result v13

    goto :goto_3

    :cond_6
    const/16 v13, 0x3f

    :goto_3
    invoke-static {v13}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v13

    const-string v14, "null cannot be cast to non-null type java.lang.String"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "toUpperCase(...)"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v13, Ljava/lang/CharSequence;

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 325
    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 326
    invoke-static {v2, v12}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/16 v14, 0xcf

    const/16 v15, 0x79

    const/16 v11, 0x2e

    const/16 v6, 0x18

    .line 327
    invoke-static {v11, v6, v14, v15}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    invoke-virtual {v13, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 328
    check-cast v13, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v6, 0x42200000    # 40.0f

    .line 329
    invoke-static {v2, v6}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 330
    check-cast v9, Landroid/view/View;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v2, v12}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v11, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v5, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 332
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 333
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 334
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 335
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v12, 0x41300000    # 11.0f

    .line 336
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 337
    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v3, 0x4

    .line 338
    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setTextDirection(I)V

    const/4 v12, 0x5

    .line 339
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 340
    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 341
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x41580000    # 13.5f

    .line 342
    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v2, 0x0

    .line 343
    invoke-static {v10, v9}, Lcom/cloverchat/app/Faces;->style(Landroid/widget/TextView;I)V

    .line 344
    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 345
    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 346
    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextAlignment(I)V

    const/4 v0, 0x2

    .line 347
    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 348
    invoke-static {v1, v8, v4}, Lkotlin/text/StringsKt;->substringAfter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-array v3, v9, [C

    const/16 v12, 0x2f

    const/4 v13, 0x0

    aput-char v12, v3, v13

    invoke-static {v1, v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v12, v2, v0, v2}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x3f

    invoke-static {v1, v3, v2, v0, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :try_start_1
    const-string v1, "UTF-8"

    .line 349
    invoke-static {v0, v1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_4

    :catch_1
    nop

    .line 350
    :goto_4
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "\\.[a-zA-Z]{2,5}$"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0, v4}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "[-_+]"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 351
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_7

    goto :goto_5

    :cond_7
    const/4 v9, 0x0

    :goto_5
    if-nez v9, :cond_9

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_6

    :cond_8
    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    :cond_9
    :goto_6
    const/16 v0, 0x8

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 352
    :goto_7
    check-cast v11, Landroid/view/View;

    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 353
    check-cast v10, Landroid/view/View;

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 354
    check-cast v6, Landroid/view/View;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, -0x2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v5, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 355
    check-cast v5, Landroid/view/View;

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 356
    check-cast v7, Landroid/view/View;

    return-object v7
.end method

.method private static final cardBlock$lambda$10(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 1

    const-string v0, "$url"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$handler"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$title"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$desc"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 299
    sget-object v0, Lcom/cloverchat/app/YtCache;->INSTANCE:Lcom/cloverchat/app/YtCache;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/YtCache;->fetch(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 301
    sget-object v0, Lcom/cloverchat/app/YtCache;->INSTANCE:Lcom/cloverchat/app/YtCache;

    invoke-virtual {v0, p1, p2, p0}, Lcom/cloverchat/app/YtCache;->put(Landroid/content/Context;Ljava/lang/String;Lkotlin/Pair;)V

    .line 302
    new-instance p1, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0, p4, p5}, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda2;-><init>(Lkotlin/Pair;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {p3, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private static final cardBlock$lambda$10$lambda$9(Lkotlin/Pair;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 3

    const-string v0, "$title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$desc"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 303
    invoke-virtual {p0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 304
    :cond_1
    invoke-virtual {p0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_3
    return-void
.end method

.method private static final cardBlock$lambda$7(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    const-string p2, "$ctx"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "$url"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 239
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static final dp(Landroid/content/Context;F)I
    .locals 1

    .line 99
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private static final firstLink(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 94
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "!\\[[^\\]]*\\]\\("

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v1, p0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lkotlin/text/Regex;->containsMatchIn(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 95
    :cond_0
    new-instance v0, Lkotlin/text/Regex;

    const-string v2, "https?://[^\\s<>\"\')\\]]+"

    invoke-direct {v0, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/cloverchat/app/UiKt;->protectEscapes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-static {v0, p0, v2, v3, v1}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lkotlin/text/MatchResult;->getValue()Ljava/lang/String;

    move-result-object v1

    :cond_1
    return-object v1
.end method

.method private static final loadThumb(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 3

    .line 360
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 362
    invoke-static {p0, p2}, Lcom/cloverchat/app/AvatarGuard;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 364
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    .line 367
    :cond_0
    new-instance v1, Ljava/lang/Thread;

    .line 370
    new-instance v2, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p2, v0, p1}, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;Landroid/widget/ImageView;)V

    .line 367
    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 370
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static final loadThumb$lambda$13(Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;Landroid/widget/ImageView;)V
    .locals 2

    const-string v0, "$ctx"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$src"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$handler"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$view"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 368
    sget-object v0, Lcom/cloverchat/app/ImgCache;->INSTANCE:Lcom/cloverchat/app/ImgCache;

    const/16 v1, 0x2d0

    invoke-virtual {v0, p0, p1, v1}, Lcom/cloverchat/app/ImgCache;->load(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 369
    new-instance p1, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda4;

    invoke-direct {p1, p3, p0}, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda4;-><init>(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {p2, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private static final loadThumb$lambda$13$lambda$12(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 1

    const-string v0, "$view"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 369
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private static final tableBlock(Landroid/content/Context;Ljava/util/List;IIII)Landroid/view/View;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "+",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;IIII)",
            "Landroid/view/View;"
        }
    .end annotation

    move-object/from16 v8, p0

    move/from16 v9, p5

    .line 111
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    :goto_0
    move v10, v2

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v10, v2, :cond_0

    goto :goto_0

    :cond_1
    const/high16 v1, 0x41000000    # 8.0f

    .line 112
    invoke-static {v8, v1}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v1, 0x40c00000    # 6.0f

    .line 113
    invoke-static {v8, v1}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v12

    .line 421
    new-instance v1, Ljava/util/ArrayList;

    const/16 v13, 0xa

    invoke-static {v0, v13}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 423
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v14, 0x0

    const/4 v2, 0x0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    if-gez v2, :cond_2

    .line 424
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_2
    check-cast v3, Ljava/util/List;

    .line 114
    invoke-static {v14, v10}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 425
    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v2, v13}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 426
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    move-object v6, v2

    check-cast v6, Lkotlin/collections/IntIterator;

    invoke-virtual {v6}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v6

    if-ltz v6, :cond_3

    .line 114
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v7

    if-gt v6, v7, :cond_3

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    goto :goto_3

    :cond_3
    const-string v6, ""

    :goto_3
    check-cast v6, Ljava/lang/String;

    .line 427
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 428
    :cond_4
    check-cast v5, Ljava/util/List;

    .line 424
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v2, v4

    goto :goto_1

    .line 429
    :cond_5
    check-cast v1, Ljava/util/List;

    .line 116
    check-cast v1, Ljava/lang/Iterable;

    .line 430
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v1, v13}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    move-object v15, v0

    check-cast v15, Ljava/util/Collection;

    .line 432
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    const/16 v17, 0x0

    :goto_4
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v7, 0x1

    if-eqz v0, :cond_9

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v18, v17, 0x1

    if-gez v17, :cond_6

    .line 433
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_6
    check-cast v0, Ljava/util/List;

    .line 117
    check-cast v0, Ljava/lang/Iterable;

    .line 434
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0, v13}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    move-object v6, v1

    check-cast v6, Ljava/util/Collection;

    .line 435
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_5
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 436
    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    if-nez v17, :cond_7

    const/4 v2, 0x1

    goto :goto_6

    :cond_7
    const/4 v2, 0x0

    :goto_6
    move-object/from16 v0, p0

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move-object v13, v6

    move v6, v11

    move v7, v12

    .line 117
    invoke-static/range {v0 .. v7}, Lcom/cloverchat/app/MsgBodyKt;->tableCell(Landroid/content/Context;Ljava/lang/String;ZIIIII)Landroid/widget/TextView;

    move-result-object v0

    .line 436
    invoke-interface {v13, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v6, v13

    const/4 v7, 0x1

    const/16 v13, 0xa

    goto :goto_5

    :cond_8
    move-object v13, v6

    .line 437
    move-object v6, v13

    check-cast v6, Ljava/util/List;

    .line 433
    invoke-interface {v15, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move/from16 v17, v18

    const/16 v13, 0xa

    goto :goto_4

    .line 438
    :cond_9
    check-cast v15, Ljava/util/List;

    int-to-float v0, v9

    const v1, 0x3f28f5c3    # 0.66f

    mul-float v0, v0, v1

    float-to-int v0, v0

    const/high16 v1, 0x42c00000    # 96.0f

    .line 120
    invoke-static {v8, v1}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 121
    new-array v1, v10, [I

    .line 122
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v2, :cond_b

    const/4 v4, 0x0

    :goto_8
    if-ge v4, v10, :cond_a

    .line 123
    invoke-interface {v15, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 125
    invoke-static {v14, v14}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 126
    invoke-static {v14, v14}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    .line 124
    invoke-virtual {v5, v6, v7}, Landroid/widget/TextView;->measure(II)V

    .line 128
    aget v6, v1, v4

    invoke-virtual {v5}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v5

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    aput v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_a
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 130
    :cond_b
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 131
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v2, :cond_d

    const/4 v4, 0x0

    :goto_a
    if-ge v4, v10, :cond_c

    .line 132
    invoke-interface {v15, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 134
    aget v6, v1, v4

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v6, v7}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 135
    invoke-static {v14, v14}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    .line 133
    invoke-virtual {v5, v6, v7}, Landroid/widget/TextView;->measure(II)V

    .line 137
    aget v6, v0, v3

    invoke-virtual {v5}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v5

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    aput v5, v0, v3

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    :cond_c
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 140
    :cond_d
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 141
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 142
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 143
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_b
    const/4 v6, -0x2

    if-ge v5, v4, :cond_f

    .line 144
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 145
    invoke-virtual {v7, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 146
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    const/4 v11, 0x0

    :goto_c
    if-ge v11, v10, :cond_e

    .line 148
    invoke-interface {v15, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    invoke-interface {v12, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/widget/TextView;

    .line 149
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    aget v3, v1, v11

    aget v14, v0, v5

    invoke-direct {v13, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v13, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    check-cast v12, Landroid/view/View;

    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v11, v11, 0x1

    const/4 v3, 0x1

    const/4 v14, 0x0

    goto :goto_c

    .line 152
    :cond_e
    check-cast v7, Landroid/view/View;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    aget v11, v0, v5

    invoke-direct {v3, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v5, 0x1

    const/4 v3, 0x1

    const/4 v14, 0x0

    goto :goto_b

    .line 155
    :cond_f
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, v8}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 156
    invoke-virtual {v0, v3}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    const/4 v4, 0x1

    .line 157
    invoke-virtual {v0, v4}, Landroid/widget/HorizontalScrollView;->setOverScrollMode(I)V

    .line 158
    invoke-virtual {v0, v4}, Landroid/widget/HorizontalScrollView;->setLayoutDirection(I)V

    .line 159
    check-cast v2, Landroid/view/View;

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v6, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x40800000    # 4.0f

    .line 160
    invoke-static {v8, v2}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v8, v2}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v3, v4, v3, v2}, Landroid/widget/HorizontalScrollView;->setPadding(IIII)V

    .line 162
    invoke-static {v1}, Lkotlin/collections/ArraysKt;->sum([I)I

    move-result v1

    .line 163
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 164
    invoke-static {v1, v9}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/high16 v3, 0x42f00000    # 120.0f

    invoke-static {v8, v3}, Lcom/cloverchat/app/MsgBodyKt;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    .line 163
    invoke-direct {v2, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    check-cast v0, Landroid/view/View;

    return-object v0

    .line 111
    :cond_10
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method private static final tableCell(Landroid/content/Context;Ljava/lang/String;ZIIIII)Landroid/widget/TextView;
    .locals 1

    .line 180
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    .line 181
    invoke-static {p1, p3, p4, p0}, Lcom/cloverchat/app/UiKt;->formatMessage(Ljava/lang/String;IIZ)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    move p3, p5

    .line 182
    :goto_0
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p2, :cond_1

    const/high16 p0, 0x41480000    # 12.5f

    goto :goto_1

    :cond_1
    const/high16 p0, 0x41500000    # 13.0f

    .line 183
    :goto_1
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p0, 0x1

    if-eqz p2, :cond_2

    const/4 p1, 0x0

    .line 184
    invoke-static {v0, p0}, Lcom/cloverchat/app/Faces;->style(Landroid/widget/TextView;I)V

    :cond_2
    const/4 p1, 0x4

    .line 185
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextDirection(I)V

    const/4 p1, 0x5

    .line 186
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextAlignment(I)V

    const p1, 0x800033

    .line 187
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 188
    invoke-virtual {v0, p6, p7, p6, p7}, Landroid/widget/TextView;->setPadding(IIII)V

    const p1, 0x3f8f5c29    # 1.12f

    const/4 p3, 0x0

    .line 189
    invoke-virtual {v0, p3, p1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 190
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 191
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 192
    invoke-virtual {p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/16 p3, 0xe8

    const/16 p4, 0xe2

    const/16 p5, 0x3a

    const/16 p6, 0xcd

    .line 193
    invoke-static {p5, p6, p3, p4}, Landroid/graphics/Color;->argb(IIII)I

    move-result p3

    invoke-virtual {p1, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    if-eqz p2, :cond_3

    const/16 p0, 0xcf

    const/16 p2, 0x79

    const/16 p3, 0x22

    const/16 p4, 0x18

    .line 194
    invoke-static {p3, p4, p0, p2}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 195
    :cond_3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private static final ytVideoId(Ljava/lang/String;)Ljava/lang/String;
    .locals 15

    const/4 v0, 0x0

    .line 203
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 204
    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0

    const-string v2, "getHost(...)"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "www."

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {p0, v2}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "m."

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {p0, v2}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 205
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const v3, -0x287e89ef

    const-string v4, "getPath(...)"

    const/4 v5, 0x2

    const/16 v6, 0x2f

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eq v2, v3, :cond_6

    const v3, -0x4a6b3ca

    if-eq v2, v3, :cond_1

    const v3, 0xb76e1ed

    if-eq v2, v3, :cond_0

    goto/16 :goto_2

    :cond_0
    :try_start_1
    const-string v2, "music.youtube.com"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_2

    :cond_1
    const-string v2, "youtube.com"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_2

    .line 208
    :cond_2
    invoke-virtual {v1}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_3

    const-string p0, ""

    .line 209
    :cond_3
    new-instance v2, Lkotlin/text/Regex;

    const-string v3, "(?:^|&)v=([A-Za-z0-9_-]{6,})"

    invoke-direct {v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {v2, p0, v7, v5, v0}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-interface {p0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-interface {p0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_4
    move-object p0, v0

    :goto_0
    if-nez p0, :cond_5

    .line 211
    invoke-virtual {v1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v1, v8, [C

    aput-char v6, v1, v7

    invoke-static {p0, v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p0

    move-object v9, p0

    check-cast v9, Ljava/lang/CharSequence;

    new-array v10, v8, [Ljava/lang/String;

    const-string p0, "/"

    aput-object p0, v10, v7

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x6

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 212
    move-object v1, p0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v8

    if-eqz v1, :cond_9

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "shorts"

    aput-object v2, v1, v7

    const-string v2, "embed"

    aput-object v2, v1, v8

    const-string v2, "live"

    aput-object v2, v1, v5

    const-string v2, "v"

    const/4 v3, 0x3

    aput-object v2, v1, v3

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-static {p0, v8}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    :cond_5
    :goto_1
    move-object v0, p0

    goto :goto_2

    :cond_6
    const-string v2, "youtu.be"

    .line 205
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_2

    .line 206
    :cond_7
    invoke-virtual {v1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v1, v8, [C

    aput-char v6, v1, v7

    invoke-static {p0, v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v6, v0, v5, v0}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-lez v1, :cond_8

    const/4 v7, 0x1

    :cond_8
    if-eqz v7, :cond_9

    goto :goto_1

    :catch_0
    :cond_9
    :goto_2
    return-object v0
.end method
