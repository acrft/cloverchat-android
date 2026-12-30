.class public final Lcom/cloverchat/app/Nav;
.super Ljava/lang/Object;
.source "Nav.java"


# static fields
.field private static final ACTIVE:I = -0xaa1663

.field private static final IDLE:I = -0x5e4b4a

.field private static volatile keepAliveOff:Z

.field private static volatile lastTotal:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dot(Landroid/app/Activity;Z)V
    .locals 3

    const-string v0, "navDot"

    :try_start_0
    const-string v1, "navSettingsIcon"

    .line 268
    invoke-static {p0, v1}, Lcom/cloverchat/app/Nav;->v(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 272
    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 273
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_1

    return-void

    .line 276
    :cond_1
    check-cast v1, Landroid/view/ViewGroup;

    .line 277
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-nez p1, :cond_3

    if-eqz v2, :cond_2

    const/16 p0, 0x8

    .line 280
    invoke-virtual {v2, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-void

    :cond_3
    if-nez v2, :cond_4

    .line 285
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 286
    invoke-virtual {v2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 287
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v0, 0x1

    .line 288
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v0, -0xaa1663

    .line 289
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 290
    invoke-virtual {v2, p1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 291
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x40e00000    # 7.0f

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 293
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0x35

    .line 294
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 295
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 p1, 0x3f800000    # 1.0f

    mul-float p0, p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 296
    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 297
    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 298
    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 299
    invoke-virtual {v1, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    const/4 p0, 0x0

    .line 301
    invoke-virtual {v2, p0}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static initial(Landroid/app/Activity;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    .line 117
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v1, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    .line 121
    :cond_0
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->profile()Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_1

    move-object v1, v0

    goto :goto_0

    :cond_1
    const-string v1, "name"

    .line 122
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 123
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3

    if-nez p0, :cond_2

    move-object v1, v0

    goto :goto_1

    :cond_2
    const-string v1, "username"

    .line 124
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    move-object v1, p0

    .line 126
    :cond_3
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    const/4 p0, 0x0

    .line 130
    :goto_2
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge p0, v2, :cond_6

    invoke-virtual {v1, p0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_3

    :cond_5
    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    .line 133
    :cond_6
    :goto_3
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge p0, v2, :cond_7

    invoke-virtual {v1, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_7
    return-object v0
.end method

.method public static install(Landroid/app/Activity;)V
    .locals 7

    if-eqz p0, :cond_6

    :try_start_0
    const-string v0, "bottomNav"

    .line 170
    invoke-static {p0, v0}, Lcom/cloverchat/app/Nav;->v(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_4

    :cond_0
    const-string v0, "tabChats"

    .line 173
    const-class v1, Lcom/cloverchat/app/ChatsActivity;

    invoke-static {p0, v0, v1}, Lcom/cloverchat/app/Nav;->wire(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Class;)V

    const-string v0, "tabContacts"

    .line 174
    const-class v1, Lcom/cloverchat/app/ContactsActivity;

    invoke-static {p0, v0, v1}, Lcom/cloverchat/app/Nav;->wire(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Class;)V

    const-string v0, "btnSettings"

    .line 175
    const-class v1, Lcom/cloverchat/app/SettingsActivity;

    invoke-static {p0, v0, v1}, Lcom/cloverchat/app/Nav;->wire(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Class;)V

    const-string v0, "navProfile"

    .line 176
    const-class v1, Lcom/cloverchat/app/ProfileActivity;

    invoke-static {p0, v0, v1}, Lcom/cloverchat/app/Nav;->wire(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Class;)V

    .line 177
    invoke-static {}, Lcom/cloverchat/app/Foreground;->touch()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x1

    .line 181
    :try_start_1
    sget-boolean v1, Lcom/cloverchat/app/Nav;->keepAliveOff:Z

    if-nez v1, :cond_1

    .line 182
    sput-boolean v0, Lcom/cloverchat/app/Nav;->keepAliveOff:Z

    const-string v1, "http.keepAlive"

    const-string v2, "false"

    .line 183
    invoke-static {v1, v2}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 187
    :catchall_0
    :cond_1
    :try_start_2
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->kick(Landroid/app/Activity;)V

    .line 188
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lcom/cloverchat/app/ChatsActivity;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 189
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v4, Lcom/cloverchat/app/ContactsActivity;

    if-ne v2, v4, :cond_3

    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    .line 190
    :goto_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-class v5, Lcom/cloverchat/app/SettingsActivity;

    if-ne v4, v5, :cond_4

    const/4 v4, 0x1

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    .line 191
    :goto_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-class v6, Lcom/cloverchat/app/ProfileActivity;

    if-ne v5, v6, :cond_5

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    .line 188
    :goto_3
    invoke-static {p0, v1, v2, v4, v0}, Lcom/cloverchat/app/Nav;->style(Landroid/app/Activity;ZZZZ)V

    .line 192
    invoke-static {p0}, Lcom/cloverchat/app/Nav;->refresh(Landroid/app/Activity;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_6
    :goto_4
    return-void
.end method

.method private static photo(Landroid/app/Activity;)Ljava/lang/String;
    .locals 9

    const-string v0, ""

    .line 225
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v1, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 229
    :cond_0
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->profile()Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_1

    move-object v1, v0

    goto :goto_0

    :cond_1
    const-string v2, "photo"

    .line 230
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_2

    .line 231
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    .line 232
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 239
    :catchall_0
    :cond_2
    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v1, 0x0

    if-eqz p0, :cond_6

    const/4 v2, 0x0

    .line 241
    :goto_1
    array-length v3, p0

    if-lt v2, v3, :cond_3

    goto :goto_2

    .line 242
    :cond_3
    aget-object v3, p0, v2

    .line 243
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "avatar_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-lez v8, :cond_5

    if-eqz v1, :cond_4

    .line 244
    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    cmp-long v8, v4, v6

    if-lez v8, :cond_5

    :cond_4
    move-object v1, v3

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    :goto_2
    if-eqz v1, :cond_7

    .line 250
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    :catchall_1
    :cond_7
    return-object v0
.end method

.method public static refresh(Landroid/app/Activity;)V
    .locals 3

    if-eqz p0, :cond_5

    :try_start_0
    const-string v0, "bottomNav"

    .line 199
    invoke-static {p0, v0}, Lcom/cloverchat/app/Nav;->v(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const-string v0, "navBadge"

    .line 202
    invoke-static {p0, v0}, Lcom/cloverchat/app/Nav;->v(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 203
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_3

    .line 204
    check-cast v0, Landroid/widget/TextView;

    .line 205
    invoke-static {p0}, Lcom/cloverchat/app/Nav;->unreadTotal(Landroid/app/Activity;)I

    move-result v1

    if-lez v1, :cond_2

    const/16 v2, 0x63

    if-le v1, v2, :cond_1

    const-string v1, "99+"

    goto :goto_0

    .line 207
    :cond_1
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    .line 208
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    :cond_2
    const/16 v1, 0x8

    .line 210
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_3
    :goto_1
    const-string v0, "navAvatar"

    .line 213
    invoke-static {p0, v0}, Lcom/cloverchat/app/Nav;->v(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 214
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_4

    .line 215
    check-cast v0, Landroid/widget/TextView;

    invoke-static {p0}, Lcom/cloverchat/app/Nav;->photo(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/cloverchat/app/Nav;->initial(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/cloverchat/app/NavAvatar;->fill(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    :cond_4
    invoke-static {p0}, Lcom/cloverchat/app/Nav;->updNew(Landroid/app/Activity;)Z

    move-result v0

    invoke-static {p0, v0}, Lcom/cloverchat/app/Nav;->dot(Landroid/app/Activity;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_5
    :goto_2
    return-void
.end method

.method private static style(Landroid/app/Activity;ZZZZ)V
    .locals 5

    const/4 v0, 0x0

    .line 53
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "nav_capsule"

    const-string v3, "drawable"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    const/4 v1, 0x0

    :goto_0
    const-string v2, "tabChats"

    .line 57
    invoke-static {p0, v2}, Lcom/cloverchat/app/Nav;->v(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 59
    :goto_1
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_1
    const-string v2, "tabContacts"

    .line 61
    invoke-static {p0, v2}, Lcom/cloverchat/app/Nav;->v(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_3

    if-eqz p2, :cond_2

    move v3, v1

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    .line 63
    :goto_2
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_3
    const-string v2, "btnSettings"

    .line 65
    invoke-static {p0, v2}, Lcom/cloverchat/app/Nav;->v(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_5

    if-eqz p3, :cond_4

    move v3, v1

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    .line 67
    :goto_3
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_5
    const-string v2, "navProfile"

    .line 69
    invoke-static {p0, v2}, Lcom/cloverchat/app/Nav;->v(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_7

    if-eqz p4, :cond_6

    move v0, v1

    .line 71
    :cond_6
    invoke-virtual {v2, v0}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_7
    const-string v0, "navChatsIcon"

    const-string v1, "navChatsLabel"

    .line 73
    invoke-static {p0, v0, v1, p1}, Lcom/cloverchat/app/Nav;->tint(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string p1, "navContactsIcon"

    const-string v0, "navContactsLabel"

    .line 74
    invoke-static {p0, p1, v0, p2}, Lcom/cloverchat/app/Nav;->tint(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string p1, "navSettingsIcon"

    const-string p2, "navSettingsLabel"

    .line 75
    invoke-static {p0, p1, p2, p3}, Lcom/cloverchat/app/Nav;->tint(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string p1, "navProfileLabel"

    .line 76
    invoke-static {p0, p1}, Lcom/cloverchat/app/Nav;->v(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 77
    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_9

    .line 78
    check-cast p0, Landroid/widget/TextView;

    if-eqz p4, :cond_8

    const p1, -0xaa1663

    goto :goto_4

    :cond_8
    const p1, -0x5e4b4a

    :goto_4
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_9
    return-void
.end method

.method private static tint(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3

    .line 37
    invoke-static {p0, p1}, Lcom/cloverchat/app/Nav;->v(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 38
    instance-of v0, p1, Landroid/widget/ImageView;

    const v1, -0xaa1663

    const v2, -0x5e4b4a

    if-eqz v0, :cond_1

    .line 39
    check-cast p1, Landroid/widget/ImageView;

    if-eqz p3, :cond_0

    const v0, -0xaa1663

    goto :goto_0

    :cond_0
    const v0, -0x5e4b4a

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 41
    :cond_1
    invoke-static {p0, p2}, Lcom/cloverchat/app/Nav;->v(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 42
    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_3

    .line 43
    check-cast p0, Landroid/widget/TextView;

    if-eqz p3, :cond_2

    goto :goto_1

    :cond_2
    const v1, -0x5e4b4a

    :goto_1
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_3
    return-void
.end method

.method private static unreadTotal(Landroid/app/Activity;)I
    .locals 3

    .line 87
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/cloverchat/app/ChatsActivity;

    if-eq v0, v1, :cond_0

    .line 88
    sget p0, Lcom/cloverchat/app/Nav;->lastTotal:I

    return p0

    .line 91
    :cond_0
    :try_start_0
    const-class v0, Lcom/cloverchat/app/ChatsActivity;

    const-string v1, "unreadCache"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 92
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 93
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 94
    instance-of v0, p0, Ljava/util/HashMap;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    .line 98
    :cond_1
    check-cast p0, Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catchall_0
    :cond_2
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3

    .line 108
    sput v1, Lcom/cloverchat/app/Nav;->lastTotal:I

    return v1

    .line 98
    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 99
    instance-of v2, v0, Ljava/lang/Number;

    if-eqz v2, :cond_4

    .line 100
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_1
    add-int/2addr v1, v0

    goto :goto_0

    :cond_4
    if-eqz v0, :cond_2

    .line 103
    :try_start_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 111
    :catchall_1
    sget p0, Lcom/cloverchat/app/Nav;->lastTotal:I

    return p0
.end method

.method private static updNew(Landroid/app/Activity;)Z
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "cloverchat_ui"

    .line 259
    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "upd_new"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v0
.end method

.method private static v(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .locals 4

    const/4 v0, 0x0

    .line 29
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 30
    :cond_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-object v0
.end method

.method private static wire(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 140
    invoke-static {p0, p1}, Lcom/cloverchat/app/Nav;->v(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 144
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const-string v0, "nav"

    .line 147
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 149
    new-instance v0, Lcom/cloverchat/app/Nav$1;

    invoke-direct {v0, p0, p2}, Lcom/cloverchat/app/Nav$1;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
