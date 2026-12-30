.class public final Lcom/cloverchat/app/LinkedRows;
.super Ljava/lang/Object;
.source "LinkedRows.java"


# static fields
.field private static final API_KEY:Ljava/lang/String; = "AIzaSyABGafeXJFbW3ARrU6MJ7MNhsfj4ML-k-Y"

.field private static final LOOKUP:Ljava/lang/String; = "https://identitytoolkit.googleapis.com/v1/accounts:lookup?key="

.field private static final PREFS:Ljava/lang/String; = "cloverchat_linked"

.field private static final UNLINK_URL:Ljava/lang/String; = "https://cloverchat-unlink.eldinalam91.workers.dev/"

.field private static volatile authKnown:Z = false

.field private static volatile email:Ljava/lang/String; = ""

.field private static fetching:Z = false

.field private static volatile freshToken:Ljava/lang/String; = null

.field private static volatile ghLogin:Ljava/lang/String; = ""

.field private static volatile githubLinked:Z = false

.field private static githubText:Landroid/widget/TextView; = null

.field private static githubValue:Landroid/widget/TextView; = null

.field private static volatile googleLinked:Z = false

.field private static googleText:Landroid/widget/TextView; = null

.field private static googleValue:Landroid/widget/TextView; = null

.field private static hostRef:Landroid/widget/LinearLayout; = null

.field private static lastUid:Ljava/lang/String; = ""

.field private static volatile phone:Ljava/lang/String; = ""

.field private static refilling:Z

.field private static syncing:Z

.field private static volatile tgKnown:Z

.field private static volatile tgLinked:Z

