.class public final Lcom/cloverchat/app/Accounts;
.super Ljava/lang/Object;
.source "Accounts.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cloverchat/app/Accounts$TokenDone;
    }
.end annotation


# static fields
.field private static final ACTIVE:Ljava/lang/String; = "active"

.field private static final PER_ACCOUNT:[Ljava/lang/String;

.field private static final PREFS:Ljava/lang/String; = "cloverchat_accounts"

.field private static final RTDB:Ljava/lang/String; = "https://alamchat1-default-rtdb.firebaseio.com/"

.field private static final SLOT:Ljava/lang/String; = "slot_"

.field private static sheet:Landroid/app/Dialog;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "cloverchat_notify"

    const-string v1, "cloverchat_contacts"

    const-string v2, "cloverchat_read"

    .line 34
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/cloverchat/app/Accounts;->PER_ACCOUNT:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 252
    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/Accounts;->writeToken(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 435
    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/Accounts;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$10(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 211
    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/Accounts;->registerToken(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11(Landroid/app/Activity;)V
    .locals 0

    .line 1079
    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->restart(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$12(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 381
    invoke-static {p0, p1}, Lcom/cloverchat/app/Accounts;->dropAccountFiles(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$13(Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;)V
    .locals 0

    .line 1019
    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/Accounts;->remove(Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 354
    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/Accounts;->putChecked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3(Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;)V
    .locals 0

    .line 956
    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/Accounts;->swap(Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$4(Landroid/app/Activity;Lcom/cloverchat/app/Store;)V
    .locals 0

    .line 869
    invoke-static {p0, p1}, Lcom/cloverchat/app/Accounts;->addSecond(Landroid/app/Activity;Lcom/cloverchat/app/Store;)V

    return-void
.end method

.method static synthetic access$5()V
    .locals 0

    .line 571
    invoke-static {}, Lcom/cloverchat/app/Accounts;->closeSheet()V

    return-void
.end method

.method static synthetic access$6(Landroid/app/Activity;Lorg/json/JSONObject;)V
    .locals 0

    .line 1054
    invoke-static {p0, p1}, Lcom/cloverchat/app/Accounts;->confirmRemove(Landroid/app/Activity;Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$7(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 1092
    invoke-static {p0, p1}, Lcom/cloverchat/app/Accounts;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 0

    .line 38
    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$9(Landroid/content/Context;ILorg/json/JSONObject;)V
    .locals 0

    .line 58
    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/Accounts;->putSlot(Landroid/content/Context;ILorg/json/JSONObject;)V

    return-void
.end method

.method private static accountRow(Landroid/app/Activity;Lorg/json/JSONObject;ZLandroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 10

    const-string v0, ""

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 697
    :try_start_0
    sget-object v3, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v3, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v3

    if-eqz v3, :cond_0

    if-eqz p1, :cond_0

    .line 698
    invoke-virtual {v3}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v3

    const-string v4, "uid"

    invoke-virtual {p1, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :catchall_0
    nop

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_1

    .line 703
    new-instance p3, Lcom/cloverchat/app/Accounts$9;

    invoke-direct {p3}, Lcom/cloverchat/app/Accounts$9;-><init>()V

    const/4 p2, 0x1

    .line 710
    :cond_1
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 711
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 712
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 715
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    const/16 v4, 0xa

    .line 716
    invoke-static {p0, v4}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0xf

    invoke-static {p0, v6}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v3, v5, v2, v6, v2}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 717
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    if-eqz p3, :cond_2

    .line 719
    invoke-virtual {v3, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 721
    :cond_2
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 722
    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v5, 0x5

    .line 724
    invoke-virtual {p3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 725
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 727
    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 728
    invoke-static {p0, v4}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 730
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 731
    invoke-static {p1}, Lcom/cloverchat/app/Accounts;->nameOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41880000    # 17.0f

    .line 732
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 733
    invoke-static {v4}, Lcom/cloverchat/app/Faces;->bold(Landroid/widget/TextView;)V

    const v7, -0x170c11

    .line 734
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 735
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 736
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 737
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 739
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 740
    invoke-static {p1}, Lcom/cloverchat/app/Accounts;->secondaryOfSlot(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v8

    .line 743
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v9, "\u2066"

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "\u2069"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_3
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41600000    # 14.0f

    .line 744
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const v0, -0x755c64

    .line 745
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 746
    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 747
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 748
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 749
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    goto :goto_1

    :cond_4
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 751
    invoke-virtual {p3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 752
    invoke-virtual {p3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 754
    invoke-static {p1}, Lcom/cloverchat/app/Accounts;->photoOfSlot(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/cloverchat/app/Accounts;->nameOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/cloverchat/app/Accounts;->avatar(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x30

    invoke-static {p0, v2}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v2}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 755
    invoke-virtual {v3, p3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 756
    invoke-static {p0, p2}, Lcom/cloverchat/app/Accounts;->checkCircle(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object p3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x14

    invoke-static {p0, v1}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v1}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez p2, :cond_5

    .line 759
    new-instance p2, Lcom/cloverchat/app/Accounts$10;

    invoke-direct {p2, p0, p1}, Lcom/cloverchat/app/Accounts$10;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;)V

    invoke-virtual {v3, p2}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_5
    return-object v3
.end method

.method private static addRow(Landroid/app/Activity;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 6

    .line 837
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 838
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 839
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x1

    .line 840
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    const/16 v3, 0xa

    .line 841
    invoke-static {p0, v3}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0xf

    invoke-static {p0, v5}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v0, v4, v1, v5, v1}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 842
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 843
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 845
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "+"

    .line 846
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 847
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 848
    invoke-static {p1}, Lcom/cloverchat/app/Faces;->bold(Landroid/widget/TextView;)V

    const v1, -0xe73087

    .line 849
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v4, 0x11

    .line 850
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 851
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 852
    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v2, -0xdfc9c4

    .line 853
    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 854
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 855
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x30

    invoke-static {p0, v4}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v4}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-direct {v2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 857
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "\u0625\u0636\u0627\u0641\u0629 \u062d\u0633\u0627\u0628 \u062a\u0627\u0646\u064a"

    .line 858
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41700000    # 15.0f

    .line 859
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 860
    invoke-static {p1}, Lcom/cloverchat/app/Faces;->bold(Landroid/widget/TextView;)V

    .line 861
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 862
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 864
    invoke-static {p0, v3}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 865
    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private static addSecond(Landroid/app/Activity;Lcom/cloverchat/app/Store;)V
    .locals 2

    .line 870
    invoke-static {p1}, Lcom/cloverchat/app/Accounts;->capture(Lcom/cloverchat/app/Store;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "\u0645\u0641\u064a\u0634 \u062d\u0633\u0627\u0628 \u062f\u0627\u062e\u0644 \u0628\u064a\u0647 \u062f\u0644\u0648\u0642\u062a\u064a"

    .line 872
    invoke-static {p0, p1}, Lcom/cloverchat/app/Accounts;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 875
    invoke-static {p0, v1, v0}, Lcom/cloverchat/app/Accounts;->putSlot(Landroid/content/Context;ILorg/json/JSONObject;)V

    .line 877
    :try_start_0
    invoke-static {p0, p1}, Lcom/cloverchat/app/Logout;->clean(Landroid/content/Context;Lcom/cloverchat/app/Store;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 880
    :catchall_0
    invoke-virtual {p1}, Lcom/cloverchat/app/Store;->clear()V

    .line 882
    invoke-static {}, Lcom/cloverchat/app/Rows;->clearMem()V

    const-string p1, "\u0627\u0644\u062d\u0633\u0627\u0628 \u0627\u062a\u062d\u0641\u0638. \u0633\u062c\u0651\u0644 \u062f\u062e\u0648\u0644 \u0627\u0644\u062d\u0633\u0627\u0628 \u0627\u0644\u062a\u0627\u0646\u064a"

    .line 883
    invoke-static {p0, p1}, Lcom/cloverchat/app/Accounts;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 884
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->goLogin(Landroid/app/Activity;)V

    return-void
.end method

.method private static avatar(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 10

    .line 772
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 773
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, 0x1

    .line 774
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v3, -0xdfc9c4

    .line 775
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 776
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 777
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    if-eqz p2, :cond_0

    .line 778
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    const/16 v1, 0x2c

    .line 781
    :try_start_0
    invoke-static {p0, v1}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v1}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v1

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 780
    invoke-static {v3, v1, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 782
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 783
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    .line 784
    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/4 v5, -0x1

    .line 785
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v5, 0x11

    .line 786
    invoke-static {p0, v5}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 787
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 788
    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 v5, 0x0

    .line 789
    invoke-virtual {p2, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    .line 790
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v6

    invoke-virtual {v4}, Landroid/graphics/Paint;->descent()F

    move-result v8

    invoke-virtual {v4}, Landroid/graphics/Paint;->ascent()F

    move-result v9

    add-float/2addr v8, v9

    div-float/2addr v8, v6

    sub-float/2addr v7, v8

    .line 789
    invoke-virtual {v3, v2, v5, v7, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 791
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :cond_0
    :goto_0
    if-eqz p1, :cond_1

    .line 795
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 796
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/cloverchat/app/Accounts$11;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/cloverchat/app/Accounts$11;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 813
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_1
    return-object v0
.end method

.method private static capture(Lcom/cloverchat/app/Store;)Lorg/json/JSONObject;
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 93
    :try_start_0
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->signedIn()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 96
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "uid"

    .line 97
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "idToken"

    .line 98
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->getIdToken()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "refreshToken"

    .line 99
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->getRefreshToken()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 100
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->profile()Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v2, "profile"

    .line 102
    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "phone"

    .line 103
    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->phoneOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v1

    :catchall_0
    :cond_2
    :goto_0
    return-object v0
.end method

.method private static checkCircle(Landroid/content/Context;Z)Landroid/view/View;
    .locals 2

    .line 819
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz p1, :cond_0

    const-string p0, "\u2713"

    goto :goto_0

    :cond_0
    const-string p0, ""

    .line 820
    :goto_0
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p0, 0x41500000    # 13.0f

    .line 821
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 822
    invoke-static {v0}, Lcom/cloverchat/app/Faces;->bold(Landroid/widget/TextView;)V

    const/4 p0, -0x1

    .line 823
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p0, 0x11

    .line 824
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 825
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x1

    .line 826
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    if-eqz p1, :cond_1

    const p1, -0xe73087

    .line 828
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 830
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 832
    :goto_1
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method static choose(Landroid/app/Activity;)V
    .locals 13

    .line 583
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v2, v1

    goto :goto_0

    .line 584
    :cond_0
    :try_start_1
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v2

    .line 585
    :goto_0
    invoke-static {p0, v2}, Lcom/cloverchat/app/Accounts;->other(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 587
    new-instance v2, Landroid/app/Dialog;

    invoke-direct {v2, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 588
    invoke-virtual {v2, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 590
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 591
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0xc

    .line 592
    invoke-static {p0, v5}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v6

    const/16 v7, 0x8

    invoke-static {p0, v7}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v5}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v9

    const/16 v10, 0x12

    invoke-static {p0, v10}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v4, v6, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 593
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v8, -0xefe3e0

    .line 594
    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v8, 0xf

    .line 595
    invoke-static {p0, v8}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v8

    int-to-float v8, v8

    new-array v7, v7, [F

    const/4 v9, 0x0

    aput v8, v7, v9

    aput v8, v7, v3

    const/4 v10, 0x2

    aput v8, v7, v10

    const/4 v11, 0x3

    aput v8, v7, v11

    const/4 v8, 0x4

    const/4 v11, 0x0

    aput v11, v7, v8

    const/4 v12, 0x5

    aput v11, v7, v12

    const/4 v12, 0x6

    aput v11, v7, v12

    const/4 v12, 0x7

    aput v11, v7, v12

    .line 596
    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 597
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 599
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 600
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v11, 0x33ffffff

    .line 601
    invoke-virtual {v7, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 602
    invoke-static {p0, v10}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v7, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 603
    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 604
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x22

    invoke-static {p0, v11}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {p0, v8}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-direct {v7, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 605
    iput v3, v7, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 606
    invoke-static {p0, v5}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v5

    iput v5, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 607
    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 609
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 610
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 612
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v7, 0x33000000

    .line 613
    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v7, 0xd

    .line 614
    invoke-static {p0, v7}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 615
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 618
    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->ensureLiveSlot(Landroid/app/Activity;)V

    if-nez v0, :cond_1

    move-object v6, v1

    goto :goto_1

    .line 619
    :cond_1
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v6

    :goto_1
    const/4 v7, 0x0

    const/4 v8, 0x1

    :goto_2
    if-lt v7, v10, :cond_6

    .line 639
    invoke-static {p0, v9}, Lcom/cloverchat/app/Accounts;->slot(Landroid/content/Context;I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-static {p0, v3}, Lcom/cloverchat/app/Accounts;->slot(Landroid/content/Context;I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_2

    const/4 v3, 0x0

    :cond_2
    if-eqz v3, :cond_4

    if-nez v8, :cond_3

    .line 642
    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->divider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->dividerParams(Landroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v5, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 644
    :cond_3
    new-instance v1, Lcom/cloverchat/app/Accounts$8;

    invoke-direct {v1, p0, v0}, Lcom/cloverchat/app/Accounts$8;-><init>(Landroid/app/Activity;Lcom/cloverchat/app/Store;)V

    invoke-static {p0, v1}, Lcom/cloverchat/app/Accounts;->addRow(Landroid/app/Activity;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    .line 648
    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->rowParams(Landroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 644
    invoke-virtual {v5, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 651
    :cond_4
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v3, -0x1

    .line 652
    invoke-direct {v0, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 651
    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 654
    invoke-virtual {v2, v4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 655
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 657
    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v9}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v4, 0x50

    .line 658
    invoke-virtual {v0, v4}, Landroid/view/Window;->setGravity(I)V

    .line 659
    invoke-virtual {v0, v3, v1}, Landroid/view/Window;->setLayout(II)V

    .line 662
    :cond_5
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    .line 663
    invoke-static {v2}, Lcom/cloverchat/app/Dlg;->fix(Landroid/app/Dialog;)V

    .line 664
    sput-object v2, Lcom/cloverchat/app/Accounts;->sheet:Landroid/app/Dialog;

    goto :goto_6

    .line 622
    :cond_6
    invoke-static {p0, v7}, Lcom/cloverchat/app/Accounts;->slot(Landroid/content/Context;I)Lorg/json/JSONObject;

    move-result-object v11

    if-nez v11, :cond_7

    goto :goto_5

    :cond_7
    if-nez v8, :cond_8

    .line 627
    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->divider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v8

    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->dividerParams(Landroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v5, v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_8
    if-eqz v6, :cond_9

    .line 629
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_9

    const-string v8, "uid"

    .line 630
    invoke-virtual {v11, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9

    const/4 v8, 0x1

    goto :goto_3

    :cond_9
    const/4 v8, 0x0

    :goto_3
    if-eqz v8, :cond_a

    const/4 v12, 0x0

    goto :goto_4

    .line 631
    :cond_a
    new-instance v12, Lcom/cloverchat/app/Accounts$7;

    invoke-direct {v12, p0, v0, v11}, Lcom/cloverchat/app/Accounts$7;-><init>(Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;)V

    :goto_4
    invoke-static {p0, v11, v8, v12}, Lcom/cloverchat/app/Accounts;->accountRow(Landroid/app/Activity;Lorg/json/JSONObject;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v8

    .line 635
    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->rowParams(Landroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    .line 631
    invoke-virtual {v5, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v8, 0x0

    :goto_5
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_2

    :catchall_0
    const-string v0, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u064a\u0641\u062a\u062d \u0627\u0644\u062d\u0633\u0627\u0628\u0627\u062a"

    .line 666
    invoke-static {p0, v0}, Lcom/cloverchat/app/Accounts;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    :goto_6
    return-void
.end method

.method static cleanParkedTokens(Landroid/content/Context;Ljava/lang/String;)V
    .locals 7

    const-string v0, ""

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    if-lt v1, v2, :cond_0

    goto :goto_2

    .line 406
    :cond_0
    :try_start_0
    invoke-static {p0, v1}, Lcom/cloverchat/app/Accounts;->slot(Landroid/content/Context;I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const-string v3, "uid"

    .line 410
    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 411
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    const-string v4, "idToken"

    .line 414
    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "refreshToken"

    .line 415
    invoke-virtual {v2, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 417
    new-instance v5, Ljava/lang/Thread;

    new-instance v6, Lcom/cloverchat/app/Accounts$5;

    invoke-direct {v6, v4, v2, v3}, Lcom/cloverchat/app/Accounts$5;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v5, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 429
    invoke-virtual {v5}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    :goto_2
    return-void
.end method

.method private static closeSheet()V
    .locals 1

    .line 573
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Accounts;->sheet:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 574
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    .line 578
    sput-object v0, Lcom/cloverchat/app/Accounts;->sheet:Landroid/app/Dialog;

    return-void
.end method

.method private static confirmRemove(Landroid/app/Activity;Lorg/json/JSONObject;)V
    .locals 3

    .line 1056
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1057
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0634\u064a\u0644 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/cloverchat/app/Accounts;->nameOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u061f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "\u0627\u0644\u062d\u0633\u0627\u0628 \u0647\u064a\u062a\u0634\u0627\u0644 \u0645\u0646 \u0627\u0644\u0645\u0648\u0628\u0627\u064a\u0644\u060c \u0648\u0647\u064a\u062a\u0648\u0642\u0641 \u0625\u0646\u0647 \u064a\u0648\u0635\u0644\u0647 \u0625\u0634\u0639\u0627\u0631. \u062a\u0642\u062f\u0631 \u062a\u0636\u064a\u0641\u0647 \u062a\u0627\u0646\u064a \u0628\u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644."

    .line 1058
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "\u0634\u064a\u0644"

    .line 1059
    new-instance v2, Lcom/cloverchat/app/Accounts$15;

    invoke-direct {v2, p0, p1}, Lcom/cloverchat/app/Accounts$15;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string p0, "\u0625\u0644\u063a\u0627\u0621"

    const/4 p1, 0x0

    .line 1065
    invoke-virtual {v0, p0, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1066
    invoke-static {v0}, Lcom/cloverchat/app/Dlg;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static copyOf(Ljava/util/Map;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 137
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    .line 141
    :cond_0
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2

    return-object v0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 142
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 143
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method static decode(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    const-string v0, ""

    const/4 v1, 0x0

    if-eqz p0, :cond_2

    .line 155
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 158
    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "uid"

    .line 159
    invoke-virtual {v2, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "refreshToken"

    invoke-virtual {v2, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    return-object v2

    :catchall_0
    :cond_2
    :goto_0
    return-object v1
.end method

.method private static divider(Landroid/content/Context;)Landroid/view/View;
    .locals 1

    .line 687
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const p0, 0xdffffff

    .line 689
    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    return-object v0
.end method

.method private static dividerParams(Landroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 679
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x1

    .line 680
    invoke-static {p0, v1}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v2, -0x1

    .line 679
    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xc

    .line 681
    invoke-static {p0, v1}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 682
    invoke-static {p0, v1}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    return-object v0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 1

    int-to-float v0, p1

    .line 1073
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    mul-float v0, v0, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr v0, p0

    float-to-int p0, v0

    return p0

    :catchall_0
    return p1
.end method

.method private static dropAccountFiles(Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    if-eqz p1, :cond_2

    .line 383
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "cloverchat_read"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "cloverchat_notify"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "cloverchat_contacts"

    const/4 v4, 0x2

    aput-object v2, v1, v4

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v0, :cond_1

    .line 395
    sget-object v0, Lcom/cloverchat/app/Cache;->INSTANCE:Lcom/cloverchat/app/Cache;

    invoke-virtual {v0, p0, p1}, Lcom/cloverchat/app/Cache;->clearAccount(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 388
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    aget-object v5, v1, v2

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "@"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 389
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    :cond_2
    :goto_1
    return-void
.end method

.method static encode(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    .line 150
    :cond_0
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static ensureLiveSlot(Landroid/app/Activity;)V
    .locals 3

    .line 891
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 892
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->signedIn()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 895
    :cond_0
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 896
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {p0, v1}, Lcom/cloverchat/app/Accounts;->slotOf(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_1

    goto :goto_1

    .line 899
    :cond_1
    invoke-static {v0}, Lcom/cloverchat/app/Accounts;->capture(Lcom/cloverchat/app/Store;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    if-lt v1, v2, :cond_3

    goto :goto_1

    .line 904
    :cond_3
    invoke-static {p0, v1}, Lcom/cloverchat/app/Accounts;->slot(Landroid/content/Context;I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_4

    .line 905
    invoke-static {p0, v1, v0}, Lcom/cloverchat/app/Accounts;->putSlot(Landroid/content/Context;ILorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    :cond_5
    :goto_1
    return-void
.end method

.method private static id(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    .line 460
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/4 p0, 0x0

    return p0
.end method

.method private static moveFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const/4 v0, 0x0

    .line 169
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "@"

    if-eqz p2, :cond_1

    .line 170
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    .line 171
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    .line 172
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 173
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 174
    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v3

    invoke-static {v3}, Lcom/cloverchat/app/Accounts;->copyOf(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_0

    .line 177
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 174
    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 175
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v5, v4}, Lcom/cloverchat/app/Accounts;->put(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 179
    :cond_1
    :goto_1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 180
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 181
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p3, :cond_3

    .line 182
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_3

    .line 183
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 184
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 185
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->copyOf(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_2

    .line 188
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_3

    .line 185
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 186
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p3, p2}, Lcom/cloverchat/app/Accounts;->put(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    :goto_3
    return-void
.end method

.method static moveState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    .line 127
    :goto_0
    sget-object v1, Lcom/cloverchat/app/Accounts;->PER_ACCOUNT:[Ljava/lang/String;

    array-length v2, v1

    if-lt v0, v2, :cond_0

    return-void

    .line 129
    :cond_0
    :try_start_0
    aget-object v1, v1, v0

    invoke-static {p0, v1, p1, p2}, Lcom/cloverchat/app/Accounts;->moveFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private static nameOf(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string v0, "profile"

    .line 113
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    const-string v0, ""

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    :try_start_1
    const-string v1, "name"

    .line 114
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 115
    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lez p0, :cond_2

    return-object v0

    :catchall_0
    :cond_2
    const-string p0, "\u062d\u0633\u0627\u0628 \u062a\u0627\u0646\u064a"

    return-object p0
.end method

.method private static other(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 4

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 83
    :cond_0
    invoke-static {p0, v0}, Lcom/cloverchat/app/Accounts;->slot(Landroid/content/Context;I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_1

    if-eqz p1, :cond_1

    const-string v2, "uid"

    const-string v3, ""

    .line 84
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method static phoneOf(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 4

    const-string v0, "@"

    const-string v1, ""

    if-nez p0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    const-string v2, "phone"

    .line 515
    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 516
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    return-object v2

    :cond_1
    const-string v2, "phoneNumber"

    .line 519
    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 520
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2

    return-object v2

    :cond_2
    const-string v2, "username"

    .line 523
    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 524
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4

    .line 525
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return-object p0

    :catchall_0
    :cond_4
    return-object v1
.end method

.method static phoneOfSlot(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    const-string v1, "phone"

    .line 550
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 551
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    return-object v1

    :cond_1
    const-string v1, "profile"

    .line 554
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->phoneOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method static photoOfSlot(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string v1, "profile"

    .line 562
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "photo"

    .line 563
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_1
    return-object v0
.end method

.method static probe(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    .line 917
    :try_start_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cloverchat/app/Accounts$12;

    invoke-direct {v1, p0, p1}, Lcom/cloverchat/app/Accounts$12;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 951
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static put(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2

    .line 193
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 194
    check-cast p2, Ljava/lang/String;

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 195
    :cond_0
    instance-of v0, p2, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    .line 196
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 197
    :cond_1
    instance-of v0, p2, Ljava/lang/Long;

    if-eqz v0, :cond_2

    .line 198
    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 199
    :cond_2
    instance-of v0, p2, Ljava/lang/Boolean;

    if-eqz v0, :cond_3

    .line 200
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 201
    :cond_3
    instance-of v0, p2, Ljava/lang/Float;

    if-eqz v0, :cond_4

    .line 202
    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_4
    if-eqz p2, :cond_5

    .line 204
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_5
    :goto_0
    return-void
.end method

.method private static put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 437
    :try_start_0
    new-instance v0, Ljava/net/URL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, ".json?auth="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const-string p2, "PUT"

    .line 438
    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 p2, 0x2710

    .line 439
    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 p2, 0x4e20

    .line 440
    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 p2, 0x1

    .line 441
    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-string p2, "content-type"

    const-string v0, "application/json"

    .line 442
    invoke-virtual {p0, p2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 443
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    const-string v0, "UTF-8"

    .line 444
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 445
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 446
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 p2, 0x190

    if-lt p1, p2, :cond_0

    .line 447
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 448
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    goto :goto_0

    .line 449
    :cond_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 450
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method private static putChecked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    .line 356
    :try_start_0
    new-instance v1, Ljava/net/URL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, ".json?auth="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const-string p2, "PUT"

    .line 357
    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 p2, 0x2710

    .line 358
    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 p2, 0x4e20

    .line 359
    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 p2, 0x1

    .line 360
    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-string v1, "content-type"

    const-string v2, "application/json"

    .line 361
    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 362
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    const-string v2, "UTF-8"

    .line 363
    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V

    .line 364
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 365
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v1, 0x190

    if-lt p1, v1, :cond_0

    .line 367
    :try_start_1
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 368
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    goto :goto_0

    .line 369
    :cond_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 370
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :cond_1
    :goto_0
    const/16 p0, 0xc8

    if-lt p1, p0, :cond_2

    const/16 p0, 0x12c

    if-ge p1, p0, :cond_2

    return p2

    :catchall_1
    :cond_2
    return v0
.end method

.method private static putSlot(Landroid/content/Context;ILorg/json/JSONObject;)V
    .locals 2

    .line 60
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "slot_"

    if-nez p2, :cond_0

    .line 62
    :try_start_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 64
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 66
    :goto_0
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void
.end method

.method private static registerToken(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 213
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-eqz p0, :cond_1

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 216
    :cond_0
    invoke-static {}, Lcom/google/firebase/messaging/FirebaseMessaging;->getInstance()Lcom/google/firebase/messaging/FirebaseMessaging;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/firebase/messaging/FirebaseMessaging;->getToken()Lcom/google/android/gms/tasks/Task;

    move-result-object p0

    .line 217
    new-instance v0, Lcom/cloverchat/app/Accounts$1;

    invoke-direct {v0, p1, p2}, Lcom/cloverchat/app/Accounts$1;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method private static remove(Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;)V
    .locals 5

    const-string v0, "uid"

    const-string v1, ""

    .line 1020
    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1021
    invoke-static {p0, v0}, Lcom/cloverchat/app/Accounts;->slotOf(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    const-string v3, "idToken"

    .line 1022
    invoke-virtual {p2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "refreshToken"

    .line 1023
    invoke-virtual {p2, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1024
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1031
    :cond_0
    new-instance p1, Lcom/cloverchat/app/Accounts$14;

    invoke-direct {p1, p0, v2, v0}, Lcom/cloverchat/app/Accounts$14;-><init>(Landroid/app/Activity;ILjava/lang/String;)V

    invoke-static {v0, v3, p2, p1}, Lcom/cloverchat/app/Accounts;->removeTokenWithRefresh(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/cloverchat/app/Accounts$TokenDone;)V

    return-void

    .line 1026
    :cond_1
    :goto_0
    invoke-static {}, Lcom/cloverchat/app/Accounts;->closeSheet()V

    return-void
.end method

.method private static removeToken(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 272
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/google/firebase/messaging/FirebaseMessaging;->getInstance()Lcom/google/firebase/messaging/FirebaseMessaging;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/firebase/messaging/FirebaseMessaging;->getToken()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    .line 273
    new-instance v1, Lcom/cloverchat/app/Accounts$2;

    invoke-direct {v1, p0, p1}, Lcom/cloverchat/app/Accounts$2;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method static removeTokenAsync(Ljava/lang/String;Ljava/lang/String;Lcom/cloverchat/app/Accounts$TokenDone;)V
    .locals 2

    .line 317
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cloverchat/app/Accounts$4;

    invoke-direct {v1, p0, p1, p2}, Lcom/cloverchat/app/Accounts$4;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/cloverchat/app/Accounts$TokenDone;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 351
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static removeTokenWithRefresh(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/cloverchat/app/Accounts$TokenDone;)V
    .locals 2

    .line 301
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cloverchat/app/Accounts$3;

    invoke-direct {v1, p1, p2, p0, p3}, Lcom/cloverchat/app/Accounts$3;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/cloverchat/app/Accounts$TokenDone;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 313
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static restart(Landroid/app/Activity;)V
    .locals 2

    .line 1081
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/cloverchat/app/ChatsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v1, 0x14008000

    .line 1082
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1083
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1087
    :catchall_0
    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method private static rowParams(Landroid/content/Context;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 673
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x4c

    .line 674
    invoke-static {p0, v1}, Lcom/cloverchat/app/Accounts;->dp(Landroid/content/Context;I)I

    move-result p0

    const/4 v1, -0x1

    .line 673
    invoke-direct {v0, v1, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method static secondaryOfSlot(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 4

    const-string v0, "@"

    if-nez p0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string v1, "profile"

    .line 535
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    const-string v2, ""

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    :try_start_1
    const-string v3, "username"

    .line 536
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 537
    :goto_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    .line 538
    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_2
    return-object v2

    .line 542
    :catchall_0
    :cond_3
    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->phoneOfSlot(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static setLabel(Landroid/app/Activity;Landroid/view/View;)V
    .locals 3

    .line 489
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    .line 490
    :cond_0
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v0

    .line 491
    :goto_0
    invoke-static {p0, v0}, Lcom/cloverchat/app/Accounts;->other(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_1

    const-string p0, "\u0625\u0636\u0627\u0641\u0629 \u062d\u0633\u0627\u0628 \u062a\u0627\u0646\u064a"

    goto :goto_1

    :cond_1
    const-string p0, "\u062a\u0628\u062f\u064a\u0644 \u0627\u0644\u062d\u0633\u0627\u0628\u0627\u062a"

    .line 494
    :goto_1
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4

    .line 495
    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 496
    :goto_2
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lt v0, v1, :cond_2

    goto :goto_3

    .line 497
    :cond_2
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 498
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_3

    .line 499
    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :catchall_0
    :cond_4
    :goto_3
    return-void
.end method

.method static slot(Landroid/content/Context;I)Lorg/json/JSONObject;
    .locals 4

    const-string v0, ""

    const/4 v1, 0x0

    .line 44
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "slot_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 45
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 48
    :cond_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "uid"

    .line 49
    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "refreshToken"

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    return-object p1

    :catchall_0
    :cond_2
    :goto_0
    return-object v1
.end method

.method private static slotOf(Landroid/content/Context;Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 73
    :cond_0
    invoke-static {p0, v0}, Lcom/cloverchat/app/Accounts;->slot(Landroid/content/Context;I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_1

    if-eqz p1, :cond_1

    const-string v2, "uid"

    const-string v3, ""

    .line 74
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private static store(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    const-string v0, "cloverchat_accounts"

    const/4 v1, 0x0

    .line 39
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static swap(Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;)V
    .locals 10

    const-string v0, ""

    const-string v1, "uid"

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 958
    :try_start_0
    invoke-virtual {p1}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 959
    invoke-virtual {p1}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 960
    invoke-static {}, Lcom/cloverchat/app/Accounts;->closeSheet()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    nop

    .line 965
    :cond_0
    invoke-static {p0}, Lcom/cloverchat/app/Accounts;->ensureLiveSlot(Landroid/app/Activity;)V

    .line 966
    invoke-static {p1}, Lcom/cloverchat/app/Accounts;->capture(Lcom/cloverchat/app/Store;)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_2

    if-eqz p1, :cond_1

    .line 968
    invoke-virtual {p1}, Lcom/cloverchat/app/Store;->signedIn()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u0642\u0631\u0627 \u062c\u0644\u0633\u0629 \u0627\u0644\u062d\u0633\u0627\u0628 \u062f\u0644\u0648\u0642\u062a\u064a. \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    goto :goto_0

    :cond_1
    const-string p1, "\u0645\u0641\u064a\u0634 \u062d\u0633\u0627\u0628 \u062f\u0627\u062e\u0644 \u0628\u064a\u0647 \u062f\u0644\u0648\u0642\u062a\u064a"

    :goto_0
    invoke-static {p0, p1}, Lcom/cloverchat/app/Accounts;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 972
    :cond_2
    invoke-virtual {v7, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/cloverchat/app/Accounts;->slotOf(Landroid/content/Context;Ljava/lang/String;)I

    move-result v8

    .line 973
    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/cloverchat/app/Accounts;->slotOf(Landroid/content/Context;Ljava/lang/String;)I

    move-result v9

    if-ltz v8, :cond_4

    if-ltz v9, :cond_4

    if-ne v8, v9, :cond_3

    goto :goto_1

    .line 980
    :cond_3
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cloverchat/app/Accounts$13;

    move-object v3, v1

    move-object v4, p2

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v3 .. v9}, Lcom/cloverchat/app/Accounts$13;-><init>(Lorg/json/JSONObject;Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;II)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1016
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_4
    :goto_1
    const-string p1, "\u0627\u0644\u062d\u0633\u0627\u0628 \u062f\u0647 \u0645\u0634 \u0645\u062d\u0641\u0648\u0638 \u0641\u064a \u0645\u0643\u0627\u0646\u0647. \u0627\u0641\u062a\u062d \u0627\u0644\u0634\u064a\u062a \u0648\u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    .line 976
    invoke-static {p0, p1}, Lcom/cloverchat/app/Accounts;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 1094
    :try_start_0
    invoke-static {p0, p1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static tokenKeyFor(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 237
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x18

    if-le v1, v2, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 238
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "android_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "[^A-Za-z0-9_-]"

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static tokenPathFor(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    if-eqz p0, :cond_2

    .line 242
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 245
    :cond_0
    invoke-static {p1}, Lcom/cloverchat/app/Accounts;->tokenKeyFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 246
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x8

    if-gt v1, v2, :cond_1

    return-object v0

    .line 249
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pushTokens/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_0
    return-object v0
.end method

.method public static wire(Lcom/cloverchat/app/ProfileActivity;)V
    .locals 2

    :try_start_0
    const-string v0, "btnSwitchAccount"

    .line 468
    invoke-static {p0, v0}, Lcom/cloverchat/app/Accounts;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 472
    :cond_0
    invoke-virtual {p0, v0}, Lcom/cloverchat/app/ProfileActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/16 v1, 0x8

    .line 477
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 478
    new-instance v1, Lcom/cloverchat/app/Accounts$6;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/Accounts$6;-><init>(Lcom/cloverchat/app/ProfileActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static writeToken(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 254
    :try_start_0
    invoke-static {p0, p2}, Lcom/cloverchat/app/Accounts;->tokenPathFor(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 255
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 258
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "token"

    .line 259
    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "platform"

    const-string v1, "android"

    .line 260
    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "at"

    .line 261
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p2, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 262
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "https://alamchat1-default-rtdb.firebaseio.com/"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2, p1}, Lcom/cloverchat/app/Accounts;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
