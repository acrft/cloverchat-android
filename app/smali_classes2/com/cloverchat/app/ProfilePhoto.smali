.class public final Lcom/cloverchat/app/ProfilePhoto;
.super Ljava/lang/Object;
.source "ProfilePhoto.java"


# static fields
.field private static final AUTHORITY:Ljava/lang/String; = "com.cloverchat.app.fileprovider"

.field private static final PICK_IMAGES:Ljava/lang/String; = "android.provider.action.PICK_IMAGES"

.field public static final REQ_AVATAR:I = 0xbb9

.field private static live:Lcom/cloverchat/app/ProfilePhoto;

.field private static volatile pendingCapture:Landroid/net/Uri;


# instance fields
.field private final act:Landroid/app/Activity;

.field private finished:Z

.field private final root:Landroid/widget/FrameLayout;

.field private sheet:Landroid/widget/FrameLayout;


# direct methods
.method private constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    .line 38
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cloverchat/app/ProfilePhoto;->root:Landroid/widget/FrameLayout;

    return-void
.end method

.method static synthetic access$0(Lcom/cloverchat/app/ProfilePhoto;)Landroid/app/Activity;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$1(Lcom/cloverchat/app/ProfilePhoto;F)I
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$2(Lcom/cloverchat/app/ProfilePhoto;)V
    .locals 0

    .line 240
    invoke-direct {p0}, Lcom/cloverchat/app/ProfilePhoto;->hideSheet()V

    return-void
.end method

.method static synthetic access$3(Lcom/cloverchat/app/ProfilePhoto;)V
    .locals 0

    .line 259
    invoke-direct {p0}, Lcom/cloverchat/app/ProfilePhoto;->takePhoto()V

    return-void
.end method

.method static synthetic access$4(Lcom/cloverchat/app/ProfilePhoto;)V
    .locals 0

    .line 278
    invoke-direct {p0}, Lcom/cloverchat/app/ProfilePhoto;->pickPhoto()V

    return-void
.end method

