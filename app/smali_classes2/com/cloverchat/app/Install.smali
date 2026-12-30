.class public final Lcom/cloverchat/app/Install;
.super Ljava/lang/Object;
.source "Install.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cloverchat/app/Install$Progress;
    }
.end annotation


# static fields
.field static volatile alt:Ljava/lang/String; = ""

.field static volatile cancelled:Z = false

.field private static volatile conn:Ljava/net/HttpURLConnection; = null

.field static volatile expectMd5:Ljava/lang/String; = ""

.field static volatile expectSize:J

.field private static volatile running:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Z)V
    .locals 0

    .line 25
    sput-boolean p0, Lcom/cloverchat/app/Install;->running:Z

    return-void
.end method

.method static synthetic access$1(Ljava/net/HttpURLConnection;)V
    .locals 0

    .line 48
    sput-object p0, Lcom/cloverchat/app/Install;->conn:Ljava/net/HttpURLConnection;

    return-void
.end method

.method static bytesText(J)Ljava/lang/String;
    .locals 4

    const-wide/32 v0, 0x100000

    cmp-long v2, p0, v0

    if-ltz v2, :cond_0

    .line 408
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    long-to-double p0, p0

    const-wide/high16 v2, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v2

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    const/4 p1, 0x0

    aput-object p0, v1, p1

    const-string p0, "%.1f \u0645.\u0628"

    invoke-static {v0, p0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/cloverchat/app/Install;->iso(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 410
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-wide/16 v1, 0x400

    div-long/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, " \u0643.\u0628"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/cloverchat/app/Install;->iso(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static canInstall(Landroid/app/Activity;)Z
    .locals 3

    const/4 v0, 0x1

    .line 554
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    .line 555
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_0
    return v0
.end method

.method public static cancel()V
    .locals 1

    const/4 v0, 0x1

    .line 168
    sput-boolean v0, Lcom/cloverchat/app/Install;->cancelled:Z

    .line 170
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Install;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    .line 172
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method static download(Ljava/lang/String;Ljava/io/File;Landroid/app/Activity;Landroid/widget/ProgressBar;Landroid/widget/TextView;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 421
    new-instance v0, Lcom/cloverchat/app/Install$2;

    invoke-direct {v0, p2, p3, p4}, Lcom/cloverchat/app/Install$2;-><init>(Landroid/app/Activity;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    .line 456
    invoke-static {p0, p1, v0, p2}, Lcom/cloverchat/app/Install;->download(Ljava/lang/String;Ljava/io/File;Lcom/cloverchat/app/Install$Progress;Landroid/app/Activity;)I

    move-result p0

    return p0
.end method

.method static download(Ljava/lang/String;Ljava/io/File;Lcom/cloverchat/app/Install$Progress;Landroid/app/Activity;)I
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_0

    .line 464
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v4

    goto :goto_0

    :cond_0
    move-wide v4, v2

    .line 465
    :goto_0
    new-instance v6, Ljava/net/URL;

    move-object/from16 v7, p0

    invoke-direct {v6, v7}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v6

    check-cast v6, Ljava/net/HttpURLConnection;

    const/16 v7, 0x3a98

    .line 466
    invoke-virtual {v6, v7}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v7, 0x7530

    .line 467
    invoke-virtual {v6, v7}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v7, 0x1

    .line 468
    invoke-virtual {v6, v7}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v8, "User-Agent"

    const-string v9, "CloverChat"

    .line 469
    invoke-virtual {v6, v8, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    cmp-long v8, v4, v2

    if-lez v8, :cond_1

    .line 471
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "bytes="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, "-"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "Range"

    invoke-virtual {v6, v10, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 473
    :cond_1
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v9

    const/16 v10, 0x1a0

    if-ne v9, v10, :cond_2

    .line 476
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    return v10

    :cond_2
    const/16 v10, 0xce

    const/16 v11, 0xc8

    if-eq v9, v11, :cond_3

    if-eq v9, v10, :cond_3

    .line 480
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    return v9

    :cond_3
    const/4 v12, 0x0

    if-ne v9, v10, :cond_4

    if-lez v8, :cond_4

    goto :goto_1

    :cond_4
    const/4 v7, 0x0

    :goto_1
    if-nez v7, :cond_5

    move-wide v4, v2

    .line 489
    :cond_5
    :try_start_0
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 491
    :catchall_0
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v8

    int-to-long v8, v8

    :goto_2
    cmp-long v10, v8, v2

    if-lez v10, :cond_6

    add-long/2addr v8, v4

    .line 496
    :cond_6
    sput-object v6, Lcom/cloverchat/app/Install;->conn:Ljava/net/HttpURLConnection;

    .line 497
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    .line 498
    new-instance v13, Ljava/io/FileOutputStream;

    invoke-direct {v13, v0, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const/high16 v0, 0x10000

    new-array v0, v0, [B

    if-eqz v1, :cond_7

    .line 505
    invoke-interface {v1, v4, v5, v8, v9}, Lcom/cloverchat/app/Install$Progress;->on(JJ)V

    :cond_7
    move-wide v15, v2

    const/4 v14, -0x1

    .line 507
    :goto_3
    invoke-virtual {v10, v0}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-gtz v7, :cond_8

    goto :goto_4

    .line 508
    :cond_8
    sget-boolean v17, Lcom/cloverchat/app/Install;->cancelled:Z

    if-eqz v17, :cond_b

    .line 537
    :goto_4
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->flush()V

    .line 538
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V

    .line 539
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    .line 540
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    if-eqz v1, :cond_9

    cmp-long v0, v8, v2

    if-lez v0, :cond_9

    .line 542
    invoke-interface {v1, v4, v5, v8, v9}, Lcom/cloverchat/app/Install$Progress;->on(JJ)V

    .line 544
    :cond_9
    sget-boolean v0, Lcom/cloverchat/app/Install;->cancelled:Z

    if-nez v0, :cond_a

    cmp-long v0, v8, v2

    if-lez v0, :cond_a

    cmp-long v0, v4, v8

    if-eqz v0, :cond_a

    const/4 v0, -0x3

    return v0

    :cond_a
    return v11

    .line 511
    :cond_b
    invoke-static {}, Lcom/cloverchat/app/Prefetch;->yielding()Z

    move-result v17

    if-eqz v17, :cond_c

    .line 513
    :try_start_1
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->flush()V

    .line 514
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 518
    :catchall_1
    :try_start_2
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 521
    :catchall_2
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    const/16 v0, 0x1f3

    return v0

    .line 524
    :cond_c
    invoke-virtual {v13, v0, v12, v7}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v11, v7

    add-long/2addr v4, v11

    if-nez v1, :cond_d

    goto :goto_6

    .line 529
    :cond_d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    cmp-long v7, v8, v2

    if-lez v7, :cond_e

    const-wide/16 v18, 0x64

    mul-long v18, v18, v4

    .line 530
    div-long v2, v18, v8

    long-to-int v3, v2

    goto :goto_5

    :cond_e
    const/4 v3, -0x1

    :goto_5
    if-ne v3, v14, :cond_10

    sub-long v18, v11, v15

    const-wide/16 v20, 0xfa

    cmp-long v2, v18, v20

    if-ltz v2, :cond_f

    goto :goto_7

    :cond_f
    :goto_6
    const-wide/16 v2, 0x0

    const/16 v11, 0xc8

    const/4 v12, 0x0

    goto :goto_3

    .line 534
    :cond_10
    :goto_7
    invoke-interface {v1, v4, v5, v8, v9}, Lcom/cloverchat/app/Install$Progress;->on(JJ)V

    move v14, v3

    move-wide v15, v11

    goto :goto_6
.end method

.method static expectFor(Ljava/lang/String;)J
    .locals 2

    if-eqz p0, :cond_1

    .line 43
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/cloverchat/app/Install;->expectMd5:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 46
    :cond_0
    sget-wide v0, Lcom/cloverchat/app/Install;->expectSize:J

    return-wide v0

    :cond_1
    :goto_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method static fetch(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ProgressBar;Landroid/widget/TextView;)Ljava/lang/String;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    .line 300
    invoke-static/range {p0 .. p0}, Lcom/cloverchat/app/Prefetch;->ready(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v5

    .line 301
    invoke-static/range {p0 .. p0}, Lcom/cloverchat/app/Prefetch;->part(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v6

    .line 306
    invoke-static {v0, v2}, Lcom/cloverchat/app/Prefetch;->partMatches(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v7

    const/4 v8, 0x1

    xor-int/2addr v7, v8

    const/4 v9, 0x0

    move-object v10, v9

    :goto_0
    const/4 v11, 0x2

    if-le v8, v11, :cond_1

    .line 378
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0641\u0634\u0644 \u0645\u0631\u062a\u064a\u0646 \u2014 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v10, :cond_0

    const-string v10, "\u0627\u0644\u0645\u0644\u0641 \u0645\u0634 \u0645\u0637\u0627\u0628\u0642"

    :cond_0
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ". \u0627\u062a\u0623\u0643\u062f \u0645\u0646 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0648\u0627\u0636\u063a\u0637 \u062a\u062d\u062f\u064a\u062b \u062a\u0627\u0646\u064a."

    .line 379
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 378
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v10, 0x0

    if-eqz v7, :cond_2

    .line 309
    invoke-static {v6}, Lcom/cloverchat/app/Install;->wipe(Ljava/io/File;)V

    .line 310
    invoke-static {v0, v2}, Lcom/cloverchat/app/Prefetch;->writeMeta(Landroid/app/Activity;Ljava/lang/String;)V

    const/4 v7, 0x0

    .line 313
    :cond_2
    invoke-static {v5}, Lcom/cloverchat/app/Install;->wipe(Ljava/io/File;)V

    if-eqz v3, :cond_3

    .line 316
    :try_start_0
    invoke-virtual {v3, v10}, Landroid/widget/ProgressBar;->setProgress(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    const/16 v10, 0x1a0

    const/16 v11, 0xc8

    .line 322
    :try_start_1
    invoke-static {v1, v6, v0, v3, v4}, Lcom/cloverchat/app/Install;->download(Ljava/lang/String;Ljava/io/File;Landroid/app/Activity;Landroid/widget/ProgressBar;Landroid/widget/TextView;)I

    move-result v12

    if-eq v12, v11, :cond_4

    if-eq v12, v10, :cond_4

    .line 323
    sget-boolean v13, Lcom/cloverchat/app/Install;->cancelled:Z

    if-nez v13, :cond_4

    .line 324
    sget-object v13, Lcom/cloverchat/app/Install;->alt:Ljava/lang/String;

    if-eqz v13, :cond_4

    .line 325
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_4

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_4

    .line 327
    invoke-static {v13, v6, v0, v3, v4}, Lcom/cloverchat/app/Install;->download(Ljava/lang/String;Ljava/io/File;Landroid/app/Activity;Landroid/widget/ProgressBar;Landroid/widget/TextView;)I

    move-result v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    const/4 v12, -0x1

    .line 333
    :cond_4
    :goto_1
    sget-boolean v13, Lcom/cloverchat/app/Install;->cancelled:Z

    if-eqz v13, :cond_5

    .line 334
    invoke-static {v6}, Lcom/cloverchat/app/Install;->wipe(Ljava/io/File;)V

    .line 335
    invoke-static/range {p0 .. p0}, Lcom/cloverchat/app/DownNotif;->stop(Landroid/content/Context;)V

    return-object v9

    :cond_5
    if-eq v12, v11, :cond_9

    const/4 v11, -0x3

    if-ne v12, v11, :cond_6

    const-string v11, "\u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0648\u0642\u0641 \u0641\u064a \u0627\u0644\u0646\u0635"

    goto :goto_2

    :cond_6
    const/4 v11, -0x2

    if-ne v12, v11, :cond_7

    const-string v11, "\u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0642\u0637\u0639 \u0648\u0627\u0644\u0645\u0644\u0641 \u0646\u0627\u0642\u0635"

    goto :goto_2

    .line 341
    :cond_7
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "\u0627\u0644\u0645\u0648\u0642\u0639 \u0631\u062f "

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :goto_2
    if-ne v12, v10, :cond_8

    .line 345
    invoke-static {v6}, Lcom/cloverchat/app/Install;->wipe(Ljava/io/File;)V

    :cond_8
    move-object v10, v11

    goto :goto_4

    .line 349
    :cond_9
    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v10

    .line 350
    invoke-static/range {p2 .. p2}, Lcom/cloverchat/app/Install;->expectFor(Ljava/lang/String;)J

    move-result-wide v12

    const-wide/16 v14, 0x0

    cmp-long v16, v12, v14

    if-lez v16, :cond_a

    cmp-long v14, v10, v12

    if-eqz v14, :cond_a

    .line 352
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "\u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0644\u064a \u0646\u0632\u0644 "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v10, v11}, Lcom/cloverchat/app/Install;->bytesText(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " \u0648\u0627\u0644\u0645\u0641\u0631\u0648\u0636 "

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v12, v13}, Lcom/cloverchat/app/Install;->bytesText(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 353
    invoke-static {v6}, Lcom/cloverchat/app/Install;->wipe(Ljava/io/File;)V

    goto :goto_4

    :cond_a
    if-eqz v2, :cond_b

    .line 356
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_b

    .line 359
    :try_start_2
    invoke-static {v6}, Lcom/cloverchat/app/Install;->md5(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    const-string v10, ""

    .line 363
    :goto_3
    invoke-virtual {v10, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_b

    .line 365
    invoke-static {v6}, Lcom/cloverchat/app/Install;->wipe(Ljava/io/File;)V

    const-string v10, "\u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0644\u064a \u0646\u0632\u0644 \u0645\u0634 \u0645\u0637\u0627\u0628\u0642 \u0644\u0644\u0628\u0635\u0645\u0629"

    goto :goto_4

    .line 369
    :cond_b
    invoke-virtual {v6, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v10

    if-nez v10, :cond_c

    .line 371
    invoke-static {v6}, Lcom/cloverchat/app/Install;->wipe(Ljava/io/File;)V

    const-string v10, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u062d\u0641\u0638 \u0627\u0644\u0645\u0644\u0641"

    :goto_4
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    .line 374
    :cond_c
    invoke-static {v0, v2}, Lcom/cloverchat/app/Prefetch;->markDone(Landroid/app/Activity;Ljava/lang/String;)V

    .line 375
    invoke-static/range {p0 .. p0}, Lcom/cloverchat/app/DownNotif;->done(Landroid/content/Context;)V

    return-object v9
.end method

.method public static hasFile(Landroid/app/Activity;)Z
    .locals 5

    const/4 v0, 0x0

    .line 84
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/Prefetch;->ready(Landroid/app/Activity;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 85
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_0
    return v0
.end method

.method public static hasVerified(Landroid/app/Activity;Ljava/lang/String;)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 60
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/Prefetch;->ready(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v1

    .line 61
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x1

    if-eqz p1, :cond_5

    .line 64
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 67
    :cond_2
    invoke-static {p0, p1}, Lcom/cloverchat/app/Prefetch;->readyFor(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    return v2

    .line 70
    :cond_3
    invoke-static {v1}, Lcom/cloverchat/app/Install;->md5(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 71
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 72
    invoke-static {p0, p1}, Lcom/cloverchat/app/Prefetch;->markDone(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v2

    :cond_4
    return v0

    :cond_5
    :goto_0
    return v2

    :catchall_0
    :cond_6
    :goto_1
    return v0
.end method

.method public static installNow(Landroid/app/Activity;)Ljava/lang/String;
    .locals 17

    move-object/from16 v1, p0

    const-string v0, "session "

    const-string v2, ": "

    .line 93
    invoke-static/range {p0 .. p0}, Lcom/cloverchat/app/Prefetch;->ready(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v3

    .line 94
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "tap path="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " size="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " canInstall="

    .line 95
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p0 .. p0}, Lcom/cloverchat/app/Install;->canInstall(Landroid/app/Activity;)Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " sdk="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "InstallTap"

    .line 94
    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v4, v6, v8

    if-gtz v4, :cond_0

    goto/16 :goto_4

    .line 102
    :cond_0
    :try_start_0
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v6, 0x1a

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-lt v4, v6, :cond_2

    .line 104
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object v4

    .line 106
    new-instance v6, Landroid/content/pm/PackageInstaller$SessionParams;

    invoke-direct {v6, v9}, Landroid/content/pm/PackageInstaller$SessionParams;-><init>(I)V

    .line 108
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/content/pm/PackageInstaller$SessionParams;->setAppPackageName(Ljava/lang/String;)V

    .line 109
    invoke-virtual {v4, v6}, Landroid/content/pm/PackageInstaller;->createSession(Landroid/content/pm/PackageInstaller$SessionParams;)I

    move-result v6

    .line 110
    invoke-virtual {v4, v6}, Landroid/content/pm/PackageInstaller;->openSession(I)Landroid/content/pm/PackageInstaller$Session;

    move-result-object v4

    .line 111
    new-instance v14, Ljava/io/FileInputStream;

    invoke-direct {v14, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v11, "base.apk"

    const-wide/16 v12, 0x0

    .line 112
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v15

    move-object v10, v4

    move-object v9, v14

    move-wide v14, v15

    invoke-virtual/range {v10 .. v15}, Landroid/content/pm/PackageInstaller$Session;->openWrite(Ljava/lang/String;JJ)Ljava/io/OutputStream;

    move-result-object v10

    const/high16 v11, 0x10000

    new-array v11, v11, [B

    .line 115
    :goto_0
    invoke-virtual {v9, v11}, Ljava/io/InputStream;->read([B)I

    move-result v12

    if-gtz v12, :cond_1

    .line 118
    invoke-virtual {v4, v10}, Landroid/content/pm/PackageInstaller$Session;->fsync(Ljava/io/OutputStream;)V

    .line 119
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V

    .line 120
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    .line 122
    new-instance v9, Landroid/content/Intent;

    const-string v10, "com.cloverchat.app.INSTALL_RESULT"

    invoke-direct {v9, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 123
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v9

    const-string v10, "session"

    .line 124
    invoke-virtual {v9, v10, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v9

    const/high16 v10, 0xa000000

    .line 121
    invoke-static {v1, v6, v9, v10}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v9

    .line 127
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " committing "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v11, " bytes"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    invoke-virtual {v9}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v9

    invoke-virtual {v4, v9}, Landroid/content/pm/PackageInstaller$Session;->commit(Landroid/content/IntentSender;)V

    .line 129
    invoke-virtual {v4}, Landroid/content/pm/PackageInstaller$Session;->close()V

    .line 130
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " committed"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v7

    .line 116
    :cond_1
    invoke-virtual {v10, v11, v8, v12}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 133
    :try_start_2
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "session failed: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    const-string v0, "com.cloverchat.app.fileprovider"

    .line 136
    invoke-static {v1, v0, v3}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 137
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.VIEW"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v4, "application/vnd.android.package-archive"

    .line 138
    invoke-virtual {v3, v0, v4}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v4, 0x1

    .line 139
    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v4, 0x10000000

    .line 140
    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 142
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 143
    invoke-virtual {v4, v3, v8}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v4

    .line 144
    :goto_1
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-lt v8, v6, :cond_3

    goto :goto_3

    .line 145
    :cond_3
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/ResolveInfo;

    iget-object v6, v6, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v9, "com.google.android.packageinstaller"

    .line 146
    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    const-string v9, "com.android.packageinstaller"

    .line 147
    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    const-string v9, "com.samsung.android.packageinstaller"

    .line 148
    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 149
    :cond_5
    :goto_2
    invoke-virtual {v3, v6}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 153
    :goto_3
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "intent fallback package="

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " uri="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    invoke-virtual {v1, v3}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object v7

    :catchall_1
    move-exception v0

    .line 157
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "intent failed: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 158
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 159
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_6

    .line 160
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 162
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u0641\u062a\u062d \u0627\u0644\u0645\u062b\u0628\u0651\u062a \u2014 "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 97
    :cond_7
    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "no file at the tap: path="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "\u0645\u0641\u064a\u0634 \u0645\u0644\u0641 \u062a\u062d\u062f\u064a\u062b \u062c\u0627\u0647\u0632 \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632\u060c \u0627\u0636\u063a\u0637 \u062a\u062d\u062f\u064a\u062b \u062a\u0627\u0646\u064a"

    return-object v0
.end method

.method public static isRunning()Z
    .locals 1

    .line 51
    sget-boolean v0, Lcom/cloverchat/app/Install;->running:Z

    return v0
.end method

.method static iso(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 393
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u2066"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u2069"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static md5(Ljava/io/File;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "MD5"

    .line 577
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 578
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 p0, 0x2000

    new-array p0, p0, [B

    .line 581
    :goto_0
    invoke-virtual {v1, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    const/4 v3, 0x0

    if-gtz v2, :cond_2

    .line 584
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 585
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v4

    .line 586
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 587
    :goto_1
    array-length p0, v4

    if-lt v3, p0, :cond_0

    .line 594
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 588
    :cond_0
    aget-byte p0, v4, v3

    and-int/lit16 p0, p0, 0xff

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    .line 589
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const/16 v0, 0x30

    .line 590
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 592
    :cond_1
    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 582
    :cond_2
    invoke-virtual {v0, p0, v3, v2}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_0
.end method

.method static openInstallSettings(Landroid/app/Activity;)V
    .locals 3

    .line 566
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 567
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 568
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 569
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 570
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method static progressLine(IJJ)Ljava/lang/String;
    .locals 5

    const-wide/16 v0, 0x0

    const-string v2, " \u00b7 "

    const-string v3, "%"

    cmp-long v4, p3, v0

    if-gtz v4, :cond_0

    .line 399
    new-instance p3, Ljava/lang/StringBuilder;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p4, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/cloverchat/app/Install;->iso(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p3, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1, p2}, Lcom/cloverchat/app/Install;->bytesText(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 401
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/cloverchat/app/Install;->iso(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1, p2}, Lcom/cloverchat/app/Install;->bytesText(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u0645\u0646 "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3, p4}, Lcom/cloverchat/app/Install;->bytesText(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static setExpect(Ljava/lang/String;J)V
    .locals 0

    if-nez p0, :cond_0

    const-string p0, ""

    .line 38
    :cond_0
    sput-object p0, Lcom/cloverchat/app/Install;->expectMd5:Ljava/lang/String;

    .line 39
    sput-wide p1, Lcom/cloverchat/app/Install;->expectSize:J

    return-void
.end method

.method public static start(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 7

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 180
    invoke-static/range {v0 .. v6}, Lcom/cloverchat/app/Install;->start(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    return-void
.end method

.method public static start(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 10

    move-object v6, p4

    move-object v4, p5

    move-object/from16 v5, p6

    const/4 v0, 0x0

    .line 186
    sput-boolean v0, Lcom/cloverchat/app/Install;->cancelled:Z

    const/4 v1, 0x1

    .line 187
    sput-boolean v1, Lcom/cloverchat/app/Install;->running:Z

    .line 189
    :try_start_0
    invoke-virtual {p4, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    const-string v1, "\u0625\u0644\u063a\u0627\u0621"

    .line 190
    invoke-virtual {p4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :goto_0
    const-string v1, "\u062c\u0627\u0631\u064d \u062a\u0646\u0632\u064a\u0644 \u0627\u0644\u062a\u062d\u062f\u064a\u062b\u2026"

    move-object v7, p3

    .line 193
    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v4, :cond_0

    .line 196
    :try_start_1
    invoke-virtual {p5, v0}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 197
    invoke-virtual {p5, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 198
    invoke-virtual {p5, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    nop

    :cond_0
    :goto_1
    if-eqz v5, :cond_1

    const-wide/16 v1, 0x0

    .line 204
    :try_start_2
    invoke-static {v0, v1, v2, v1, v2}, Lcom/cloverchat/app/Install;->progressLine(IJJ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    nop

    :cond_1
    :goto_2
    if-eqz v4, :cond_2

    .line 210
    :try_start_3
    invoke-virtual {p5}, Landroid/widget/ProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v0, v0, Lcom/cloverchat/app/Stripes;

    if-eqz v0, :cond_2

    .line 211
    invoke-virtual {p5}, Landroid/widget/ProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Lcom/cloverchat/app/Stripes;

    invoke-static {p5, v0}, Lcom/cloverchat/app/StripeAnim;->start(Landroid/view/View;Lcom/cloverchat/app/Stripes;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 215
    :catchall_3
    :cond_2
    new-instance v8, Ljava/lang/Thread;

    new-instance v9, Lcom/cloverchat/app/Install$1;

    move-object v0, v9

    move-object v1, p0

    move-object v2, p2

    move-object v3, p1

    move-object v4, p5

    move-object/from16 v5, p6

    move-object v6, p4

    move-object v7, p3

    invoke-direct/range {v0 .. v7}, Lcom/cloverchat/app/Install$1;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-direct {v8, v9}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 291
    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static wipe(Ljava/io/File;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 384
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 385
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
