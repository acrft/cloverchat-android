.class public final Lcom/cloverchat/app/ProfileFace;
.super Ljava/lang/Object;
.source "ProfileFace.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/app/Activity;)V
    .locals 16

    move-object/from16 v5, p0

    :try_start_0
    const-string v0, "changePhoto"

    .line 61
    invoke-static {v5, v0}, Lcom/cloverchat/app/ProfileFace;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    const-string v0, "btnSave"

    .line 62
    invoke-static {v5, v0}, Lcom/cloverchat/app/ProfileFace;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const-string v1, "btnClose"

    .line 63
    invoke-static {v5, v1}, Lcom/cloverchat/app/ProfileFace;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    const-string v2, "pName"

    .line 64
    invoke-static {v5, v2}, Lcom/cloverchat/app/ProfileFace;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    const-string v3, "pBio"

    .line 65
    invoke-static {v5, v3}, Lcom/cloverchat/app/ProfileFace;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    const-string v4, "pUserIn"

    .line 66
    invoke-static {v5, v4}, Lcom/cloverchat/app/ProfileFace;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    if-nez v2, :cond_0

    return-void

    :cond_0
    const v6, 0x1020002

    .line 70
    invoke-virtual {v5, v6}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup;

    .line 72
    new-instance v7, Landroid/widget/FrameLayout;

    invoke-direct {v7, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v8, -0xf2e6ea

    .line 73
    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v9, 0x1

    .line 74
    invoke-virtual {v7, v9}, Landroid/widget/FrameLayout;->setLayoutDirection(I)V

    .line 75
    invoke-virtual {v7, v9}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 76
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x1

    .line 77
    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 76
    invoke-virtual {v6, v7, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 81
    invoke-virtual {v6, v9}, Landroid/widget/FrameLayout;->setLayoutDirection(I)V

    .line 82
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v12, 0x42600000    # 56.0f

    .line 83
    invoke-static {v7, v12}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v13

    const/16 v14, 0x30

    invoke-direct {v10, v11, v13, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 82
    invoke-virtual {v7, v6, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v10, "ic_back"

    const v13, -0x120a0c

    .line 85
    invoke-static {v5, v10, v13, v14}, Lcom/cloverchat/app/ProfileFace;->icon(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/ImageView;

    move-result-object v10

    .line 86
    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x42400000    # 48.0f

    invoke-static {v7, v8}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v14

    invoke-static {v7, v8}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v11

    const v8, 0x800013

    invoke-direct {v15, v14, v11, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v8, 0x40800000    # 4.0f

    .line 88
    invoke-static {v7, v8}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v11

    iput v11, v15, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 89
    invoke-virtual {v6, v10, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    new-instance v11, Lcom/cloverchat/app/ProfileFace$1;

    invoke-direct {v11, v1, v5}, Lcom/cloverchat/app/ProfileFace$1;-><init>(Landroid/view/View;Landroid/app/Activity;)V

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v10, "\u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0634\u062e\u0635\u064a"

    .line 101
    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x41880000    # 17.0f

    .line 102
    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 103
    invoke-static {v5, v9}, Lcom/cloverchat/app/Faces;->face(Landroid/content/Context;Z)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 104
    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v10, 0x11

    .line 105
    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 106
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    .line 107
    invoke-static {v7, v12}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v13

    const/4 v14, -0x1

    invoke-direct {v11, v14, v13, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 106
    invoke-virtual {v6, v1, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "ic_check"

    const v10, -0xaa1663

    const/16 v11, 0x30

    .line 109
    invoke-static {v5, v1, v10, v11}, Lcom/cloverchat/app/ProfileFace;->icon(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/ImageView;

    move-result-object v1

    .line 110
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v13, 0x42400000    # 48.0f

    invoke-static {v7, v13}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v14

    invoke-static {v7, v13}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v13

    const v15, 0x800015

    invoke-direct {v11, v14, v13, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 112
    invoke-static {v7, v8}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v8

    iput v8, v11, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 113
    invoke-virtual {v6, v1, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v6, Lcom/cloverchat/app/ProfileFace$2;

    invoke-direct {v6, v0}, Lcom/cloverchat/app/ProfileFace$2;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v5}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 124
    invoke-virtual {v0, v9}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 125
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v1, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 127
    invoke-static {v7, v12}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v6

    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 128
    invoke-virtual {v7, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 131
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 132
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    const/high16 v6, 0x41a00000    # 20.0f

    .line 133
    invoke-static {v7, v6}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v8

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v7, v11}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v12

    invoke-static {v7, v6}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v6

    const/high16 v13, 0x41c00000    # 24.0f

    invoke-static {v7, v13}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v13

    invoke-virtual {v1, v8, v12, v6, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 134
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x2

    const/4 v12, -0x1

    .line 135
    invoke-direct {v6, v12, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 134
    invoke-virtual {v0, v1, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 139
    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->setLayoutDirection(I)V

    .line 140
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42f00000    # 120.0f

    invoke-static {v7, v12}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v13

    invoke-static {v7, v12}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v12

    invoke-direct {v8, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 141
    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 142
    invoke-static {v7, v11}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v11

    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 143
    invoke-virtual {v1, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 146
    sget-object v11, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v11, -0xe9dbe1

    .line 147
    invoke-static {v11}, Lcom/cloverchat/app/ProfileFace;->oval(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 149
    :try_start_1
    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setClipToOutline(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 152
    :catchall_0
    :try_start_2
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x1

    .line 153
    invoke-direct {v11, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 152
    invoke-virtual {v0, v8, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const-string v12, "ic_person_line"

    .line 156
    invoke-static {v5, v12}, Lcom/cloverchat/app/ProfileFace;->drawable(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v12

    if-eqz v12, :cond_1

    .line 158
    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    const v12, -0xf2e6ea

    .line 160
    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 161
    sget-object v12, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/high16 v12, 0x42080000    # 34.0f

    .line 162
    invoke-static {v8, v12}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v13

    invoke-static {v8, v12}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v14

    invoke-static {v8, v12}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v15

    invoke-static {v8, v12}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v12

    invoke-virtual {v11, v13, v14, v15, v12}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 163
    invoke-static {v10}, Lcom/cloverchat/app/ProfileFace;->oval(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v10, 0x8

    .line 164
    invoke-virtual {v11, v10}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 165
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x1

    .line 166
    invoke-direct {v10, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 165
    invoke-virtual {v0, v11, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v10, ""
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 169
    :try_start_3
    instance-of v12, v2, Landroid/widget/EditText;

    if-eqz v12, :cond_2

    .line 170
    move-object v12, v2

    check-cast v12, Landroid/widget/EditText;

    invoke-virtual {v12}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 174
    :catchall_1
    :cond_2
    :try_start_4
    invoke-static {v5, v8, v11, v10}, Lcom/cloverchat/app/ProfileFace;->loadPhoto(Landroid/app/Activity;Landroid/widget/ImageView;Landroid/widget/ImageView;Ljava/lang/String;)V

    const/4 v10, 0x0

    .line 176
    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    invoke-virtual {v8, v6}, Landroid/widget/ImageView;->setClickable(Z)V

    const/high16 v6, 0x42200000    # 40.0f

    .line 180
    invoke-static {v7, v6}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v6

    const-string v8, "ic_camera"

    const/16 v10, 0x1a

    const/4 v11, -0x1

    .line 181
    invoke-static {v5, v8, v11, v10}, Lcom/cloverchat/app/ProfileFace;->icon(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/ImageView;

    move-result-object v8

    const v10, -0xc91662

    .line 182
    invoke-static {v10}, Lcom/cloverchat/app/ProfileFace;->oval(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 183
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const v11, 0x800055

    invoke-direct {v10, v6, v6, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 185
    invoke-virtual {v0, v8, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    new-instance v0, Lcom/cloverchat/app/ProfileFace$3;

    invoke-direct {v0, v5}, Lcom/cloverchat/app/ProfileFace$3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v8, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v0, "\u0627\u0644\u0627\u0633\u0645"

    .line 195
    invoke-static {v5, v1, v0, v2}, Lcom/cloverchat/app/ProfileFace;->row(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;)V

    const-string v0, "\u0646\u0628\u0630\u0629 \u0639\u0646\u0643"

    .line 196
    invoke-static {v5, v1, v0, v3}, Lcom/cloverchat/app/ProfileFace;->row(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;)V

    const-string v0, "\u0627\u0633\u0645 \u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645"

    .line 197
    invoke-static {v5, v1, v0, v4}, Lcom/cloverchat/app/ProfileFace;->row(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;)V

    const-string v0, "pAv"

    .line 200
    invoke-static {v5, v0}, Lcom/cloverchat/app/ProfileFace;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 202
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    :goto_0
    if-eqz v0, :cond_4

    .line 203
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/FrameLayout;

    if-eqz v1, :cond_3

    goto :goto_1

    .line 204
    :cond_3
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_4
    :goto_1
    if-eqz v0, :cond_5

    const/4 v1, 0x4

    .line 207
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 212
    :cond_5
    invoke-virtual {v7, v9}, Landroid/widget/FrameLayout;->setFocusableInTouchMode(Z)V

    .line 213
    invoke-virtual {v7}, Landroid/widget/FrameLayout;->requestFocus()Z

    .line 217
    new-instance v6, Lcom/cloverchat/app/ProfileFace$4;

    move-object v0, v6

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v7

    move-object/from16 v5, p0

    invoke-direct/range {v0 .. v5}, Lcom/cloverchat/app/ProfileFace$4;-><init>(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/app/Activity;)V

    invoke-virtual {v7, v6}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    return-void
.end method

.method private static dp(Landroid/view/View;F)I
    .locals 0

    .line 27
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static drawable(Landroid/app/Activity;Ljava/lang/String;)I
    .locals 2

    .line 36
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .locals 3

    .line 31
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 32
    :cond_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static icon(Landroid/app/Activity;Ljava/lang/String;II)Landroid/widget/ImageView;
    .locals 1

    .line 47
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 48
    invoke-static {p0, p1}, Lcom/cloverchat/app/ProfileFace;->drawable(Landroid/app/Activity;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_0

    .line 50
    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 52
    :cond_0
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 53
    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    add-int/lit8 p3, p3, -0x18

    int-to-float p0, p3

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p0, p1

    .line 54
    invoke-static {v0, p0}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result p0

    .line 55
    invoke-virtual {v0, p0, p0, p0, p0}, Landroid/widget/ImageView;->setPadding(IIII)V

    return-object v0
.end method

.method private static loadPhoto(Landroid/app/Activity;Landroid/widget/ImageView;Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 3

    const-string v0, ""

    .line 249
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v1, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 250
    :cond_0
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->profile()Lorg/json/JSONObject;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    const-string v1, "photo"

    .line 252
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 253
    :try_start_1
    sget-object v2, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    invoke-virtual {v2, p0}, Lcom/cloverchat/app/Users;->displayName(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :cond_1
    move-object p0, v0

    goto :goto_2

    :catchall_0
    move-object v1, v0

    :catchall_1
    :goto_1
    move-object p0, v0

    move-object v0, v1

    .line 257
    :goto_2
    :try_start_2
    invoke-static {p1, v0, p0}, Lcom/cloverchat/app/AvatarFill;->apply(Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_3

    :cond_2
    move-object p3, p0

    :goto_3
    if-nez p3, :cond_3

    goto :goto_4

    .line 259
    :cond_3
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 260
    :goto_4
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const/16 p3, 0x8

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 262
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 263
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_5

    .line 265
    :cond_4
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 266
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    :goto_5
    return-void
.end method

.method private static oval(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 40
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x1

    .line 41
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 42
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-object v0
.end method

.method private static row(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View;)V
    .locals 9

    if-nez p3, :cond_0

    return-void

    .line 277
    :cond_0
    :try_start_0
    invoke-virtual {p3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 279
    invoke-virtual {v0, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    const/4 v0, 0x0

    .line 281
    invoke-virtual {p3, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 282
    instance-of v0, p3, Landroid/widget/EditText;

    const/16 v1, 0x10

    const v2, -0x817074

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_3

    .line 283
    move-object v0, p3

    check-cast v0, Landroid/widget/EditText;

    const v5, -0x120a0c

    .line 284
    invoke-virtual {v0, v5}, Landroid/widget/EditText;->setTextColor(I)V

    .line 285
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/high16 v5, 0x41800000    # 16.0f

    .line 286
    invoke-virtual {v0, v5}, Landroid/widget/EditText;->setTextSize(F)V

    .line 287
    invoke-static {p0, v4}, Lcom/cloverchat/app/Faces;->face(Landroid/content/Context;Z)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 288
    invoke-virtual {v0, v4, v4, v4, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 289
    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 291
    invoke-virtual {v0}, Landroid/widget/EditText;->getMinLines()I

    move-result v5

    if-le v5, v3, :cond_2

    const/16 v5, 0x30

    goto :goto_0

    :cond_2
    const/16 v5, 0x10

    :goto_0
    or-int/lit8 v5, v5, 0x5

    .line 292
    invoke-virtual {v0, v5}, Landroid/widget/EditText;->setGravity(I)V

    .line 293
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setTextAlignment(I)V

    .line 295
    :cond_3
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 296
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 297
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    const/high16 v5, 0x41400000    # 12.0f

    .line 298
    invoke-static {p3, v5}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v6

    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {p3, v7}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v7

    invoke-virtual {v0, v4, v6, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 299
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, -0x1

    .line 300
    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 299
    invoke-virtual {p1, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 302
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 303
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 304
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 305
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 306
    invoke-static {p0, v4}, Lcom/cloverchat/app/Faces;->face(Landroid/content/Context;Z)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 307
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 309
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 310
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 311
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 312
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 313
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    .line 314
    invoke-direct {p2, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 313
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    .line 317
    invoke-direct {p2, v4, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 316
    invoke-virtual {p1, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 320
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const-string v1, "ic_edit"

    .line 321
    invoke-static {p0, v1}, Lcom/cloverchat/app/ProfileFace;->drawable(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_4

    .line 323
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_4
    const v1, -0x604d52

    .line 325
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setColorFilter(I)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 326
    invoke-static {p3, v1}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v2

    invoke-static {p3, v1}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v4

    invoke-static {p3, v1}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v5

    invoke-static {p3, v1}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v1

    invoke-virtual {p2, v2, v4, v5, v1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 327
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42200000    # 40.0f

    invoke-static {p3, v2}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v4

    invoke-static {p3, v2}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 328
    new-instance p1, Lcom/cloverchat/app/ProfileFace$5;

    invoke-direct {p1, p3}, Lcom/cloverchat/app/ProfileFace$5;-><init>(Landroid/view/View;)V

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 338
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const p0, 0x1fffffff

    .line 339
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 340
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const p2, 0x3f333333    # 0.7f

    .line 341
    invoke-static {p3, p2}, Lcom/cloverchat/app/ProfileFace;->dp(Landroid/view/View;F)I

    move-result p2

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 340
    invoke-direct {p0, v8, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 342
    invoke-virtual {v0, p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
