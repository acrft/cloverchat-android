.class public Lcom/cloverchat/app/SettingsActivity;
.super Landroid/app/Activity;
.source "SettingsActivity.java"


# static fields
.field private static final HAIR:I = 0x1ccde8e2

.field private static final INK:I = -0x120a0c

.field private static final MUTED:I = -0x5e4b4a

.field private static final REQ_NOTIF:I = 0x1267

.field private static final SURFACE:I = -0xe6d4cf


# instance fields
.field private suppressSwitch:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput-boolean v0, p0, Lcom/cloverchat/app/SettingsActivity;->suppressSwitch:Z

    return-void
.end method

.method static synthetic access$0(Lcom/cloverchat/app/SettingsActivity;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/cloverchat/app/SettingsActivity;->suppressSwitch:Z

    return p0
.end method

.method static synthetic access$1(Lcom/cloverchat/app/SettingsActivity;)V
    .locals 0

    .line 290
    invoke-direct {p0}, Lcom/cloverchat/app/SettingsActivity;->confirmSignOut()V

    return-void
.end method

.method static synthetic access$2(Lcom/cloverchat/app/SettingsActivity;)V
    .locals 0

    .line 306
    invoke-direct {p0}, Lcom/cloverchat/app/SettingsActivity;->signOut()V

    return-void
.end method

.method private accountsLine()Ljava/lang/String;
    .locals 6

    const-string v0, ""

    .line 107
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v1, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v1

    if-nez v1, :cond_0

    move-object v2, v0

    goto :goto_0

    .line 108
    :cond_0
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v2

    :goto_0
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    const/4 v5, 0x2

    if-lt v3, v5, :cond_6

    if-eqz v2, :cond_2

    .line 116
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    .line 117
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->profile()Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    const-string v2, "name"

    .line 118
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_2
    :goto_2
    move-object v1, v0

    :goto_3
    const/4 v2, 0x1

    if-ne v4, v2, :cond_3

    const-string v2, "\u062d\u0633\u0627\u0628 \u0648\u0627\u062d\u062f \u0645\u062d\u0641\u0648\u0638"

    goto :goto_4

    :cond_3
    if-ne v4, v5, :cond_4

    const-string v2, "\u062d\u0633\u0627\u0628\u0627\u0646 \u0645\u062d\u0641\u0648\u0638\u0627\u0646"

    goto :goto_4

    :cond_4
    const-string v2, "\u0645\u0641\u064a\u0634 \u062d\u0633\u0627\u0628\u0627\u062a \u0645\u062d\u0641\u0648\u0638\u0629"

    .line 121
    :goto_4
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    .line 122
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " \u2022 \u0627\u0644\u062d\u0627\u0644\u064a: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_5
    return-object v2

    .line 111
    :cond_6
    invoke-static {p0, v3}, Lcom/cloverchat/app/Accounts;->slot(Landroid/content/Context;I)Lorg/json/JSONObject;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v5, :cond_7

    add-int/lit8 v4, v4, 0x1

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :catchall_0
    return-object v0
.end method

.method private byId(Ljava/lang/String;)Landroid/view/View;
    .locals 4

    const/4 v0, 0x0

    .line 98
    :try_start_0
    invoke-virtual {p0}, Lcom/cloverchat/app/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {p0}, Lcom/cloverchat/app/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 99
    :cond_0
    invoke-virtual {p0, p1}, Lcom/cloverchat/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-object v0
.end method

.method private card()Landroid/widget/LinearLayout;
    .locals 4

    .line 49
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 50
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 51
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, -0xe6d4cf

    .line 52
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 53
    invoke-direct {p0, v2}, Lcom/cloverchat/app/SettingsActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 54
    invoke-direct {p0, v2}, Lcom/cloverchat/app/SettingsActivity;->dp(F)I

    move-result v2

    const v3, 0x2bb4e0d2

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 55
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 56
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 58
    invoke-direct {p0, v2}, Lcom/cloverchat/app/SettingsActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 59
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private confirmSignOut()V
    .locals 3

    .line 292
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062e\u0631\u0648\u062c \u0645\u0646 \u062d\u0633\u0627\u0628\u0643\u061f"

    .line 293
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v2, 0x0

    .line 294
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v1, "\u062e\u0631\u0648\u062c"

    .line 295
    new-instance v2, Lcom/cloverchat/app/SettingsActivity$4;

    invoke-direct {v2, p0}, Lcom/cloverchat/app/SettingsActivity$4;-><init>(Lcom/cloverchat/app/SettingsActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 300
    invoke-static {v0}, Lcom/cloverchat/app/Dlg;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 34
    invoke-virtual {p0}, Lcom/cloverchat/app/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private label(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 38
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 39
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    .line 40
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 41
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 43
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    return-object v0
.end method

.method private row(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 7

    .line 64
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 65
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 66
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 67
    invoke-direct {p0, v2}, Lcom/cloverchat/app/SettingsActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/cloverchat/app/SettingsActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/cloverchat/app/SettingsActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/cloverchat/app/SettingsActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v2, 0x1

    if-eqz p3, :cond_0

    .line 69
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 70
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 71
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    :cond_0
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 74
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 75
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    .line 76
    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 75
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0xf

    const v5, -0x120a0c

    .line 77
    invoke-direct {p0, p1, v4, v5, v2}, Lcom/cloverchat/app/SettingsActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const p1, -0x5e4b4a

    if-eqz p2, :cond_1

    .line 78
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    const/16 v2, 0xc

    .line 79
    invoke-direct {p0, p2, v2, p1, v1}, Lcom/cloverchat/app/SettingsActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    const/high16 v2, 0x40400000    # 3.0f

    .line 80
    invoke-direct {p0, v2}, Lcom/cloverchat/app/SettingsActivity;->dp(F)I

    move-result v2

    invoke-virtual {p2, v1, v2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 81
    invoke-virtual {v3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    :cond_1
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p3, :cond_2

    const-string p2, "\u2039"

    const/16 p3, 0x14

    .line 85
    invoke-direct {p0, p2, p3, p1, v1}, Lcom/cloverchat/app/SettingsActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_2
    return-object v0
.end method

.method private sectionTitle(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    const v0, -0x5e4b4a

    const/4 v1, 0x1

    const/16 v2, 0xc

    .line 91
    invoke-direct {p0, p1, v2, v0, v1}, Lcom/cloverchat/app/SettingsActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40800000    # 4.0f

    .line 92
    invoke-direct {p0, v0}, Lcom/cloverchat/app/SettingsActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-direct {p0, v2}, Lcom/cloverchat/app/SettingsActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/cloverchat/app/SettingsActivity;->dp(F)I

    move-result v0

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/cloverchat/app/SettingsActivity;->dp(F)I

    move-result v3

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private signOut()V
    .locals 1

    .line 308
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v0

    .line 309
    invoke-static {p0, v0}, Lcom/cloverchat/app/Logout;->clean(Landroid/content/Context;Lcom/cloverchat/app/Store;)V

    if-eqz v0, :cond_0

    .line 311
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->clear()V

    .line 313
    :cond_0
    invoke-static {}, Lcom/cloverchat/app/Rows;->clearMem()V

    .line 315
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->goLogin(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private versionLine()Ljava/lang/String;
    .locals 3

    .line 132
    :try_start_0
    invoke-virtual {p0}, Lcom/cloverchat/app/SettingsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/cloverchat/app/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 133
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0627\u0644\u0625\u0635\u062f\u0627\u0631 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const-string v0, ""

    return-object v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 10

    .line 141
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 142
    invoke-virtual {p0}, Lcom/cloverchat/app/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "layout"

    invoke-virtual {p0}, Lcom/cloverchat/app/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "activity_settings"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    .line 144
    invoke-virtual {p0}, Lcom/cloverchat/app/SettingsActivity;->finish()V

    return-void

    .line 147
    :cond_0
    invoke-virtual {p0, p1}, Lcom/cloverchat/app/SettingsActivity;->setContentView(I)V

    invoke-static {p0}, Lcom/cloverchat/app/SettingsFix;->version(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/cloverchat/app/SettingsFix;->toggles(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/cloverchat/app/SettingsFix;->gate(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/cloverchat/app/NotifyGate;->apply(Landroid/app/Activity;)V

    .line 148
    invoke-virtual {p0}, Lcom/cloverchat/app/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "id"

    invoke-virtual {p0}, Lcom/cloverchat/app/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "settingsBody"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_1

    move-object p1, v0

    goto :goto_0

    .line 149
    :cond_1
    invoke-virtual {p0, p1}, Lcom/cloverchat/app/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    :goto_0
    if-nez p1, :cond_2

    .line 151
    invoke-virtual {p0}, Lcom/cloverchat/app/SettingsActivity;->finish()V

    return-void

    :cond_2
    const-string p1, "swNotify"

    .line 158
    invoke-direct {p0, p1}, Lcom/cloverchat/app/SettingsActivity;->byId(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    const-string v1, "notifyState"

    .line 159
    invoke-direct {p0, v1}, Lcom/cloverchat/app/SettingsActivity;->byId(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p1, :cond_8

    .line 164
    :try_start_0
    sget-object v4, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-virtual {v4, p0}, Lcom/cloverchat/app/Notifier;->enabled(Landroid/content/Context;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 165
    :try_start_1
    sget-object v5, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-virtual {v5, p0}, Lcom/cloverchat/app/Notifier;->permitted(Landroid/content/Context;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    nop

    goto :goto_1

    :catchall_1
    nop

    const/4 v4, 0x0

    :goto_1
    const/4 v5, 0x1

    .line 170
    :goto_2
    iput-boolean v2, p0, Lcom/cloverchat/app/SettingsActivity;->suppressSwitch:Z

    if-eqz v4, :cond_3

    if-eqz v5, :cond_3

    const/4 v6, 0x1

    goto :goto_3

    :cond_3
    const/4 v6, 0x0

    .line 171
    :goto_3
    invoke-virtual {p1, v6}, Landroid/widget/Switch;->setChecked(Z)V

    .line 172
    iput-boolean v3, p0, Lcom/cloverchat/app/SettingsActivity;->suppressSwitch:Z

    if-eqz v1, :cond_7

    if-eqz v4, :cond_5

    if-eqz v5, :cond_4

    const-string v6, ""

    goto :goto_4

    :cond_4
    const-string v6, "\u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a \u0645\u0642\u0641\u0648\u0644\u0629 \u0645\u0646 \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0646\u0638\u0627\u0645"

    goto :goto_4

    :cond_5
    const-string v6, "\u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a \u0645\u0642\u0641\u0648\u0644\u0629"

    .line 175
    :goto_4
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v4, :cond_6

    if-nez v5, :cond_6

    const/16 v4, -0x4b5e

    goto :goto_5

    :cond_6
    const v4, -0x5e4b4a

    .line 177
    :goto_5
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 179
    :cond_7
    new-instance v4, Lcom/cloverchat/app/SettingsActivity$1;

    invoke-direct {v4, p0, v1, v5}, Lcom/cloverchat/app/SettingsActivity$1;-><init>(Lcom/cloverchat/app/SettingsActivity;Landroid/widget/TextView;Z)V

    invoke-virtual {p1, v4}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 215
    :cond_8
    :try_start_2
    invoke-static {p0}, Lcom/cloverchat/app/ServiceToggle;->bind(Landroid/app/Activity;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 221
    :catchall_2
    :try_start_3
    invoke-static {p0}, Lcom/cloverchat/app/NotifRow;->bind(Landroid/app/Activity;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    :try_start_4
    const-string p1, "linkedBoxSet"

    .line 227
    invoke-direct {p0, p1}, Lcom/cloverchat/app/SettingsActivity;->byId(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 228
    instance-of v1, p1, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_9

    .line 229
    check-cast p1, Landroid/widget/LinearLayout;

    invoke-static {p0, p1}, Lcom/cloverchat/app/LinkedRows;->fill(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_6

    :catchall_4
    nop

    :cond_9
    :goto_6
    const-string p1, "updVer"

    .line 235
    invoke-direct {p0, p1}, Lcom/cloverchat/app/SettingsActivity;->byId(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const-string v1, "updStatus"

    .line 236
    invoke-direct {p0, v1}, Lcom/cloverchat/app/SettingsActivity;->byId(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/TextView;

    const-string v1, "updLast"

    .line 237
    invoke-direct {p0, v1}, Lcom/cloverchat/app/SettingsActivity;->byId(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/TextView;

    const-string v1, "updCheck"

    .line 238
    invoke-direct {p0, v1}, Lcom/cloverchat/app/SettingsActivity;->byId(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/TextView;

    const-string v1, "updBar"

    .line 239
    invoke-direct {p0, v1}, Lcom/cloverchat/app/SettingsActivity;->byId(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/widget/ProgressBar;

    const-string v1, "updPct"

    .line 240
    invoke-direct {p0, v1}, Lcom/cloverchat/app/SettingsActivity;->byId(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/TextView;

    if-eqz p1, :cond_a

    .line 242
    invoke-direct {p0}, Lcom/cloverchat/app/SettingsActivity;->versionLine()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    new-instance v1, Lcom/cloverchat/app/SettingsActivity$2;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/SettingsActivity$2;-><init>(Lcom/cloverchat/app/SettingsActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_a
    if-eqz v8, :cond_b

    .line 259
    :try_start_5
    new-instance p1, Lcom/cloverchat/app/Stripes;

    invoke-virtual {p0}, Lcom/cloverchat/app/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-direct {p1, v1}, Lcom/cloverchat/app/Stripes;-><init>(F)V

    invoke-virtual {v8, p1}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_7

    :catchall_5
    nop

    :cond_b
    :goto_7
    if-eqz v5, :cond_c

    if-eqz v6, :cond_c

    if-eqz v7, :cond_c

    move-object v4, p0

    .line 265
    :try_start_6
    invoke-static/range {v4 .. v9}, Lcom/cloverchat/app/UpdateRow;->auto(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    :catchall_6
    :cond_c
    :try_start_7
    const-string p1, "com.cloverchat.app.Fonts"

    .line 272
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string v1, "INSTANCE"

    .line 273
    invoke-virtual {p1, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "apply"

    new-array v4, v2, [Ljava/lang/Class;

    .line 274
    const-class v5, Landroid/app/Activity;

    aput-object v5, v4, v3

    invoke-virtual {p1, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v3

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_8

    :catchall_7
    nop

    :goto_8
    const-string p1, "btnLogout"

    .line 279
    invoke-direct {p0, p1}, Lcom/cloverchat/app/SettingsActivity;->byId(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_d

    .line 281
    new-instance v0, Lcom/cloverchat/app/SettingsActivity$3;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/SettingsActivity$3;-><init>(Lcom/cloverchat/app/SettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_d
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    .line 322
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x1267

    if-eq p1, p2, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x1

    const/4 p2, 0x0

    if-eqz p3, :cond_1

    .line 326
    array-length v0, p3

    if-lez v0, :cond_1

    aget p3, p3, p2

    if-nez p3, :cond_1

    const/4 p3, 0x1

    goto :goto_0

    :cond_1
    const/4 p3, 0x0

    :goto_0
    const-string v0, "swNotify"

    .line 327
    invoke-direct {p0, v0}, Lcom/cloverchat/app/SettingsActivity;->byId(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    if-eqz p3, :cond_2

    .line 330
    :try_start_0
    sget-object p2, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-virtual {p2, p0, p1}, Lcom/cloverchat/app/Notifier;->setEnabled(Landroid/content/Context;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 333
    :catchall_0
    invoke-static {p0}, Lcom/cloverchat/app/NotifRow;->refresh(Landroid/app/Activity;)V

    return-void

    .line 336
    :cond_2
    iput-boolean p1, p0, Lcom/cloverchat/app/SettingsActivity;->suppressSwitch:Z

    if-eqz v0, :cond_3

    .line 339
    :try_start_1
    invoke-virtual {v0, p2}, Landroid/widget/Switch;->setChecked(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 343
    :catchall_1
    :cond_3
    iput-boolean p2, p0, Lcom/cloverchat/app/SettingsActivity;->suppressSwitch:Z

    .line 345
    :try_start_2
    sget-object p1, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    invoke-virtual {p1, p0, p2}, Lcom/cloverchat/app/Notifier;->setEnabled(Landroid/content/Context;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 348
    :catchall_2
    invoke-static {p0}, Lcom/cloverchat/app/NotifRow;->refresh(Landroid/app/Activity;)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 353
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lcom/cloverchat/app/SettingsFix;->toggles(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/cloverchat/app/SettingsFix;->gate(Landroid/app/Activity;)V

    .line 355
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/Nav;->install(Landroid/app/Activity;)V

    .line 356
    invoke-static {p0}, Lcom/cloverchat/app/NotifRow;->refresh(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