.field private static tries:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lorg/json/JSONObject;Landroid/content/Context;)Z
    .locals 0

    .line 709
    invoke-static {p0, p1}, Lcom/cloverchat/app/LinkedRows;->take(Lorg/json/JSONObject;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1(Z)V
    .locals 0

    .line 24
    sput-boolean p0, Lcom/cloverchat/app/LinkedRows;->fetching:Z

    return-void
.end method

.method static synthetic access$10(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 0

    .line 567
    invoke-static {p0, p1}, Lcom/cloverchat/app/LinkedRows;->phoneTruth(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$11(Landroid/app/Activity;)V
    .locals 0

    .line 394
    invoke-static {p0}, Lcom/cloverchat/app/LinkedRows;->refillUi(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$12(Landroid/app/Activity;Lcom/cloverchat/app/Store;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 406
    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/LinkedRows;->authLookup(Landroid/app/Activity;Lcom/cloverchat/app/Store;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$13(Z)V
    .locals 0

    .line 224
    sput-boolean p0, Lcom/cloverchat/app/LinkedRows;->googleLinked:Z

    return-void
.end method

.method static synthetic access$14(Z)V
    .locals 0

    .line 225
    sput-boolean p0, Lcom/cloverchat/app/LinkedRows;->githubLinked:Z

    return-void
.end method

.method static synthetic access$15(Z)V
    .locals 0

    .line 223
    sput-boolean p0, Lcom/cloverchat/app/LinkedRows;->authKnown:Z

    return-void
.end method

.method static synthetic access$16(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZ)Z
    .locals 0

    .line 527
    invoke-static {p0, p1, p2, p3, p4}, Lcom/cloverchat/app/LinkedRows;->truth(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZ)Z

    move-result p0

    return p0
.end method

.method static synthetic access$17(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 451
    invoke-static {p0, p1}, Lcom/cloverchat/app/LinkedRows;->docFields(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$18()Ljava/lang/String;
    .locals 1

    .line 22
    sget-object v0, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$19()Z
    .locals 1

    .line 223
    sget-boolean v0, Lcom/cloverchat/app/LinkedRows;->authKnown:Z

    return v0
.end method

.method static synthetic access$2()V
    .locals 0

    .line 733
    invoke-static {}, Lcom/cloverchat/app/LinkedRows;->apply()V

    return-void
.end method

.method static synthetic access$20()Z
    .locals 1

    .line 224
    sget-boolean v0, Lcom/cloverchat/app/LinkedRows;->googleLinked:Z

    return v0
.end method

.method static synthetic access$21()Ljava/lang/String;
    .locals 1

    .line 23
    sget-object v0, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$22()Z
    .locals 1

    .line 225
    sget-boolean v0, Lcom/cloverchat/app/LinkedRows;->githubLinked:Z

    return v0
.end method

.method static synthetic access$23(Landroid/app/Activity;)V
    .locals 0

    .line 613
    invoke-static {p0}, Lcom/cloverchat/app/LinkedRows;->refill(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$24(Landroid/app/Activity;)V
    .locals 0

    .line 241
    invoke-static {p0}, Lcom/cloverchat/app/LinkedRows;->sync(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$25(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0

    .line 828
    invoke-static {p0, p1, p2, p3, p4}, Lcom/cloverchat/app/LinkedRows;->run(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$26(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0

    .line 789
    invoke-static {p0, p1}, Lcom/cloverchat/app/LinkedRows;->runPhone(Landroid/app/Activity;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$27(Landroid/widget/TextView;)V
    .locals 0

    .line 909
    invoke-static {p0}, Lcom/cloverchat/app/LinkedRows;->inline(Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$28(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0

    .line 756
    invoke-static {p0, p1, p2, p3, p4}, Lcom/cloverchat/app/LinkedRows;->unlink(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$29(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0

    .line 773
    invoke-static {p0, p1, p2, p3}, Lcom/cloverchat/app/LinkedRows;->unlinkPhone(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$3()I
    .locals 1

    .line 159
    sget v0, Lcom/cloverchat/app/LinkedRows;->tries:I

    return v0
.end method

.method static synthetic access$4(I)V
    .locals 0

    .line 159
    sput p0, Lcom/cloverchat/app/LinkedRows;->tries:I

    return-void
.end method

.method static synthetic access$5(Landroid/app/Activity;)V
    .locals 0

    .line 161
    invoke-static {p0}, Lcom/cloverchat/app/LinkedRows;->fetchOnce(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$6(Z)V
    .locals 0

    .line 220
    sput-boolean p0, Lcom/cloverchat/app/LinkedRows;->syncing:Z

    return-void
.end method

.method static synthetic access$7(Landroid/app/Activity;)V
    .locals 0

    .line 594
    invoke-static {p0}, Lcom/cloverchat/app/LinkedRows;->retry(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$8(Z)V
    .locals 0

    .line 226
    sput-boolean p0, Lcom/cloverchat/app/LinkedRows;->tgKnown:Z

    return-void
.end method

.method static synthetic access$9(Z)V
    .locals 0

    .line 227
    sput-boolean p0, Lcom/cloverchat/app/LinkedRows;->tgLinked:Z

    return-void
.end method

.method private static addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 3

    .line 671
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 672
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, -0x120a0c

    .line 673
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41500000    # 13.0f

    .line 674
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p2, "card_glass"

    const-string v1, "drawable"

    .line 675
    invoke-static {p0, p2, v1}, Lcom/cloverchat/app/LinkedRows;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 676
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 678
    invoke-static {p0, v1}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 679
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 680
    invoke-static {v0}, Lcom/cloverchat/app/LinkedRows;->decorate(Landroid/view/View;)V

    return-void
.end method

.method private static apply()V
    .locals 7

    .line 735
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/LinkedRows;->googleText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    const-string v1, "Google"

    .line 736
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 738
    :cond_0
    sget-object v0, Lcom/cloverchat/app/LinkedRows;->githubText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-string v1, "GitHub"

    .line 739
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 741
    :cond_1
    sget-object v0, Lcom/cloverchat/app/LinkedRows;->googleValue:Landroid/widget/TextView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    const/16 v2, 0x8

    const-string v3, ")"

    const-string v4, "("

    if-eqz v0, :cond_3

    .line 742
    :try_start_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v6, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 743
    sget-object v0, Lcom/cloverchat/app/LinkedRows;->googleValue:Landroid/widget/TextView;

    sget-object v5, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2

    const/4 v5, 0x0

    goto :goto_0

    :cond_2
    const/16 v5, 0x8

    :goto_0
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 745
    :cond_3
    sget-object v0, Lcom/cloverchat/app/LinkedRows;->githubValue:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 746
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 747
    sget-object v0, Lcom/cloverchat/app/LinkedRows;->githubValue:Landroid/widget/TextView;

    sget-object v3, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_4

    goto :goto_1

    :cond_4
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_5
    return-void
.end method

.method private static authLookup(Landroid/app/Activity;Lcom/cloverchat/app/Store;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 6

    const-string v0, "https://identitytoolkit.googleapis.com/v1/accounts:lookup?key="

    const-string v1, "idToken"

    .line 409
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "google_api_key"

    const-string v4, "string"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_0

    .line 411
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 412
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v2, :cond_0

    goto :goto_0

    :catchall_0
    :cond_0
    const-string p0, "AIzaSyABGafeXJFbW3ARrU6MJ7MNhsfj4ML-k-Y"

    .line 419
    :goto_0
    :try_start_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 420
    invoke-virtual {v2, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 421
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2}, Lcom/cloverchat/app/LinkedRows;->postJson(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    :catchall_1
    const/4 p2, 0x0

    if-nez p1, :cond_1

    move-object v2, p2

    goto :goto_1

    .line 424
    :cond_1
    :try_start_2
    invoke-virtual {p1}, Lcom/cloverchat/app/Store;->getRefreshToken()Ljava/lang/String;

    move-result-object v2

    :goto_1
    if-eqz v2, :cond_5

    .line 425
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2

    goto :goto_2

    .line 428
    :cond_2
    sget-object v3, Lcom/cloverchat/app/Fb;->INSTANCE:Lcom/cloverchat/app/Fb;

    invoke-virtual {v3, v2}, Lcom/cloverchat/app/Fb;->refresh(Ljava/lang/String;)Lcom/cloverchat/app/Fb$Sess;

    move-result-object v2

    if-nez v2, :cond_3

    return-object p2

    .line 432
    :cond_3
    invoke-virtual {v2}, Lcom/cloverchat/app/Fb$Sess;->getIdToken()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 433
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_4

    goto :goto_2

    .line 436
    :cond_4
    sput-object v3, Lcom/cloverchat/app/LinkedRows;->freshToken:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 438
    :try_start_3
    invoke-virtual {p1, v2}, Lcom/cloverchat/app/Store;->save(Lcom/cloverchat/app/Fb$Sess;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 441
    :catchall_2
    :try_start_4
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 442
    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 443
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/cloverchat/app/LinkedRows;->postJson(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    return-object p0

    :catchall_3
    :cond_5
    :goto_2
    return-object p2
.end method

.method private static clearPref(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    :try_start_0
    const-string v0, "cloverchat_linked"

    const/4 v1, 0x0

    .line 588
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {p0, p1}, Lcom/cloverchat/app/LinkedRows;->keyOf(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static decorate(Landroid/view/View;)V
    .locals 24

    move-object/from16 v0, p0

    const-string v1, "Telegram"

    const-string v2, "\u2705"

    const-string v3, "Google"

    .line 937
    instance-of v4, v0, Landroid/widget/TextView;

    if-nez v4, :cond_0

    return-void

    .line 940
    :cond_0
    move-object v4, v0

    check-cast v4, Landroid/widget/TextView;

    .line 941
    invoke-virtual {v4}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    if-nez v5, :cond_1

    .line 943
    new-instance v1, Lcom/cloverchat/app/LinkedRows$9;

    invoke-direct {v1, v0}, Lcom/cloverchat/app/LinkedRows$9;-><init>(Landroid/view/View;)V

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 956
    :cond_1
    :try_start_0
    check-cast v0, Landroid/widget/TextView;

    .line 957
    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 958
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 959
    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v6

    .line 960
    invoke-static {v6}, Lcom/cloverchat/app/LinkedRows;->uidOf(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    .line 961
    sget-object v8, Lcom/cloverchat/app/LinkedRows;->lastUid:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 962
    invoke-static {}, Lcom/cloverchat/app/LinkedRows;->reset()V

    .line 963
    sput-object v7, Lcom/cloverchat/app/LinkedRows;->lastUid:Ljava/lang/String;

    .line 965
    :cond_2
    invoke-static {v6}, Lcom/cloverchat/app/LinkedRows;->profile(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v7

    .line 966
    sget-object v8, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v9, "email"

    if-nez v8, :cond_3

    .line 967
    :try_start_1
    invoke-static {v6, v9}, Lcom/cloverchat/app/LinkedRows;->stored(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sput-object v8, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    .line 969
    :cond_3
    sget-object v8, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_4

    const-string v8, "gh"

    .line 970
    invoke-static {v6, v8}, Lcom/cloverchat/app/LinkedRows;->stored(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sput-object v8, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    .line 972
    :cond_4
    sget-object v8, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v10, ""

    if-nez v8, :cond_5

    .line 973
    :try_start_2
    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sput-object v8, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    .line 975
    :cond_5
    sget-object v8, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_6

    const-string v8, "ghLogin"

    .line 976
    invoke-virtual {v7, v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sput-object v7, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    .line 979
    :cond_6
    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    .line 983
    invoke-virtual {v5, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v9, "ic_telegram"

    const-string v11, "ic_google"

    const-string v12, "GitHub"

    if-eqz v8, :cond_8

    if-eqz v7, :cond_7

    .line 986
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v8, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    invoke-static {v8}, Lcom/cloverchat/app/LinkedRows;->paren(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 988
    sput-object v0, Lcom/cloverchat/app/LinkedRows;->googleText:Landroid/widget/TextView;

    move-object v14, v0

    move-object v8, v11

    goto/16 :goto_3

    :cond_7
    move-object v1, v5

    move-object v8, v11

    :goto_0
    const/4 v14, 0x0

    goto :goto_3

    .line 990
    :cond_8
    invoke-virtual {v5, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_a

    const-string v1, "ic_github"

    if-eqz v7, :cond_9

    .line 993
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v14, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    invoke-static {v14}, Lcom/cloverchat/app/LinkedRows;->paren(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 995
    sput-object v0, Lcom/cloverchat/app/LinkedRows;->githubText:Landroid/widget/TextView;

    move-object v14, v0

    move-object/from16 v23, v8

    move-object v8, v1

    move-object/from16 v1, v23

    goto :goto_3

    :cond_9
    move-object v8, v1

    move-object v1, v5

    goto :goto_0

    .line 997
    :cond_a
    invoke-virtual {v5, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_c

    const-string v8, "\u062a\u0644\u062c\u0631\u0627\u0645"

    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_b

    goto :goto_1

    :cond_b
    move-object v1, v5

    const/4 v8, 0x0

    goto :goto_0

    :cond_c
    :goto_1
    if-eqz v7, :cond_d

    .line 1000
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/cloverchat/app/LinkedRows;->phoneOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/cloverchat/app/LinkedRows;->paren(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_d
    move-object v1, v5

    :goto_2
    move-object v8, v9

    goto :goto_0

    .line 1004
    :goto_3
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x0

    .line 1005
    invoke-virtual {v15, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x11

    .line 1006
    invoke-virtual {v15, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v13, 0x1

    .line 1007
    invoke-virtual {v15, v13}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 1008
    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v15, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v13, 0x41600000    # 14.0f

    move-object/from16 v18, v10

    .line 1009
    invoke-static {v6, v13}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v13, 0x41500000    # 13.0f

    move-object/from16 v21, v4

    invoke-static {v6, v13}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static {v6, v13}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v13

    move-object/from16 v22, v9

    move-object/from16 v19, v11

    const/high16 v11, 0x41500000    # 13.0f

    invoke-static {v6, v11}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v15, v10, v4, v13, v9}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    const/high16 v4, 0x42500000    # 52.0f

    .line 1010
    invoke-static {v6, v4}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v15, v4}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 1011
    invoke-virtual {v0}, Landroid/widget/TextView;->getHeight()I

    move-result v4

    if-lez v4, :cond_e

    .line 1013
    invoke-virtual {v15, v4}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    :cond_e
    const-string v4, " ("

    .line 1017
    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_f

    const/4 v9, 0x0

    .line 1019
    invoke-virtual {v1, v9, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_f
    if-eqz v7, :cond_12

    .line 1023
    invoke-virtual {v5, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 1024
    sget-object v4, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    goto :goto_4

    .line 1025
    :cond_10
    invoke-virtual {v5, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_11

    .line 1026
    sget-object v4, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    goto :goto_4

    .line 1028
    :cond_11
    invoke-static {v5}, Lcom/cloverchat/app/LinkedRows;->phoneOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    :cond_12
    move-object/from16 v4, v18

    .line 1032
    :goto_4
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_13

    move-object/from16 v10, v18

    goto :goto_5

    :cond_13
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "(\u2066"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\u2069)"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1033
    :goto_5
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1034
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41500000    # 13.0f

    .line 1035
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x11

    .line 1036
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1037
    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/4 v1, 0x1

    .line 1039
    :try_start_4
    invoke-static {v6, v1}, Lcom/cloverchat/app/Faces;->face(Landroid/content/Context;Z)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1042
    :catchall_0
    :try_start_5
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1043
    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x41300000    # 11.0f

    .line 1044
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v9, 0x11

    .line 1045
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setGravity(I)V

    const v9, -0x5e4b4a

    .line 1046
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1047
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_14

    const/16 v9, 0x8

    .line 1048
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_14
    if-ne v14, v0, :cond_16

    .line 1051
    invoke-virtual {v5, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_15

    .line 1052
    sput-object v4, Lcom/cloverchat/app/LinkedRows;->googleText:Landroid/widget/TextView;

    .line 1053
    sput-object v1, Lcom/cloverchat/app/LinkedRows;->googleValue:Landroid/widget/TextView;

    goto :goto_6

    .line 1055
    :cond_15
    sput-object v4, Lcom/cloverchat/app/LinkedRows;->githubText:Landroid/widget/TextView;

    .line 1056
    sput-object v1, Lcom/cloverchat/app/LinkedRows;->githubValue:Landroid/widget/TextView;

    :cond_16
    :goto_6
    const/16 v5, 0x10

    if-eqz v8, :cond_17

    const-string v9, "drawable"

    .line 1061
    invoke-static {v6, v8, v9}, Lcom/cloverchat/app/LinkedRows;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    if-eqz v9, :cond_17

    .line 1063
    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1064
    invoke-virtual {v10, v9}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1065
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x41a00000    # 20.0f

    invoke-static {v6, v11}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v6, v11}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v9, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v11, 0x0

    .line 1066
    invoke-static {v6, v11}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    const/high16 v11, 0x41200000    # 10.0f

    .line 1067
    invoke-static {v6, v11}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1068
    iput v5, v9, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1069
    invoke-virtual {v15, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1072
    :cond_17
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 1073
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x11

    .line 1074
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1075
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x0

    .line 1076
    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1077
    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v10, 0x1

    .line 1078
    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 1079
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v10, -0x2

    if-eqz v7, :cond_18

    .line 1081
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1082
    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41500000    # 13.0f

    .line 1083
    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1084
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v14, 0x40a00000    # 5.0f

    .line 1086
    invoke-static {v6, v14}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1087
    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1088
    invoke-virtual {v11, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1090
    :cond_18
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1091
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1092
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    invoke-direct {v1, v11, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1093
    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1094
    invoke-virtual {v15, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v7, :cond_1d

    if-eqz v8, :cond_1d

    move-object/from16 v1, v22

    .line 1097
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c

    move-object/from16 v2, v19

    .line 1098
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_19

    const-string v5, "google.com"

    goto :goto_7

    :cond_19
    const-string v5, "github.com"

    :goto_7
    move-object/from16 v17, v5

    .line 1099
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    move-object/from16 v18, v3

    goto :goto_8

    :cond_1a
    move-object/from16 v18, v12

    .line 1102
    :goto_8
    instance-of v2, v6, Landroid/app/Activity;

    if-eqz v2, :cond_1b

    move-object v2, v6

    check-cast v2, Landroid/app/Activity;

    move-object/from16 v16, v2

    goto :goto_9

    :cond_1b
    const/16 v16, 0x0

    :goto_9
    if-eqz v16, :cond_1c

    const/4 v2, 0x1

    .line 1105
    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1106
    new-instance v2, Lcom/cloverchat/app/LinkedRows$10;

    move-object v3, v15

    move-object v15, v2

    move-object/from16 v19, v3

    move-object/from16 v20, v4

    invoke-direct/range {v15 .. v20}, Lcom/cloverchat/app/LinkedRows$10;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_a

    :cond_1c
    move-object v3, v15

    goto :goto_a

    :cond_1d
    move-object v3, v15

    move-object/from16 v1, v22

    :goto_a
    if-eqz v7, :cond_1f

    .line 1113
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 1115
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/cloverchat/app/LinkedRows;->phoneOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1116
    instance-of v2, v6, Landroid/app/Activity;

    if-eqz v2, :cond_1e

    move-object v13, v6

    check-cast v13, Landroid/app/Activity;

    goto :goto_b

    :cond_1e
    const/4 v13, 0x0

    :goto_b
    if-eqz v13, :cond_1f

    const/4 v2, 0x1

    .line 1118
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1119
    new-instance v2, Lcom/cloverchat/app/LinkedRows$11;

    invoke-direct {v2, v13, v1, v3, v4}, Lcom/cloverchat/app/LinkedRows$11;-><init>(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1f
    if-nez v7, :cond_20

    .line 1127
    invoke-virtual {v0}, Landroid/widget/TextView;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_20

    const/4 v1, 0x1

    .line 1128
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1129
    new-instance v1, Lcom/cloverchat/app/LinkedRows$12;

    invoke-direct {v1, v0}, Lcom/cloverchat/app/LinkedRows$12;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_20
    move-object/from16 v4, v21

    .line 1135
    invoke-virtual {v4, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    .line 1136
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 1137
    invoke-virtual {v4, v1}, Landroid/view/ViewGroup;->removeViewAt(I)V

    .line 1138
    invoke-virtual {v4, v3, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1140
    instance-of v0, v6, Landroid/app/Activity;

    if-eqz v0, :cond_21

    sget-boolean v0, Lcom/cloverchat/app/LinkedRows;->refilling:Z

    if-nez v0, :cond_21

    .line 1141
    check-cast v6, Landroid/app/Activity;

    invoke-static {v6}, Lcom/cloverchat/app/LinkedRows;->sync(Landroid/app/Activity;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    :cond_21
    return-void
.end method

.method private static docFields(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 11

    const-string v0, "users/"

    const/4 v1, 0x0

    .line 454
    :try_start_0
    sget-object v2, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, p1}, Lcom/cloverchat/app/Fs;->getDoc(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-object v2, v1

    .line 459
    :goto_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "email"

    const-string v5, "ghLogin"

    .line 460
    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    move-object v6, v1

    :goto_1
    const/4 v7, 0x2

    if-lt v5, v7, :cond_1

    if-nez v2, :cond_0

    if-nez v6, :cond_0

    return-object v1

    :cond_0
    return-object v3

    .line 462
    :cond_1
    aget-object v7, v4, v5

    const-string v8, ""

    if-nez v2, :cond_2

    move-object v9, v8

    goto :goto_2

    .line 463
    :cond_2
    invoke-virtual {v2, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 464
    :goto_2
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_5

    if-nez v6, :cond_3

    .line 467
    :try_start_1
    sget-object v6, Lcom/cloverchat/app/Rtdb;->INSTANCE:Lcom/cloverchat/app/Rtdb;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9, p1, v1}, Lcom/cloverchat/app/Rtdb;->getObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    .line 469
    :catchall_1
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    :cond_3
    :goto_3
    if-nez v6, :cond_4

    goto :goto_4

    .line 472
    :cond_4
    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_4
    move-object v9, v8

    .line 475
    :cond_5
    :try_start_2
    invoke-virtual {v3, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 34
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

.method private static fetchOnce(Landroid/app/Activity;)V
    .locals 4

    .line 162
    sget-boolean v0, Lcom/cloverchat/app/LinkedRows;->fetching:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 165
    sput-boolean v0, Lcom/cloverchat/app/LinkedRows;->fetching:Z

    .line 167
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 168
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 172
    :cond_1
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v1

    .line 173
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getIdToken()Ljava/lang/String;

    move-result-object v0

    .line 174
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/cloverchat/app/LinkedRows$1;

    invoke-direct {v3, v1, v0, p0}, Lcom/cloverchat/app/LinkedRows$1;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 211
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x0

    .line 169
    sput-boolean p0, Lcom/cloverchat/app/LinkedRows;->fetching:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_1
    return-void
.end method

.method public static fill(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 5

    if-eqz p0, :cond_14

    if-nez p1, :cond_0

    goto/16 :goto_a

    .line 634
    :cond_0
    :try_start_0
    sput-object p1, Lcom/cloverchat/app/LinkedRows;->hostRef:Landroid/widget/LinearLayout;

    .line 635
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 636
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    .line 637
    :cond_1
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->profile()Lorg/json/JSONObject;

    move-result-object v1

    .line 638
    :goto_0
    sget-object v2, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "email"

    const-string v4, ""

    if-nez v2, :cond_3

    if-nez v1, :cond_2

    move-object v2, v4

    goto :goto_1

    .line 639
    :cond_2
    :try_start_1
    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_1
    sput-object v2, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    .line 641
    :cond_3
    sget-object v2, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_4

    .line 642
    invoke-static {p0, v3}, Lcom/cloverchat/app/LinkedRows;->stored(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    .line 644
    :cond_4
    sget-object v2, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_6

    if-nez v1, :cond_5

    move-object v1, v4

    goto :goto_2

    :cond_5
    const-string v2, "ghLogin"

    .line 645
    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_2
    sput-object v1, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    .line 647
    :cond_6
    sget-object v1, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "gh"

    .line 648
    invoke-static {p0, v1}, Lcom/cloverchat/app/LinkedRows;->stored(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    .line 650
    :cond_7
    sget-object v1, Lcom/cloverchat/app/LinkedRows;->phone:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    if-eqz v0, :cond_9

    .line 651
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->cachedPhone()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_8

    goto :goto_3

    :cond_8
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->cachedPhone()Ljava/lang/String;

    move-result-object v4

    :cond_9
    :goto_3
    sput-object v4, Lcom/cloverchat/app/LinkedRows;->phone:Ljava/lang/String;

    .line 653
    :cond_a
    sget-boolean v0, Lcom/cloverchat/app/LinkedRows;->authKnown:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_b

    sget-boolean v0, Lcom/cloverchat/app/LinkedRows;->googleLinked:Z

    goto :goto_4

    :cond_b
    sget-object v0, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_4

    :cond_c
    const/4 v0, 0x0

    .line 654
    :goto_4
    sget-boolean v3, Lcom/cloverchat/app/LinkedRows;->authKnown:Z

    if-eqz v3, :cond_d

    sget-boolean v3, Lcom/cloverchat/app/LinkedRows;->githubLinked:Z

    goto :goto_5

    :cond_d
    sget-object v3, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_e

    const/4 v3, 0x1

    goto :goto_5

    :cond_e
    const/4 v3, 0x0

    .line 655
    :goto_5
    sget-boolean v4, Lcom/cloverchat/app/LinkedRows;->tgKnown:Z

    if-eqz v4, :cond_f

    sget-boolean v1, Lcom/cloverchat/app/LinkedRows;->tgLinked:Z

    goto :goto_6

    :cond_f
    sget-object v4, Lcom/cloverchat/app/LinkedRows;->phone:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_10

    goto :goto_6

    :cond_10
    const/4 v1, 0x0

    :goto_6
    if-eqz v0, :cond_11

    const-string v0, "\u2705 Google \u2014 \u0645\u0631\u062a\u0628\u0637"

    goto :goto_7

    :cond_11
    const-string v0, "\u0631\u0628\u0637 Google"

    .line 656
    :goto_7
    invoke-static {p0, p1, v0}, Lcom/cloverchat/app/LinkedRows;->addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    if-eqz v3, :cond_12

    const-string v0, "\u2705 GitHub \u2014 \u0645\u0631\u062a\u0628\u0637"

    goto :goto_8

    :cond_12
    const-string v0, "\u0631\u0628\u0637 GitHub"

    .line 658
    :goto_8
    invoke-static {p0, p1, v0}, Lcom/cloverchat/app/LinkedRows;->addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    if-eqz v1, :cond_13

    .line 661
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u2705 \u062a\u0644\u062c\u0631\u0627\u0645 \u0627\u0644\u0645\u0631\u062a\u0628\u0637: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/cloverchat/app/LinkedRows;->phone:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    :cond_13
    const-string v0, "\u0631\u0628\u0637 Telegram"

    .line 660
    :goto_9
    invoke-static {p0, p1, v0}, Lcom/cloverchat/app/LinkedRows;->addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 663
    sget-boolean p1, Lcom/cloverchat/app/LinkedRows;->refilling:Z

    if-nez p1, :cond_14

    .line 664
    invoke-static {p0}, Lcom/cloverchat/app/LinkedRows;->sync(Landroid/app/Activity;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_14
    :goto_a
    return-void
.end method

.method public static forget(Landroid/content/Context;)V
    .locals 4

    .line 92
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/LinkedRows;->uidOf(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "cloverchat_linked"

    const/4 v2, 0x0

    .line 94
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 95
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 96
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "email:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "gh:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_0
    const-string v0, "email"

    .line 98
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "gh"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 99
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    :catchall_0
    invoke-static {}, Lcom/cloverchat/app/LinkedRows;->reset()V

    return-void
.end method

.method private static inline(Landroid/widget/TextView;)V
    .locals 9

    const-string v0, "Telegram"

    const-string v1, "GitHub"

    const-string v2, "Google"

    .line 911
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 912
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "\u2705"

    .line 913
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    .line 916
    invoke-virtual {v4, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v7, "drawable"

    const/4 v8, 0x0

    if-eqz v6, :cond_1

    :try_start_1
    const-string v0, "ic_google"

    .line 917
    invoke-static {v3, v0, v7}, Lcom/cloverchat/app/LinkedRows;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v5, :cond_0

    .line 918
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    invoke-static {v2}, Lcom/cloverchat/app/LinkedRows;->paren(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_0
    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 919
    :cond_1
    invoke-virtual {v4, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v0, "ic_github"

    .line 920
    invoke-static {v3, v0, v7}, Lcom/cloverchat/app/LinkedRows;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v5, :cond_2

    .line 921
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    invoke-static {v1}, Lcom/cloverchat/app/LinkedRows;->paren(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_2
    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 922
    :cond_3
    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "\u062a\u0644\u062c\u0631\u0627\u0645"

    invoke-virtual {v4, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    goto :goto_1

    :cond_5
    :goto_0
    const-string v1, "ic_telegram"

    .line 923
    invoke-static {v3, v1, v7}, Lcom/cloverchat/app/LinkedRows;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v5, :cond_6

    .line 924
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/cloverchat/app/LinkedRows;->phoneOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/cloverchat/app/LinkedRows;->paren(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_6
    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move v0, v1

    :goto_1
    if-eqz v5, :cond_7

    const-string v1, "ic_check_green"

    .line 927
    invoke-static {v3, v1, v7}, Lcom/cloverchat/app/LinkedRows;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    goto :goto_2

    :cond_7
    const/4 v1, 0x0

    .line 929
    :goto_2
    invoke-virtual {p0, v0, v8, v1, v8}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    const/high16 v0, 0x41000000    # 8.0f

    .line 930
    invoke-static {v3, v0}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 931
    invoke-static {p0}, Lcom/cloverchat/app/Faces;->bold(Landroid/widget/TextView;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void
.end method

.method private static keyOf(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 107
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    .line 108
    :cond_0
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    .line 109
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_1
    return-object p1
.end method

.method private static makeChip(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 6

    .line 685
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "\u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u0631\u0628\u0637"

    .line 686
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 687
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x1

    .line 688
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v2, 0x11

    .line 689
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    const v2, -0xaa1663

    .line 690
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 692
    :try_start_0
    invoke-static {p0, v1}, Lcom/cloverchat/app/Faces;->face(Landroid/content/Context;Z)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 695
    :catchall_0
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v3, 0x1a18cf79

    .line 696
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x41c00000    # 24.0f

    .line 697
    invoke-static {p0, v3}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 698
    invoke-static {p0, v3}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v3

    const v4, 0x6618cf79

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 699
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 700
    invoke-static {p0, v2}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {p0, v4}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v4}, Lcom/cloverchat/app/LinkedRows;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, v3, v5, v2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 701
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 702
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 703
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, " \u2014 \u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u0631\u0628\u0637"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 704
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private static paren(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    .line 133
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 134
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " (\u2066"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u2069)"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method private static phoneOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const-string v0, ""

    const/16 v1, 0x2b

    .line 139
    :try_start_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_0

    return-object v0

    .line 143
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 144
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v2, v4, :cond_1

    goto :goto_1

    .line 145
    :cond_1
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v1, :cond_4

    const/16 v5, 0x30

    if-lt v4, v5, :cond_2

    const/16 v5, 0x39

    if-le v4, v5, :cond_4

    :cond_2
    const/16 v5, 0x20

    if-ne v4, v5, :cond_3

    goto :goto_2

    .line 152
    :cond_3
    :goto_1
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 147
    :cond_4
    :goto_2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    return-object v0
.end method

.method private static phoneTruth(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    const-string v0, ""

    const/4 v1, 0x0

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    .line 569
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 570
    :goto_0
    sget-object v2, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v2, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object p0

    if-nez p0, :cond_1

    return v1

    .line 574
    :cond_1
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->cachedPhone()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->cachedPhone()Ljava/lang/String;

    move-result-object v0

    .line 575
    :goto_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/cloverchat/app/LinkedRows;->phone:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    return v1

    .line 578
    :cond_3
    sput-object p1, Lcom/cloverchat/app/LinkedRows;->phone:Ljava/lang/String;

    .line 579
    invoke-virtual {p0, p1}, Lcom/cloverchat/app/Store;->savePhone(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    return v1
.end method

.method private static postJson(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 487
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    :try_start_0
    const-string v0, "POST"

    .line 489
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v0, 0x2ee0

    .line 490
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 491
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v0, 0x1

    .line 492
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-string v0, "Content-Type"

    const-string v1, "application/json; charset=utf-8"

    .line 493
    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 494
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 495
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v0, 0x190

    if-lt p1, v0, :cond_0

    .line 496
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lcom/cloverchat/app/LinkedRows;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xc8

    if-lt p1, v1, :cond_1

    const/16 v1, 0x12c

    if-ge p1, v1, :cond_1

    .line 500
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 503
    :try_start_1
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-object p1

    .line 498
    :cond_1
    :try_start_2
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "HTTP "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    .line 503
    :try_start_3
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 506
    :catchall_2
    throw p1
.end method

.method private static profile(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 1

    .line 47
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 48
    :cond_0
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->profile()Lorg/json/JSONObject;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_1

    .line 49
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object p0

    .line 51
    :catchall_0
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 513
    :cond_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 516
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-gtz v2, :cond_1

    .line 520
    :try_start_0
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 523
    :catchall_0
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0

    :cond_1
    const/4 v3, 0x0

    .line 517
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0
.end method

.method private static refill(Landroid/app/Activity;)V
    .locals 2

    .line 614
    sget-object v0, Lcom/cloverchat/app/LinkedRows;->hostRef:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 616
    invoke-static {}, Lcom/cloverchat/app/LinkedRows;->apply()V

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 619
    sput-boolean v1, Lcom/cloverchat/app/LinkedRows;->refilling:Z

    const/4 v1, 0x0

    .line 621
    :try_start_0
    invoke-static {p0, v0}, Lcom/cloverchat/app/LinkedRows;->fill(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 624
    :catchall_0
    sput-boolean v1, Lcom/cloverchat/app/LinkedRows;->refilling:Z

    return-void
.end method

.method private static refillUi(Landroid/app/Activity;)V
    .locals 1

    .line 396
    :try_start_0
    new-instance v0, Lcom/cloverchat/app/LinkedRows$3;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/LinkedRows$3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static remember(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p2, :cond_0

    .line 125
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const-string v0, "cloverchat_linked"

    const/4 v1, 0x0

    .line 126
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {p0, p1}, Lcom/cloverchat/app/LinkedRows;->keyOf(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 39
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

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

.method public static reset()V
    .locals 2

    const-string v0, ""

    .line 62
    sput-object v0, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    .line 63
    sput-object v0, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    .line 64
    sput-object v0, Lcom/cloverchat/app/LinkedRows;->phone:Ljava/lang/String;

    const/4 v0, 0x0

    .line 65
    sput-boolean v0, Lcom/cloverchat/app/LinkedRows;->authKnown:Z

    .line 66
    sput-boolean v0, Lcom/cloverchat/app/LinkedRows;->googleLinked:Z

    .line 67
    sput-boolean v0, Lcom/cloverchat/app/LinkedRows;->githubLinked:Z

    .line 68
    sput-boolean v0, Lcom/cloverchat/app/LinkedRows;->tgKnown:Z

    .line 69
    sput-boolean v0, Lcom/cloverchat/app/LinkedRows;->tgLinked:Z

    const/4 v1, 0x0

    .line 70
    sput-object v1, Lcom/cloverchat/app/LinkedRows;->freshToken:Ljava/lang/String;

    .line 71
    sput-boolean v0, Lcom/cloverchat/app/LinkedRows;->fetching:Z

    .line 72
    sput v0, Lcom/cloverchat/app/LinkedRows;->tries:I

    .line 73
    sput-object v1, Lcom/cloverchat/app/LinkedRows;->googleText:Landroid/widget/TextView;

    .line 74
    sput-object v1, Lcom/cloverchat/app/LinkedRows;->githubText:Landroid/widget/TextView;

    .line 75
    sput-object v1, Lcom/cloverchat/app/LinkedRows;->googleValue:Landroid/widget/TextView;

    .line 76
    sput-object v1, Lcom/cloverchat/app/LinkedRows;->githubValue:Landroid/widget/TextView;

    return-void
.end method

.method private static retry(Landroid/app/Activity;)V
    .locals 2

    .line 595
    sget v0, Lcom/cloverchat/app/LinkedRows;->tries:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 598
    sput v0, Lcom/cloverchat/app/LinkedRows;->tries:I

    .line 600
    :try_start_0
    new-instance v0, Lcom/cloverchat/app/LinkedRows$4;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/LinkedRows$4;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method private static run(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 9

    .line 830
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 834
    :cond_0
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getIdToken()Ljava/lang/String;

    move-result-object v2

    .line 835
    new-instance v0, Ljava/lang/Thread;

    new-instance v8, Lcom/cloverchat/app/LinkedRows$8;

    move-object v1, v8

    move-object v3, p1

    move-object v4, p0

    move-object v5, p4

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lcom/cloverchat/app/LinkedRows$8;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-direct {v0, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 905
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static runPhone(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 3

    .line 790
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 794
    :cond_0
    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getIdToken()Ljava/lang/String;

    move-result-object v0

    .line 795
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/cloverchat/app/LinkedRows$7;

    invoke-direct {v2, v0, p0, p1}, Lcom/cloverchat/app/LinkedRows$7;-><init>(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 825
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static stored(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    :try_start_0
    const-string v1, "cloverchat_linked"

    const/4 v2, 0x0

    .line 117
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-static {p0, p1}, Lcom/cloverchat/app/LinkedRows;->keyOf(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method private static sync(Landroid/app/Activity;)V
    .locals 5

    .line 242
    sget-boolean v0, Lcom/cloverchat/app/LinkedRows;->syncing:Z

    if-nez v0, :cond_4

    if-nez p0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x1

    .line 245
    sput-boolean v0, Lcom/cloverchat/app/LinkedRows;->syncing:Z

    const/4 v0, 0x0

    .line 247
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v1, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 248
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    :goto_0
    const-string v2, ""

    .line 249
    :goto_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_3

    .line 250
    sput-boolean v0, Lcom/cloverchat/app/LinkedRows;->syncing:Z

    .line 251
    invoke-static {p0}, Lcom/cloverchat/app/LinkedRows;->retry(Landroid/app/Activity;)V

    return-void

    .line 255
    :cond_3
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/cloverchat/app/LinkedRows$2;

    invoke-direct {v4, v1, p0, v2}, Lcom/cloverchat/app/LinkedRows$2;-><init>(Lcom/cloverchat/app/Store;Landroid/app/Activity;Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 387
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 389
    :catchall_0
    sput-boolean v0, Lcom/cloverchat/app/LinkedRows;->syncing:Z

    :cond_4
    :goto_2
    return-void
.end method

.method private static take(Lorg/json/JSONObject;Landroid/content/Context;)Z
    .locals 5

    const-string v0, ""

    const-string v1, "email"

    const/4 v2, 0x0

    if-nez p0, :cond_0

    return v2

    .line 715
    :cond_0
    :try_start_0
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "ghLogin"

    .line 716
    invoke-virtual {p0, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 717
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v4, 0x1

    if-lez v0, :cond_1

    .line 718
    sput-object v3, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    .line 719
    invoke-static {p1, v1, v3}, Lcom/cloverchat/app/LinkedRows;->remember(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 722
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 723
    sput-object p0, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    const-string v0, "gh"

    .line 724
    invoke-static {p1, v0, p0}, Lcom/cloverchat/app/LinkedRows;->remember(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_2
    move v4, v2

    :goto_0
    return v4
.end method

.method private static truth(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZ)Z
    .locals 4

    const-string v0, ""

    const/4 v1, 0x0

    if-nez p2, :cond_0

    move-object p2, v0

    goto :goto_0

    .line 529
    :cond_0
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 530
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    if-nez p4, :cond_1

    return v1

    :cond_1
    if-eqz p3, :cond_2

    .line 533
    sget-object p4, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    goto :goto_1

    :cond_2
    sget-object p4, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    :goto_1
    if-eqz p3, :cond_3

    .line 535
    sput-object p2, Lcom/cloverchat/app/LinkedRows;->email:Ljava/lang/String;

    goto :goto_2

    .line 537
    :cond_3
    sput-object p2, Lcom/cloverchat/app/LinkedRows;->ghLogin:Ljava/lang/String;

    .line 539
    :goto_2
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4

    .line 540
    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/LinkedRows;->remember(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 542
    :cond_4
    invoke-static {p0, p1}, Lcom/cloverchat/app/LinkedRows;->clearPref(Landroid/content/Context;Ljava/lang/String;)V

    :goto_3
    if-nez p4, :cond_5

    goto :goto_4

    :cond_5
    move-object v0, p4

    .line 544
    :goto_4
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p4, 0x1

    if-eqz p1, :cond_6

    const/4 p1, 0x0

    goto :goto_5

    :cond_6
    const/4 p1, 0x1

    .line 545
    :goto_5
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 547
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->profile()Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_7

    .line 548
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    goto :goto_6

    :cond_7
    new-instance v2, Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    :goto_6
    if-eqz p3, :cond_8

    const-string p3, "email"

    goto :goto_7

    :cond_8
    const-string p3, "ghLogin"

    .line 550
    :goto_7
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_9

    .line 551
    invoke-virtual {v2, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_8

    .line 553
    :cond_9
    invoke-virtual {v2, p3}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :goto_8
    if-eqz v0, :cond_a

    .line 555
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_b

    .line 556
    :cond_a
    invoke-virtual {p0, v2}, Lcom/cloverchat/app/Store;->saveProfile(Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_9

    :cond_b
    move p4, p1

    :goto_9
    return p4

    :catchall_0
    return v1
.end method

.method private static uidOf(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    .line 81
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v1, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 82
    :cond_0
    invoke-virtual {p0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, p0

    :catchall_0
    :goto_1
    return-object v0
.end method

.method private static unlink(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 9

    .line 759
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 760
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0645\u062a\u0623\u0643\u062f \u0625\u0646\u0643 \u0639\u0627\u064a\u0632 \u062a\u0644\u063a\u064a \u0631\u0628\u0637 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u061f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v2, 0x0

    .line 761
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v1, "\u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u0631\u0628\u0637"

    .line 762
    new-instance v8, Lcom/cloverchat/app/LinkedRows$5;

    move-object v2, v8

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/cloverchat/app/LinkedRows$5;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 767
    invoke-static {v0}, Lcom/cloverchat/app/Dlg;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static unlinkPhone(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 1

    .line 776
    :try_start_0
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p2, "\u0645\u062a\u0623\u0643\u062f \u0625\u0646\u0643 \u0639\u0627\u064a\u0632 \u062a\u0644\u063a\u064a \u0631\u0628\u0637 Telegram\u061f"

    .line 777
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string p2, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v0, 0x0

    .line 778
    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string p2, "\u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u0631\u0628\u0637"

    .line 779
    new-instance v0, Lcom/cloverchat/app/LinkedRows$6;

    invoke-direct {v0, p0, p3}, Lcom/cloverchat/app/LinkedRows$6;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 784
    invoke-static {p1}, Lcom/cloverchat/app/Dlg;->show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
