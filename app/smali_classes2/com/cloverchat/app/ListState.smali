.class public final Lcom/cloverchat/app/ListState;
.super Ljava/lang/Object;
.source "ListState.java"


# static fields
.field private static final SKEL_TAG:Ljava/lang/String; = "skel"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/app/Activity;)V
    .locals 6

    .line 141
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/Nav;->install(Landroid/app/Activity;)V

    .line 142
    invoke-static {p0}, Lcom/cloverchat/app/Fail;->drain(Landroid/app/Activity;)V

    const-string v0, "chats"

    .line 144
    invoke-static {p0, v0}, Lcom/cloverchat/app/ListState;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 145
    instance-of v1, v0, Ljava/util/LinkedHashMap;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 146
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 147
    :try_start_1
    move-object v1, v0

    check-cast v1, Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    .line 146
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0

    :cond_0
    const/4 v1, 0x0

    .line 150
    :goto_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v3, "emptyState"

    const-string v4, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 v3, 0x0

    if-nez v0, :cond_1

    move-object v0, v3

    goto :goto_1

    .line 151
    :cond_1
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    :goto_1
    const-string v4, "listChats"

    .line 152
    invoke-static {p0, v4}, Lcom/cloverchat/app/ListState;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 153
    instance-of v5, v4, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_2

    move-object v3, v4

    check-cast v3, Landroid/widget/LinearLayout;

    .line 155
    :cond_2
    invoke-static {v3}, Lcom/cloverchat/app/ListState;->realRows(Landroid/widget/LinearLayout;)I

    move-result v4

    const/16 v5, 0x8

    if-gtz v1, :cond_7

    if-lez v4, :cond_3

    goto :goto_3

    .line 167
    :cond_3
    invoke-static {p0}, Lcom/cloverchat/app/EmptyState;->done(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {p0}, Lcom/cloverchat/app/ListState;->spinner(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_4

    const/4 v1, 0x0

    goto :goto_2

    :cond_4
    const/4 v1, 0x1

    :goto_2
    if-eqz v1, :cond_6

    if-eqz v0, :cond_5

    .line 170
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 172
    :cond_5
    invoke-static {p0, v3}, Lcom/cloverchat/app/ListState;->skeleton(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    return-void

    .line 177
    :cond_6
    invoke-static {v3}, Lcom/cloverchat/app/ListState;->clearSkeleton(Landroid/widget/LinearLayout;)V

    if-eqz v0, :cond_9

    .line 179
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_4

    :cond_7
    :goto_3
    if-eqz v0, :cond_8

    .line 160
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 162
    :cond_8
    invoke-static {v3}, Lcom/cloverchat/app/ListState;->clearSkeleton(Landroid/widget/LinearLayout;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_9
    :goto_4
    return-void
.end method

.method private static block(Landroid/content/Context;IIII)Landroid/view/View;
    .locals 0

    .line 72
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 73
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 74
    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 75
    invoke-static {p0, p4}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p2, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 76
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method private static clearSkeleton(Landroid/widget/LinearLayout;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 30
    :cond_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-gez v0, :cond_1

    return-void

    .line 31
    :cond_1
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v2, "skel"

    .line 32
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 33
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    int-to-float p1, p1

    .line 68
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 59
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    .line 60
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 61
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static realRows(Landroid/widget/LinearLayout;)I
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 43
    :goto_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-lt v0, v2, :cond_1

    return v1

    .line 44
    :cond_1
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    const-string v3, "skel"

    .line 45
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    add-int/lit8 v1, v1, 0x1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private static skeleton(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_3

    .line 82
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-lez v2, :cond_0

    goto/16 :goto_1

    .line 85
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 86
    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    iget v4, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x43b40000    # 360.0f

    mul-float v4, v4, v5

    div-float/2addr v3, v4

    const v4, 0x3faccccd    # 1.35f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/16 v4, 0x41

    .line 87
    invoke-static {v0, v4}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v4

    .line 88
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v5

    if-gtz v5, :cond_1

    .line 90
    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    const/16 v5, 0x104

    invoke-static {v0, v5}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v5

    sub-int v5, v2, v5

    :cond_1
    const/4 v2, 0x1

    .line 92
    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v6

    div-int/2addr v5, v6

    add-int/2addr v5, v2

    const/16 v6, 0x8

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/16 v7, 0xe7

    .line 93
    invoke-static {v0, v7}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, v3

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/16 v8, 0xc9

    .line 94
    invoke-static {v0, v8}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v8

    int-to-float v8, v8

    mul-float v8, v8, v3

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/16 v9, 0x1b

    .line 95
    invoke-static {v0, v9}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v9

    int-to-float v9, v9

    mul-float v9, v9, v3

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    if-lt v10, v5, :cond_2

    return-void

    .line 98
    :cond_2
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const-string v12, "skel"

    .line 99
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 100
    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    .line 101
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 102
    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    const/16 v12, 0xa

    .line 103
    invoke-static {v0, v12}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-static {v0, v12}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-virtual {v11, v13, v9, v14, v9}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    const/16 v13, 0x15

    const/16 v14, 0x29

    const v15, -0xd3cecc

    .line 105
    invoke-static {v0, v14, v14, v15, v13}, Lcom/cloverchat/app/ListState;->block(Landroid/content/Context;IIII)Landroid/view/View;

    move-result-object v13

    .line 106
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v14}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v0, v14}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-direct {v9, v6, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 109
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v9, 0x5

    .line 110
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 111
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v13, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 113
    invoke-static {v0, v12}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v14

    iput v14, v13, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/4 v14, 0x4

    const/16 v9, 0xe

    .line 114
    invoke-static {v0, v7, v9, v15, v14}, Lcom/cloverchat/app/ListState;->block(Landroid/content/Context;IIII)Landroid/view/View;

    move-result-object v14

    .line 115
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v9}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-direct {v2, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v14, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x3

    .line 116
    invoke-static {v0, v8, v12, v15, v2}, Lcom/cloverchat/app/ListState;->block(Landroid/content/Context;IIII)Landroid/view/View;

    move-result-object v2

    .line 117
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v12}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-direct {v9, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v14, 0x8

    .line 118
    invoke-static {v0, v14}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v12

    iput v12, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 119
    invoke-virtual {v6, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    invoke-virtual {v11, v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 123
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    const/4 v13, 0x0

    invoke-direct {v6, v13, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 126
    invoke-virtual {v2, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x30

    .line 127
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v6, 0x12

    .line 128
    invoke-static {v0, v6}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v2, v13, v6, v13, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v6, 0x5

    const/16 v9, 0xa

    .line 129
    invoke-static {v0, v3, v9, v15, v6}, Lcom/cloverchat/app/ListState;->block(Landroid/content/Context;IIII)Landroid/view/View;

    move-result-object v6

    .line 130
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v9}, Lcom/cloverchat/app/ListState;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-direct {v15, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v15, -0x2

    .line 132
    invoke-direct {v6, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 131
    invoke-virtual {v11, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 135
    invoke-direct {v2, v9, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 134
    invoke-virtual {v1, v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v10, v10, 0x1

    const/4 v2, 0x1

    const/16 v6, 0x8

    const/4 v9, 0x0

    goto/16 :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method private static spinner(Landroid/app/Activity;)Z
    .locals 1

    const-string v0, "progress"

    .line 53
    invoke-static {p0, v0}, Lcom/cloverchat/app/ListState;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 54
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