.method private attach()V
    .locals 4

    .line 160
    iget-object v0, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    .line 162
    iget-object v0, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 164
    :cond_0
    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->root:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    .line 165
    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 164
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static back()Z
    .locals 1

    .line 316
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/ProfilePhoto;->live:Lcom/cloverchat/app/ProfilePhoto;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/cloverchat/app/ProfilePhoto;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 317
    sget-object v0, Lcom/cloverchat/app/ProfilePhoto;->live:Lcom/cloverchat/app/ProfilePhoto;

    invoke-virtual {v0}, Lcom/cloverchat/app/ProfilePhoto;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    return v0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private build()V
    .locals 13

    const-string v0, ""

    .line 61
    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 62
    iget-object v2, p0, Lcom/cloverchat/app/ProfilePhoto;->root:Landroid/widget/FrameLayout;

    const v3, -0xf2e6ea

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 63
    iget-object v2, p0, Lcom/cloverchat/app/ProfilePhoto;->root:Landroid/widget/FrameLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setLayoutDirection(I)V

    .line 64
    iget-object v2, p0, Lcom/cloverchat/app/ProfilePhoto;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 67
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 68
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x42600000    # 56.0f

    .line 69
    invoke-direct {p0, v5}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v6

    const/16 v7, 0x30

    const/4 v8, -0x1

    .line 68
    invoke-direct {v4, v8, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 70
    iget-object v6, p0, Lcom/cloverchat/app/ProfilePhoto;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v6, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "\u2039"

    const/high16 v6, 0x42080000    # 34.0f

    .line 72
    invoke-direct {p0, v4, v6}, Lcom/cloverchat/app/ProfilePhoto;->glyph(Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v4

    const/16 v6, 0x11

    .line 73
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 74
    new-instance v7, Lcom/cloverchat/app/ProfilePhoto$1;

    invoke-direct {v7, p0}, Lcom/cloverchat/app/ProfilePhoto$1;-><init>(Lcom/cloverchat/app/ProfilePhoto;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v9, 0x42400000    # 48.0f

    invoke-direct {p0, v9}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v10

    invoke-direct {p0, v9}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v11

    const v12, 0x800013

    invoke-direct {v7, v10, v11, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v4, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    new-instance v4, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-direct {v4, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "\u0635\u0648\u0631\u0629 \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0634\u062e\u0635\u064a"

    .line 82
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41880000    # 17.0f

    .line 83
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 84
    iget-object v7, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-static {v7, v3}, Lcom/cloverchat/app/Faces;->face(Landroid/content/Context;Z)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v3, -0x120a0c

    .line 85
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 86
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 87
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 88
    invoke-direct {p0, v5}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v5

    invoke-direct {v3, v8, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 87
    invoke-virtual {v2, v4, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "\u270e"

    const/high16 v4, 0x41b00000    # 22.0f

    .line 91
    invoke-direct {p0, v3, v4}, Lcom/cloverchat/app/ProfilePhoto;->glyph(Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v3

    .line 92
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 93
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 94
    new-instance v4, Lcom/cloverchat/app/ProfilePhoto$2;

    invoke-direct {v4, p0}, Lcom/cloverchat/app/ProfilePhoto$2;-><init>(Lcom/cloverchat/app/ProfilePhoto;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v9}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v5

    invoke-direct {p0, v9}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v7

    const v8, 0x800015

    invoke-direct {v4, v5, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v5, 0x41000000    # 8.0f

    .line 104
    invoke-direct {p0, v5}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 105
    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    invoke-direct {p0, v9}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v2

    sub-int/2addr v1, v2

    const/high16 v2, 0x43b40000    # 360.0f

    invoke-direct {p0, v2}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 109
    new-instance v2, Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 111
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/high16 v3, 0x41900000    # 18.0f

    .line 112
    invoke-direct {p0, v3}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v4

    int-to-float v4, v4

    const v5, -0xe9dbe1

    invoke-static {v5, v4}, Lcom/cloverchat/app/ProfilePhoto;->round(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 113
    invoke-direct {p0, v3}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v5, v3}, Lcom/cloverchat/app/ProfilePhoto;->round(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    .line 114
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 115
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 116
    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    iget-object v3, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-virtual {v1, v3}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 123
    :cond_0
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->profile()Lorg/json/JSONObject;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_1

    const-string v3, "photo"

    .line 125
    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 126
    sget-object v3, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    invoke-virtual {v3, v1}, Lcom/cloverchat/app/Users;->displayName(Lorg/json/JSONObject;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    :catchall_0
    :cond_1
    :try_start_1
    invoke-static {v2, v0}, Lcom/cloverchat/app/FullPhoto;->load(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 132
    new-instance v0, Lcom/cloverchat/app/ProfilePhoto$3;

    invoke-direct {v0, p0, v2}, Lcom/cloverchat/app/ProfilePhoto$3;-><init>(Lcom/cloverchat/app/ProfilePhoto;Landroid/widget/ImageView;)V

    const-wide/16 v3, 0x4b0

    invoke-virtual {v2, v0, v3, v4}, Landroid/widget/ImageView;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method private classic()Landroid/content/Intent;
    .locals 2

    .line 298
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "image/*"

    .line 299
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.category.OPENABLE"

    .line 300
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private glyph(Ljava/lang/String;F)Landroid/widget/TextView;
    .locals 2

    .line 152
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 153
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 154
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const p1, -0x120a0c

    .line 155
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object v0
.end method

.method private hideSheet()V
    .locals 2

    .line 241
    iget-object v0, p0, Lcom/cloverchat/app/ProfilePhoto;->sheet:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 242
    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 243
    iput-object v0, p0, Lcom/cloverchat/app/ProfilePhoto;->sheet:Landroid/widget/FrameLayout;

    :cond_0
    return-void
.end method

.method public static open(Landroid/app/Activity;)Lcom/cloverchat/app/ProfilePhoto;
    .locals 1

    .line 42
    new-instance v0, Lcom/cloverchat/app/ProfilePhoto;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/ProfilePhoto;-><init>(Landroid/app/Activity;)V

    .line 43
    invoke-direct {v0}, Lcom/cloverchat/app/ProfilePhoto;->build()V

    .line 44
    invoke-direct {v0}, Lcom/cloverchat/app/ProfilePhoto;->attach()V

    .line 45
    sput-object v0, Lcom/cloverchat/app/ProfilePhoto;->live:Lcom/cloverchat/app/ProfilePhoto;

    return-object v0
.end method

.method public static pendingCapture()Landroid/net/Uri;
    .locals 1

    .line 326
    sget-object v0, Lcom/cloverchat/app/ProfilePhoto;->pendingCapture:Landroid/net/Uri;

    return-object v0
.end method

.method private pickPhoto()V
    .locals 3

    .line 280
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 281
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.provider.action.PICK_IMAGES"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "image/*"

    .line 282
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 283
    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    if-nez v1, :cond_1

    .line 284
    invoke-direct {p0}, Lcom/cloverchat/app/ProfilePhoto;->classic()Landroid/content/Intent;

    move-result-object v0

    goto :goto_0

    .line 287
    :cond_0
    invoke-direct {p0}, Lcom/cloverchat/app/ProfilePhoto;->classic()Landroid/content/Intent;

    move-result-object v0

    .line 289
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/cloverchat/app/ProfilePhoto;->hideSheet()V

    .line 290
    invoke-virtual {p0}, Lcom/cloverchat/app/ProfilePhoto;->close()V

    .line 292
    :try_start_0
    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    const/16 v2, 0xbb9

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static round(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 54
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 55
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 56
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private row(Ljava/lang/String;Z)Landroid/view/View;
    .locals 6

    .line 216
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 217
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 218
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 219
    invoke-direct {p0, v2}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const v3, -0xe1d1d8

    invoke-static {v3, v2}, Lcom/cloverchat/app/ProfilePhoto;->round(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 220
    invoke-direct {p0, v2}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v1, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v3, 0x1

    .line 221
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 222
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 223
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 225
    iget-object p1, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-static {p1, v3}, Lcom/cloverchat/app/Faces;->face(Landroid/content/Context;Z)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const p1, -0x120a0c

    .line 226
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 227
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    new-instance p1, Lcom/cloverchat/app/ProfilePhoto$5;

    invoke-direct {p1, p0, p2}, Lcom/cloverchat/app/ProfilePhoto$5;-><init>(Lcom/cloverchat/app/ProfilePhoto;Z)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private rowLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 209
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42600000    # 56.0f

    .line 210
    invoke-direct {p0, v1}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v1

    const/4 v2, -0x1

    .line 209
    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 211
    invoke-direct {p0, v1}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method private showSheet()V
    .locals 10

    .line 170
    iget-object v0, p0, Lcom/cloverchat/app/ProfilePhoto;->sheet:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    .line 173
    :cond_0
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cloverchat/app/ProfilePhoto;->sheet:Landroid/widget/FrameLayout;

    .line 174
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0xe9dbe1

    .line 175
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 176
    invoke-direct {p0, v1}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const/16 v2, 0x8

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v1, v2, v3

    const/4 v4, 0x1

    aput v1, v2, v4

    const/4 v5, 0x2

    aput v1, v2, v5

    const/4 v5, 0x3

    aput v1, v2, v5

    const/4 v1, 0x4

    const/4 v5, 0x0

    aput v5, v2, v1

    const/4 v1, 0x5

    aput v5, v2, v1

    const/4 v1, 0x6

    aput v5, v2, v1

    const/4 v1, 0x7

    aput v5, v2, v1

    .line 177
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 178
    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->sheet:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 179
    iget-object v0, p0, Lcom/cloverchat/app/ProfilePhoto;->sheet:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 180
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x50

    const/4 v2, -0x1

    const/4 v5, -0x2

    invoke-direct {v0, v2, v5, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 182
    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->root:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/cloverchat/app/ProfilePhoto;->sheet:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v6, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 185
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 186
    invoke-direct {p0, v1}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {p0, v7}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v7

    invoke-direct {p0, v1}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v8

    invoke-direct {p0, v1}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v1

    invoke-virtual {v0, v6, v7, v8, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 187
    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->sheet:Landroid/widget/FrameLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 188
    invoke-direct {v6, v2, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 187
    invoke-virtual {v1, v0, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-direct {v1, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 191
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42100000    # 36.0f

    invoke-direct {p0, v6}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v7

    invoke-direct {v5, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    new-instance v2, Landroid/view/View;

    iget-object v5, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v5, 0x40000000    # 2.0f

    .line 193
    invoke-direct {p0, v5}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v5

    int-to-float v5, v5

    const v7, 0x66c5d8d6

    invoke-static {v7, v5}, Lcom/cloverchat/app/ProfilePhoto;->round(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 194
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v6}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v7

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {p0, v8}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v8

    const/16 v9, 0x11

    invoke-direct {v5, v7, v8, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "\u00d7"

    const/high16 v5, 0x41c00000    # 24.0f

    .line 195
    invoke-direct {p0, v2, v5}, Lcom/cloverchat/app/ProfilePhoto;->glyph(Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v2

    .line 196
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 197
    new-instance v5, Lcom/cloverchat/app/ProfilePhoto$4;

    invoke-direct {v5, p0}, Lcom/cloverchat/app/ProfilePhoto$4;-><init>(Lcom/cloverchat/app/ProfilePhoto;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 202
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v7, 0x42200000    # 40.0f

    invoke-direct {p0, v7}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v7

    invoke-direct {p0, v6}, Lcom/cloverchat/app/ProfilePhoto;->dp(F)I

    move-result v6

    const v8, 0x800015

    invoke-direct {v5, v7, v6, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "\u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    .line 204
    invoke-direct {p0, v1, v4}, Lcom/cloverchat/app/ProfilePhoto;->row(Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0}, Lcom/cloverchat/app/ProfilePhoto;->rowLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "\u0627\u0644\u0645\u0639\u0631\u0636"

    .line 205
    invoke-direct {p0, v1, v3}, Lcom/cloverchat/app/ProfilePhoto;->row(Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0}, Lcom/cloverchat/app/ProfilePhoto;->rowLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private takePhoto()V
    .locals 6

    .line 261
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 262
    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 265
    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "avatar_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ".jpg"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 266
    iget-object v2, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    const-string v3, "com.cloverchat.app.fileprovider"

    invoke-static {v2, v3, v1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "output"

    .line 267
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v2, 0x3

    .line 268
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 269
    sput-object v1, Lcom/cloverchat/app/ProfilePhoto;->pendingCapture:Landroid/net/Uri;

    .line 270
    invoke-direct {p0}, Lcom/cloverchat/app/ProfilePhoto;->hideSheet()V

    .line 271
    invoke-virtual {p0}, Lcom/cloverchat/app/ProfilePhoto;->close()V

    .line 272
    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->act:Landroid/app/Activity;

    const/16 v2, 0xbb9

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 274
    sput-object v0, Lcom/cloverchat/app/ProfilePhoto;->pendingCapture:Landroid/net/Uri;

    :goto_0
    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    const/4 v0, 0x1

    .line 248
    iput-boolean v0, p0, Lcom/cloverchat/app/ProfilePhoto;->finished:Z

    .line 249
    sget-object v0, Lcom/cloverchat/app/ProfilePhoto;->live:Lcom/cloverchat/app/ProfilePhoto;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    .line 250
    sput-object v0, Lcom/cloverchat/app/ProfilePhoto;->live:Lcom/cloverchat/app/ProfilePhoto;

    .line 253
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/ProfilePhoto;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public isOpen()Z
    .locals 1

    .line 309
    iget-boolean v0, p0, Lcom/cloverchat/app/ProfilePhoto;->finished:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public rootView()Landroid/view/View;
    .locals 1

    .line 305
    iget-object v0, p0, Lcom/cloverchat/app/ProfilePhoto;->root:Landroid/widget/FrameLayout;

    return-object v0
.end method
