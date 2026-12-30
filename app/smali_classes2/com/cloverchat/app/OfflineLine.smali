.class public final Lcom/cloverchat/app/OfflineLine;
.super Ljava/lang/Object;
.source "OfflineLine.java"


# static fields
.field private static final TEXT:Ljava/lang/String; = "\u0645\u0641\u064a\u0634 \u0646\u062a \u062f\u0644\u0648\u0642\u062a\u064a"

.field private static final URL:Ljava/lang/String; = "https://firestore.googleapis.com/v1/projects/alamchat1/databases/(default)/documents"

.field private static bar:Landroid/widget/TextView;

.field private static born:J

.field private static volatile fails:I

.field private static handler:Landroid/os/Handler;

.field private static volatile probeDone:Z

.field private static volatile probeSeq:I

.field private static tick:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Landroid/app/Activity;)V
    .locals 0

    .line 66
    invoke-static {p0}, Lcom/cloverchat/app/OfflineLine;->attach(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1()Landroid/widget/TextView;
    .locals 1

    .line 29
    sget-object v0, Lcom/cloverchat/app/OfflineLine;->bar:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$10()Z
    .locals 1

    .line 246
    invoke-static {}, Lcom/cloverchat/app/OfflineLine;->answers()Z

    move-result v0

    return v0
.end method

.method static synthetic access$11(Z)V
    .locals 0

    .line 34
    sput-boolean p0, Lcom/cloverchat/app/OfflineLine;->probeDone:Z

    return-void
.end method

.method static synthetic access$2(Landroid/app/Activity;)Z
    .locals 0

    .line 291
    invoke-static {p0}, Lcom/cloverchat/app/OfflineLine;->offline(Landroid/app/Activity;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3(Landroid/app/Activity;Z)V
    .locals 0

    .line 167
    invoke-static {p0, p1}, Lcom/cloverchat/app/OfflineLine;->show(Landroid/app/Activity;Z)V

    return-void
.end method

.method static synthetic access$4(Landroid/app/Activity;)V
    .locals 0

    .line 190
    invoke-static {p0}, Lcom/cloverchat/app/OfflineLine;->probe(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$5()Landroid/os/Handler;
    .locals 1

    .line 30
    sget-object v0, Lcom/cloverchat/app/OfflineLine;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$6()I
    .locals 1

    .line 33
    sget v0, Lcom/cloverchat/app/OfflineLine;->probeSeq:I

    return v0
.end method

.method static synthetic access$7()Z
    .locals 1

    .line 34
    sget-boolean v0, Lcom/cloverchat/app/OfflineLine;->probeDone:Z

    return v0
.end method

.method static synthetic access$8()I
    .locals 1

    .line 35
    sget v0, Lcom/cloverchat/app/OfflineLine;->fails:I

    return v0
.end method

.method static synthetic access$9(I)V
    .locals 0

    .line 35
    sput p0, Lcom/cloverchat/app/OfflineLine;->fails:I

    return-void
.end method

.method private static answers()Z
    .locals 9

    const/4 v0, 0x0

    .line 249
    :try_start_0
    new-instance v1, Ljava/net/URL;

    const-string v2, "https://firestore.googleapis.com/v1/projects/alamchat1/databases/(default)/documents"

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 250
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v2, 0xfa0

    .line 251
    :try_start_1
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 252
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v2, "GET"

    .line 253
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v2, "Accept"

    const-string v3, "application/json"

    .line 254
    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const-string v3, ""
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    const/16 v4, 0x190

    if-lt v2, v4, :cond_0

    .line 259
    :try_start_2
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v4

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    :goto_0
    if-eqz v4, :cond_2

    const/16 v5, 0x40

    new-array v5, v5, [B

    .line 262
    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_1

    .line 264
    new-instance v7, Ljava/lang/String;

    const-string v8, "UTF-8"

    invoke-direct {v7, v5, v0, v6, v8}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 266
    :cond_1
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    :cond_2
    :goto_1
    const/16 v4, 0xc8

    if-lt v2, v4, :cond_3

    const/16 v4, 0x1f4

    if-ge v2, v4, :cond_3

    const/4 v4, 0x1

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    :goto_2
    const/16 v5, 0xa

    const/16 v6, 0x20

    .line 272
    :try_start_3
    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0xd

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x9

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    .line 273
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x28

    if-le v5, v6, :cond_4

    .line 274
    invoke-virtual {v3, v0, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :cond_4
    const-string v5, "OfflineLine"

    .line 276
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "probe code="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " head=["

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] real="

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-eqz v1, :cond_5

    .line 283
    :try_start_4
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_5
    return v4

    :catchall_2
    const/4 v1, 0x0

    :catchall_3
    if-eqz v1, :cond_6

    :try_start_5
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :catchall_4
    :cond_6
    return v0
.end method

.method private static attach(Landroid/app/Activity;)V
    .locals 8

    const-string v0, "OfflineLine"

    const v1, 0x1020002

    .line 68
    :try_start_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_6

    .line 69
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v2, 0x0

    .line 72
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 73
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_1

    move-object v1, v3

    check-cast v1, Landroid/view/ViewGroup;

    .line 75
    :cond_1
    sget-object v3, Lcom/cloverchat/app/OfflineLine;->bar:Landroid/widget/TextView;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-ne v3, v1, :cond_3

    .line 76
    invoke-static {p0}, Lcom/cloverchat/app/OfflineLine;->offline(Landroid/app/Activity;)Z

    move-result v1

    invoke-static {p0, v1}, Lcom/cloverchat/app/OfflineLine;->show(Landroid/app/Activity;Z)V

    .line 77
    sget-object v1, Lcom/cloverchat/app/OfflineLine;->tick:Ljava/lang/Runnable;

    if-nez v1, :cond_2

    .line 78
    invoke-static {p0}, Lcom/cloverchat/app/OfflineLine;->start(Landroid/app/Activity;)V

    :cond_2
    return-void

    .line 83
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sput-wide v3, Lcom/cloverchat/app/OfflineLine;->born:J

    .line 85
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "\u0645\u0641\u064a\u0634 \u0646\u062a \u062f\u0644\u0648\u0642\u062a\u064a"

    .line 86
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41400000    # 12.0f

    .line 87
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 88
    invoke-static {p0, v2}, Lcom/cloverchat/app/Faces;->face(Landroid/content/Context;Z)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v5, -0x604d52

    .line 89
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v5, 0x11

    .line 90
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    const v5, -0xe9dbe1

    .line 91
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 92
    invoke-static {v3, v4}, Lcom/cloverchat/app/OfflineLine;->dp(Landroid/view/View;F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v3, v6}, Lcom/cloverchat/app/OfflineLine;->dp(Landroid/view/View;F)I

    move-result v7

    invoke-static {v3, v4}, Lcom/cloverchat/app/OfflineLine;->dp(Landroid/view/View;F)I

    move-result v4

    invoke-static {v3, v6}, Lcom/cloverchat/app/OfflineLine;->dp(Landroid/view/View;F)I

    move-result v6

    invoke-virtual {v3, v5, v7, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v4, 0x8

    .line 93
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 95
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-lez v4, :cond_4

    const/4 v2, 0x1

    .line 96
    :cond_4
    instance-of v4, v1, Landroid/widget/LinearLayout;

    const/4 v5, -0x2

    const/4 v6, -0x1

    if-eqz v4, :cond_5

    .line 97
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 98
    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 97
    invoke-virtual {v1, v3, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 100
    :cond_5
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    .line 101
    invoke-direct {v2, v6, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 100
    invoke-virtual {v1, v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    :goto_0
    sput-object v3, Lcom/cloverchat/app/OfflineLine;->bar:Landroid/widget/TextView;

    .line 104
    invoke-static {p0}, Lcom/cloverchat/app/OfflineLine;->offline(Landroid/app/Activity;)Z

    move-result v2

    invoke-static {p0, v2}, Lcom/cloverchat/app/OfflineLine;->show(Landroid/app/Activity;Z)V

    .line 105
    invoke-static {p0}, Lcom/cloverchat/app/OfflineLine;->start(Landroid/app/Activity;)V

    .line 106
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "bar added, children="

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_6
    :goto_1
    return-void

    :catchall_0
    move-exception p0

    const-string v1, "bar not added"

    .line 108
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    return-void
.end method

.method static color(I)I
    .locals 3

    .line 315
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    const/16 v2, 0xff

    invoke-static {v2, v0, v1, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method private static dp(Landroid/view/View;F)I
    .locals 0

    .line 41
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

.method public static install(Landroid/app/Activity;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x1020002

    .line 49
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 53
    :cond_1
    new-instance v1, Lcom/cloverchat/app/OfflineLine$1;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/OfflineLine$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static offline(Landroid/app/Activity;)Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "connectivity"

    .line 293
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    if-nez p0, :cond_0

    return v0

    .line 297
    :cond_0
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    return v2

    .line 301
    :cond_1
    invoke-virtual {p0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    if-nez p0, :cond_2

    return v0

    :cond_2
    const/16 v1, 0xc

    .line 305
    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    const/16 v1, 0x10

    .line 308
    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    xor-int/2addr p0, v2

    return p0

    :catchall_0
    return v0
.end method

.method private static probe(Landroid/app/Activity;)V
    .locals 7

    .line 192
    :try_start_0
    sget v0, Lcom/cloverchat/app/OfflineLine;->probeSeq:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/cloverchat/app/OfflineLine;->probeSeq:I

    const/4 v1, 0x0

    .line 193
    sput-boolean v1, Lcom/cloverchat/app/OfflineLine;->probeDone:Z

    .line 194
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 196
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lcom/cloverchat/app/OfflineLine$4;

    invoke-direct {v4, v0, p0}, Lcom/cloverchat/app/OfflineLine$4;-><init>(ILandroid/app/Activity;)V

    const-wide/16 v5, 0x1770

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 210
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/cloverchat/app/OfflineLine$5;

    invoke-direct {v4, v0, v1, v2, p0}, Lcom/cloverchat/app/OfflineLine$5;-><init>(IJLandroid/app/Activity;)V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 241
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static set(Landroid/app/Activity;Z)V
    .locals 2

    .line 147
    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/cloverchat/app/OfflineLine$3;

    invoke-direct {v1, p0, p1}, Lcom/cloverchat/app/OfflineLine$3;-><init>(Landroid/app/Activity;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static show(Landroid/app/Activity;Z)V
    .locals 5

    .line 169
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/OfflineLine;->bar:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 172
    :cond_0
    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_1

    .line 173
    invoke-static {p0}, Lcom/cloverchat/app/OfflineLine;->install(Landroid/app/Activity;)V

    return-void

    :cond_1
    const/16 p0, 0x8

    if-eqz p1, :cond_2

    .line 176
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/cloverchat/app/OfflineLine;->born:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7d0

    cmp-long v4, v0, v2

    if-gez v4, :cond_2

    .line 178
    sget-object p1, Lcom/cloverchat/app/OfflineLine;->bar:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 181
    :cond_2
    sget-object v0, Lcom/cloverchat/app/OfflineLine;->bar:Landroid/widget/TextView;

    if-eqz p1, :cond_3

    const/4 p0, 0x0

    :cond_3
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static start(Landroid/app/Activity;)V
    .locals 3

    .line 114
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/OfflineLine;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/cloverchat/app/OfflineLine;->tick:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    .line 115
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 117
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/cloverchat/app/OfflineLine;->handler:Landroid/os/Handler;

    .line 118
    new-instance v0, Lcom/cloverchat/app/OfflineLine$2;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/OfflineLine$2;-><init>(Landroid/app/Activity;)V

    sput-object v0, Lcom/cloverchat/app/OfflineLine;->tick:Ljava/lang/Runnable;

    .line 139
    sget-object p0, Lcom/cloverchat/app/OfflineLine;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x9c4

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static stop()V
    .locals 2

    .line 159
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/OfflineLine;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/cloverchat/app/OfflineLine;->tick:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    .line 160
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    const/4 v0, 0x0

    .line 162
    sput-object v0, Lcom/cloverchat/app/OfflineLine;->tick:Ljava/lang/Runnable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
