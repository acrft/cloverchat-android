.class public final Lcom/alamchat/app/RoomCard;
.super Ljava/lang/Object;
.source "RoomCard.java"


# static fields
.field private static final LINK:Ljava/lang/String; = "https://cloverchat.github.io"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Landroid/app/Activity;)V
    .locals 0

    .line 142
    invoke-static {p0}, Lcom/alamchat/app/RoomCard;->focus(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1(Landroid/app/Activity;)V
    .locals 0

    .line 167
    invoke-static {p0}, Lcom/alamchat/app/RoomCard;->share(Landroid/app/Activity;)V

    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 37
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

.method private static focus(Landroid/app/Activity;)V
    .locals 4

    :try_start_0
    const-string v0, "inputMessage"

    const-string v1, "id"

    .line 144
    invoke-static {p0, v0, v1}, Lcom/alamchat/app/RoomCard;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 145
    :cond_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 146
    :goto_0
    instance-of v1, v0, Landroid/widget/EditText;

    if-nez v1, :cond_1

    return-void

    .line 149
    :cond_1
    check-cast v0, Landroid/widget/EditText;

    .line 150
    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 151
    new-instance v1, Lcom/alamchat/app/RoomCard$4;

    invoke-direct {v1, p0, v0}, Lcom/alamchat/app/RoomCard$4;-><init>(Landroid/app/Activity;Landroid/widget/EditText;)V

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 30
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/4 p0, 0x0

    return p0
.end method

.method private static open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 9

    const-string v0, "id"

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "dialog_user"

    const-string v3, "layout"

    .line 66
    invoke-static {p0, v2, v3}, Lcom/alamchat/app/RoomCard;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_0

    return v1

    .line 70
    :cond_0
    new-instance v3, Landroid/app/Dialog;

    const v4, 0x1030010

    invoke-direct {v3, p0, v4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 71
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v2, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 72
    invoke-virtual {v3, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 73
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 75
    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v5, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v4, v5}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v5, -0x1

    .line 76
    invoke-virtual {v4, v5, v5}, Landroid/view/Window;->setLayout(II)V

    const v5, 0x3f47ae14    # 0.78f

    .line 77
    invoke-virtual {v4, v5}, Landroid/view/Window;->setDimAmount(F)V

    :cond_1
    const-string v4, "ucName"

    .line 80
    invoke-static {p0, v4, v0}, Lcom/alamchat/app/RoomCard;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    const-string v5, "ucUser"

    .line 81
    invoke-static {p0, v5, v0}, Lcom/alamchat/app/RoomCard;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    const-string v6, "ucBio"

    .line 82
    invoke-static {p0, v6, v0}, Lcom/alamchat/app/RoomCard;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    const-string v7, "ucChat"

    .line 83
    invoke-static {p0, v7, v0}, Lcom/alamchat/app/RoomCard;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    const-string v8, "ucPhoto"

    .line 84
    invoke-static {p0, v8, v0}, Lcom/alamchat/app/RoomCard;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/ImageView;

    if-eqz v4, :cond_2

    .line 86
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    if-eqz v5, :cond_3

    .line 89
    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    if-eqz v6, :cond_4

    .line 92
    invoke-virtual {v6, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    if-eqz v7, :cond_5

    .line 95
    invoke-virtual {v7, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    if-eqz v8, :cond_6

    .line 99
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 100
    invoke-virtual {v8, v1, v1, v1, v1}, Landroid/widget/ImageView;->setPadding(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 102
    :try_start_1
    invoke-static {v8}, Lcom/alamchat/app/Marks;->applyHeader(Landroid/widget/ImageView;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_6
    :try_start_2
    const-string p1, "ucClose"

    .line 107
    invoke-static {p0, p1, v0}, Lcom/alamchat/app/RoomCard;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 109
    new-instance p2, Lcom/alamchat/app/RoomCard$1;

    invoke-direct {p2, v3}, Lcom/alamchat/app/RoomCard$1;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    :cond_7
    new-instance p1, Lcom/alamchat/app/RoomCard$2;

    invoke-direct {p1, v3}, Lcom/alamchat/app/RoomCard$2;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v7, :cond_8

    .line 121
    new-instance p1, Lcom/alamchat/app/RoomCard$3;

    invoke-direct {p1, v3, p5, p0}, Lcom/alamchat/app/RoomCard$3;-><init>(Landroid/app/Dialog;ZLandroid/app/Activity;)V

    invoke-virtual {v7, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    :cond_8
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    .line 133
    invoke-static {v3}, Lcom/alamchat/app/Dlg;->fix(Landroid/app/Dialog;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/4 p0, 0x1

    return p0

    :catchall_1
    return v1
.end method

.method public static openFor(Landroid/app/Activity;Ljava/lang/String;)Z
    .locals 8

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "ai"

    .line 48
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v3, "Clover AI"

    const-string v4, "\u0645\u0633\u0627\u0639\u062f\u0643 \u0627\u0644\u0630\u0643\u064a"

    const-string v5, "\u0645\u0633\u0627\u0639\u062f\u0643 \u0627\u0644\u0630\u0643\u064a \u062c\u0648\u0647 CloverChat. \u0628\u064a\u0631\u062f \u0639\u0644\u0649 \u0623\u0633\u0626\u0644\u062a\u0643 \u0648\u064a\u0643\u0645\u0651\u0644 \u0645\u0639\u0627\u0643 \u0639\u0644\u0649 \u0646\u0641\u0633 \u0627\u0644\u0633\u064a\u0627\u0642\u060c \u0648\u0628\u064a\u0634\u062a\u063a\u0644 \u0639\u0644\u0649 \u0637\u0648\u0644 \u0645\u0627 \u0641\u064a \u0646\u062a."

    const-string v6, "\u0627\u0633\u0623\u0644 Clover AI"

    const/4 v7, 0x1

    move-object v2, p0

    .line 49
    invoke-static/range {v2 .. v7}, Lcom/alamchat/app/RoomCard;->open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0

    :cond_1
    const-string v1, "global"

    .line 54
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string v2, "\u0627\u0644\u0634\u0627\u062a \u0627\u0644\u0639\u0627\u0645"

    const-string v3, "\u0645\u062c\u0645\u0648\u0639\u0629 \u0639\u0627\u0645\u0629 \u0644\u062c\u0645\u064a\u0639 \u0645\u0633\u062a\u062e\u062f\u0645\u064a \u0643\u0644\u0648\u0641\u0631 \u0634\u0627\u062a."

    const-string v4, "\u0631\u0648\u0645 \u0639\u0627\u0645 \u0644\u0643\u0644 \u0627\u0644\u0644\u064a \u0639\u0644\u0649 CloverChat. \u0623\u064a \u062d\u062f \u064a\u0642\u062f\u0631 \u064a\u0642\u0631\u0627 \u0648\u064a\u0643\u062a\u0628 \u0641\u064a\u0647\u060c \u0648\u0627\u0644\u0631\u0633\u0627\u064a\u0644 \u0628\u062a\u0648\u0635\u0644 \u0644\u0643\u0644 \u0627\u0644\u0644\u064a \u0641\u0627\u062a\u062d\u064a\u0646\u0647 \u0641\u064a \u0627\u0644\u0644\u062d\u0638\u0629 \u062f\u064a."

    const-string v5, "\u0634\u0627\u0631\u0643 \u0627\u0644\u0634\u0627\u062a \u0627\u0644\u0639\u0627\u0645"

    const/4 v6, 0x0

    move-object v1, p0

    .line 55
    invoke-static/range {v1 .. v6}, Lcom/alamchat/app/RoomCard;->open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method private static share(Landroid/app/Activity;)V
    .locals 3

    .line 169
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "text/plain"

    .line 170
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.TEXT"

    const-string v2, "https://cloverchat.github.io"

    .line 171
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "\u0634\u0627\u0631\u0643 \u0627\u0644\u0634\u0627\u062a \u0627\u0644\u0639\u0627\u0645"

    .line 172
    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
