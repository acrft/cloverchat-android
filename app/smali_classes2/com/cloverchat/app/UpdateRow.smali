.class public final Lcom/cloverchat/app/UpdateRow;
.super Ljava/lang/Object;
.source "UpdateRow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cloverchat/app/UpdateRow$Result;
    }
.end annotation


# static fields
.field static final API:Ljava/lang/String; = "https://api.github.com/repos/acrft/cloverchat-android/releases/latest"

.field private static final KEY_OK:Ljava/lang/String; = "upd_ok_at"

.field private static final MANIFEST:Ljava/lang/String; = "https://cloverchat.github.io/update.json"

.field private static final PREFS:Ljava/lang/String; = "cloverchat_ui"

.field private static final UPD_NOTIF_ID:I = 0x5550

.field static apiUrl:Ljava/lang/String; = "https://api.github.com/repos/acrft/cloverchat-android/releases/latest"

.field private static volatile autoAt:J = 0x0L

.field private static volatile autoChecked:Z = false

.field static volatile ghCode:I = 0x0

.field private static volatile kicked:Z = false

.field static volatile lastCode:I = 0x0

.field static volatile manifestUrl:Ljava/lang/String; = "https://cloverchat.github.io/update.json"

.field private static volatile pending:Ljava/lang/String; = null

.field private static volatile pendingAlt:Ljava/lang/String; = ""

.field private static volatile pendingMd5:Ljava/lang/String; = ""

.field private static volatile pendingName:Ljava/lang/String; = ""

.field private static volatile pendingSize:J = 0x0L

.field private static volatile pendingUrl:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0()Ljava/lang/String;
    .locals 1

    .line 29
    sget-object v0, Lcom/cloverchat/app/UpdateRow;->pendingMd5:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1()Ljava/lang/String;
    .locals 1

    .line 26
    sget-object v0, Lcom/cloverchat/app/UpdateRow;->pending:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$10(J)V
    .locals 0

    .line 30
    sput-wide p0, Lcom/cloverchat/app/UpdateRow;->pendingSize:J

    return-void
.end method

.method static synthetic access$11()Ljava/lang/String;
    .locals 1

    .line 31
    sget-object v0, Lcom/cloverchat/app/UpdateRow;->pendingName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2()Ljava/lang/String;
    .locals 1

    .line 28
    sget-object v0, Lcom/cloverchat/app/UpdateRow;->pendingAlt:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3()J
    .locals 2

    .line 30
    sget-wide v0, Lcom/cloverchat/app/UpdateRow;->pendingSize:J

    return-wide v0
.end method

.method static synthetic access$4()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Lcom/cloverchat/app/UpdateRow;->pendingUrl:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$5(Ljava/lang/String;)V
    .locals 0

    .line 26
    sput-object p0, Lcom/cloverchat/app/UpdateRow;->pending:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$6(Ljava/lang/String;)V
    .locals 0

    .line 27
    sput-object p0, Lcom/cloverchat/app/UpdateRow;->pendingUrl:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$7(Ljava/lang/String;)V
    .locals 0

    .line 29
    sput-object p0, Lcom/cloverchat/app/UpdateRow;->pendingMd5:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$8(Ljava/lang/String;)V
    .locals 0

    .line 31
    sput-object p0, Lcom/cloverchat/app/UpdateRow;->pendingName:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$9(Ljava/lang/String;)V
    .locals 0

    .line 28
    sput-object p0, Lcom/cloverchat/app/UpdateRow;->pendingAlt:Ljava/lang/String;

    return-void
.end method

.method static afterCancel(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 2

    const-string v0, ""

    const/4 v1, 0x0

    .line 412
    :try_start_0
    sput-object v1, Lcom/cloverchat/app/UpdateRow;->pending:Ljava/lang/String;

    .line 413
    sput-object v0, Lcom/cloverchat/app/UpdateRow;->pendingUrl:Ljava/lang/String;

    .line 414
    sput-object v0, Lcom/cloverchat/app/UpdateRow;->pendingAlt:Ljava/lang/String;

    .line 415
    sput-object v0, Lcom/cloverchat/app/UpdateRow;->pendingMd5:Ljava/lang/String;

    .line 416
    sput-object v0, Lcom/cloverchat/app/UpdateRow;->pendingName:Ljava/lang/String;

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p3, :cond_0

    .line 418
    invoke-virtual {p3, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 419
    invoke-virtual {p3, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_0
    if-eqz p4, :cond_1

    .line 422
    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    if-eqz p1, :cond_2

    const-string p3, "\u0645\u0641\u064a\u0634 \u062a\u0646\u0632\u064a\u0644 \u0634\u063a\u0627\u0644 \u2014 \u0627\u0644\u062a\u062d\u062f\u064a\u062b \u0644\u0633\u0647 \u0645\u062a\u0627\u062d\u060c \u0627\u0636\u063a\u0637 \u062a\u062d\u0642\u0642"

    .line 425
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    if-eqz p2, :cond_3

    const-string p1, "\u062a\u062d\u0642\u0642"

    .line 428
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 429
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 431
    :cond_3
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "upd_new"

    .line 432
    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 433
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 434
    invoke-static {p0}, Lcom/cloverchat/app/Nav;->refresh(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static arm(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 202
    invoke-static/range {v0 .. v5}, Lcom/cloverchat/app/UpdateRow;->arm(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    return-void
.end method

.method static arm(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 8

    const/4 v0, 0x0

    .line 208
    :try_start_0
    sput-object v0, Lcom/cloverchat/app/UpdateRow;->pending:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 211
    :try_start_1
    invoke-static {p0}, Lcom/cloverchat/app/DeviceAccount;->ensure(Landroid/content/Context;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 215
    :catchall_0
    :try_start_2
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->dropIfAlreadyInstalled(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 216
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0623\u0646\u062a \u0639\u0644\u0649 \u0623\u062d\u062f\u062b \u0625\u0635\u062f\u0627\u0631 ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->versionName(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    const-string v0, "\u0644\u0633\u0647 \u0645\u0627 \u0627\u062a\u062d\u0642\u0642\u0646\u0627\u0634 \u0645\u0646 \u0627\u0644\u062a\u062d\u062f\u064a\u062b"

    .line 218
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    const-string v0, "\u062a\u062d\u0642\u0642"

    .line 220
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    .line 221
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 222
    new-instance v0, Lcom/cloverchat/app/UpdateRow$3;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p2

    invoke-direct/range {v1 .. v7}, Lcom/cloverchat/app/UpdateRow$3;-><init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return-void
.end method

.method static auto(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 378
    invoke-static/range {v0 .. v5}, Lcom/cloverchat/app/UpdateRow;->auto(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    return-void
.end method

.method static auto(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 3

    .line 383
    invoke-static/range {p0 .. p5}, Lcom/cloverchat/app/UpdateRow;->arm(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    .line 384
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p4

    sget-wide v0, Lcom/cloverchat/app/UpdateRow;->autoAt:J

    sub-long/2addr p4, v0

    .line 385
    sget-boolean v0, Lcom/cloverchat/app/UpdateRow;->autoChecked:Z

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x4e20

    cmp-long v2, p4, v0

    if-gez v2, :cond_0

    return-void

    :cond_0
    const/4 p4, 0x1

    .line 388
    sput-boolean p4, Lcom/cloverchat/app/UpdateRow;->autoChecked:Z

    .line 389
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p4

    sput-wide p4, Lcom/cloverchat/app/UpdateRow;->autoAt:J

    .line 391
    :try_start_0
    new-instance p4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p5

    invoke-direct {p4, p5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p5, Lcom/cloverchat/app/UpdateRow$5;

    invoke-direct {p5, p0, p1, p2, p3}, Lcom/cloverchat/app/UpdateRow$5;-><init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    const-wide/16 p0, 0x258

    invoke-virtual {p4, p5, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static autoCheck(Landroid/app/Activity;)V
    .locals 8

    const-string v0, "upd_auto_at"

    if-nez p0, :cond_0

    return-void

    .line 296
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-interface {v1, v0, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 297
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long v1, v3, v1

    const-wide/32 v5, 0xa4cb80

    cmp-long v7, v1, v5

    if-gez v7, :cond_1

    return-void

    .line 301
    :cond_1
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 302
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->versionCode(Landroid/app/Activity;)I

    move-result v0

    .line 303
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/cloverchat/app/UpdateRow$4;

    invoke-direct {v2, v0, p0}, Lcom/cloverchat/app/UpdateRow$4;-><init>(ILandroid/app/Activity;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 313
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static bind(Landroid/app/Activity;)V
    .locals 12

    const-string v0, "id"

    const v1, 0x7f05008d

    .line 35
    :try_start_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f05008e

    .line 36
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f050090

    .line 37
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Landroid/widget/TextView;

    const v3, 0x7f05008f

    .line 38
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Landroid/widget/TextView;

    .line 40
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "updBar"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v0, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 39
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Landroid/widget/ProgressBar;

    .line 42
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "updPct"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v0, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 41
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v1, :cond_3

    if-eqz v2, :cond_3

    if-nez v10, :cond_0

    goto/16 :goto_1

    .line 46
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0627\u0644\u0625\u0635\u062f\u0627\u0631 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->versionName(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->versionCode(Landroid/app/Activity;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v9, :cond_2

    .line 48
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "upd_ok_at"

    const-wide/16 v4, 0x0

    invoke-interface {v1, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    cmp-long v1, v6, v4

    if-nez v1, :cond_1

    const-string v1, ""

    goto :goto_0

    .line 49
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u0622\u062e\u0631 \u062a\u062d\u0642\u0642 \u0646\u0627\u062c\u062d: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v6, v7}, Lcom/cloverchat/app/UpdateRow;->stamp(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    :cond_2
    new-instance v1, Lcom/cloverchat/app/UpdateRow$1;

    move-object v3, v1

    move-object v4, p0

    move-object v5, v2

    move-object v6, v10

    move-object v7, v11

    move-object v8, v0

    invoke-direct/range {v3 .. v9}, Lcom/cloverchat/app/UpdateRow$1;-><init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 85
    new-instance v1, Lcom/cloverchat/app/UpdateRow$2;

    move-object v3, v1

    move-object v4, p0

    move-object v5, v2

    move-object v6, v11

    move-object v7, v0

    move-object v8, v10

    invoke-direct/range {v3 .. v8}, Lcom/cloverchat/app/UpdateRow$2;-><init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;)V

    const-wide/16 v2, 0x320

    .line 122
    invoke-virtual {v10, v1, v2, v3}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_3
    :goto_1
    return-void
.end method

.method static dropIfAlreadyInstalled(Landroid/app/Activity;)Z
    .locals 7

    const/4 v0, 0x0

    .line 260
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/Prefetch;->ready(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 261
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_0

    goto :goto_0

    .line 264
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 265
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    if-nez v2, :cond_1

    return v0

    .line 269
    :cond_1
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->versionCode(Landroid/app/Activity;)I

    move-result p0

    .line 270
    iget v2, v2, Landroid/content/pm/PackageInfo;->versionCode:I

    if-lt p0, v2, :cond_2

    .line 271
    invoke-static {v1}, Lcom/cloverchat/app/Install;->wipe(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_2
    :goto_0
    return v0
.end method

.method static fetch(I)Lcom/cloverchat/app/UpdateRow$Result;
    .locals 8

    const-string v0, ""

    const/4 v1, 0x0

    .line 741
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->fromSite(I)Lcom/cloverchat/app/UpdateRow$Result;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 743
    invoke-static {v2}, Lcom/cloverchat/app/UpdateRow;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    move-object v2, v1

    :goto_0
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_0

    .line 745
    iget v6, v2, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    if-gt v6, v5, :cond_0

    iget v6, v2, Lcom/cloverchat/app/UpdateRow$Result;->version:I

    if-lez v6, :cond_0

    const/4 v6, 0x1

    goto :goto_1

    :cond_0
    const/4 v6, 0x0

    .line 749
    :goto_1
    :try_start_1
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->fromGithub(I)Lcom/cloverchat/app/UpdateRow$Result;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    .line 751
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->shortErr(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    .line 753
    :goto_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    const-string v7, "\u0631\u062f "

    if-nez p0, :cond_1

    if-nez v1, :cond_1

    .line 754
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Lcom/cloverchat/app/UpdateRow;->ghCode:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    if-eqz v1, :cond_2

    .line 756
    iget p0, v1, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    if-gt p0, v5, :cond_2

    iget p0, v1, Lcom/cloverchat/app/UpdateRow$Result;->version:I

    if-lez p0, :cond_2

    const/4 v4, 0x1

    :cond_2
    if-eqz v6, :cond_4

    if-eqz v4, :cond_3

    .line 758
    iget p0, v2, Lcom/cloverchat/app/UpdateRow$Result;->version:I

    iget v5, v1, Lcom/cloverchat/app/UpdateRow$Result;->version:I

    if-lt p0, v5, :cond_4

    :cond_3
    return-object v2

    :cond_4
    const-string p0, "\u0627\u0644\u0645\u0648\u0642\u0639: "

    if-eqz v4, :cond_6

    .line 762
    iget-object v0, v1, Lcom/cloverchat/app/UpdateRow$Result;->detail:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_5

    .line 763
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/cloverchat/app/UpdateRow$Result;->detail:Ljava/lang/String;

    :cond_5
    return-object v1

    :cond_6
    if-eqz v6, :cond_7

    return-object v2

    .line 770
    :cond_7
    new-instance v1, Lcom/cloverchat/app/UpdateRow$Result;

    invoke-direct {v1}, Lcom/cloverchat/app/UpdateRow$Result;-><init>()V

    const/4 v4, 0x2

    .line 771
    iput v4, v1, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    .line 772
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_8

    goto :goto_3

    :cond_8
    if-nez v2, :cond_9

    const-string v3, "\u0645\u0641\u064a\u0634 \u0631\u062f"

    goto :goto_3

    :cond_9
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v2, Lcom/cloverchat/app/UpdateRow$Result;->code:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 773
    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " / GitHub: "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/cloverchat/app/UpdateRow$Result;->detail:Ljava/lang/String;

    return-object v1
.end method

.method static fromGithub(I)Lcom/cloverchat/app/UpdateRow$Result;
    .locals 10

    const/4 v0, 0x0

    .line 612
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/UpdateRow;->apiUrl:Ljava/lang/String;

    invoke-static {v1}, Lcom/cloverchat/app/UpdateRow;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 616
    sget v2, Lcom/cloverchat/app/UpdateRow;->lastCode:I

    sput v2, Lcom/cloverchat/app/UpdateRow;->ghCode:I

    if-nez v1, :cond_0

    return-object v0

    .line 622
    :cond_0
    :try_start_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v1, "tag_name"

    const-string v3, ""

    .line 626
    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 627
    invoke-static {v1}, Lcom/cloverchat/app/UpdateRow;->tagVersion(Ljava/lang/String;)I

    move-result v1

    if-gtz v1, :cond_1

    return-object v0

    .line 631
    :cond_1
    new-instance v0, Lcom/cloverchat/app/UpdateRow$Result;

    invoke-direct {v0}, Lcom/cloverchat/app/UpdateRow$Result;-><init>()V

    .line 632
    iput v1, v0, Lcom/cloverchat/app/UpdateRow$Result;->version:I

    .line 633
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "v"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/cloverchat/app/UpdateRow$Result;->tag:Ljava/lang/String;

    const-string v4, "name"

    .line 634
    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/cloverchat/app/UpdateRow$Result;->versionName:Ljava/lang/String;

    const-string v5, "body"

    .line 635
    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/cloverchat/app/UpdateRow$Result;->note:Ljava/lang/String;

    const-string v5, "assets"

    .line 637
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v5, 0x0

    if-eqz v2, :cond_5

    const/4 v6, 0x0

    .line 639
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-lt v6, v7, :cond_2

    goto :goto_2

    .line 640
    :cond_2
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_3

    goto :goto_1

    .line 644
    :cond_3
    invoke-virtual {v7, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    const-string v9, ".apk"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    const-string v2, "browser_download_url"

    .line 645
    invoke-virtual {v7, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_4
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 650
    :cond_5
    :goto_2
    iput-object v3, v0, Lcom/cloverchat/app/UpdateRow$Result;->apk:Ljava/lang/String;

    if-gt v1, p0, :cond_6

    .line 652
    iput v5, v0, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    return-object v0

    .line 655
    :cond_6
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_7

    const/4 p0, 0x5

    .line 656
    iput p0, v0, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    return-object v0

    .line 660
    :cond_7
    :try_start_2
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->fromSite(I)Lcom/cloverchat/app/UpdateRow$Result;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 661
    iget v2, p0, Lcom/cloverchat/app/UpdateRow$Result;->version:I

    if-ne v2, v1, :cond_9

    .line 662
    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$Result;->md5:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_8

    .line 663
    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$Result;->md5:Ljava/lang/String;

    iput-object v1, v0, Lcom/cloverchat/app/UpdateRow$Result;->md5:Ljava/lang/String;

    .line 665
    :cond_8
    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$Result;->versionName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_9

    .line 666
    iget-object p0, p0, Lcom/cloverchat/app/UpdateRow$Result;->versionName:Ljava/lang/String;

    iput-object p0, v0, Lcom/cloverchat/app/UpdateRow$Result;->versionName:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_9
    iget-object v9, v0, Lcom/cloverchat/app/UpdateRow$Result;->apk:Ljava/lang/String;

    invoke-static {v9}, Lcom/cloverchat/app/UpdateRow;->ok(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_a

    const/4 p0, 0x0

    iput p0, v0, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    return-object v0

    :cond_a
    const/4 p0, 0x1

    .line 671
    iput p0, v0, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    :catchall_1
    return-object v0
.end method

.method static fromSite(I)Lcom/cloverchat/app/UpdateRow$Result;
    .locals 9

    const-string v0, ""

    .line 677
    new-instance v1, Lcom/cloverchat/app/UpdateRow$Result;

    invoke-direct {v1}, Lcom/cloverchat/app/UpdateRow$Result;-><init>()V

    const/4 v2, 0x4

    const/4 v3, 0x2

    .line 679
    :try_start_0
    sget-object v4, Lcom/cloverchat/app/UpdateRow;->manifestUrl:Ljava/lang/String;

    invoke-static {v4}, Lcom/cloverchat/app/UpdateRow;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 680
    sget v5, Lcom/cloverchat/app/UpdateRow;->lastCode:I

    iput v5, v1, Lcom/cloverchat/app/UpdateRow$Result;->code:I

    if-nez v4, :cond_0

    const/4 p0, 0x3

    .line 682
    iput p0, v1, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    return-object v1

    .line 685
    :cond_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "version"

    const/4 v6, 0x0

    .line 686
    invoke-virtual {v5, v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, v1, Lcom/cloverchat/app/UpdateRow$Result;->version:I

    const-string v4, "versionName"

    .line 687
    invoke-virtual {v5, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/cloverchat/app/UpdateRow$Result;->versionName:Ljava/lang/String;

    const-string v4, "apk"

    .line 688
    invoke-virtual {v5, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/cloverchat/app/UpdateRow$Result;->apk:Ljava/lang/String;

    const-string v4, "apkAlt"

    .line 689
    invoke-virtual {v5, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/cloverchat/app/UpdateRow$Result;->apkAlt:Ljava/lang/String;

    const-string v4, "note"

    .line 690
    invoke-virtual {v5, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/cloverchat/app/UpdateRow$Result;->note:Ljava/lang/String;

    const-string v4, "md5"

    .line 691
    invoke-virtual {v5, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/cloverchat/app/UpdateRow$Result;->md5:Ljava/lang/String;

    const-string v0, "size"

    const-wide/16 v7, 0x0

    .line 692
    invoke-virtual {v5, v0, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, v1, Lcom/cloverchat/app/UpdateRow$Result;->size:J

    .line 693
    iget v0, v1, Lcom/cloverchat/app/UpdateRow$Result;->version:I

    if-gtz v0, :cond_1

    .line 694
    iput v2, v1, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    return-object v1

    .line 697
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "v"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v1, Lcom/cloverchat/app/UpdateRow$Result;->version:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/cloverchat/app/UpdateRow$Result;->tag:Ljava/lang/String;

    .line 698
    iget v0, v1, Lcom/cloverchat/app/UpdateRow$Result;->version:I

    if-gt v0, p0, :cond_2

    .line 699
    iput v6, v1, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    goto :goto_0

    .line 700
    :cond_2
    iget-object p0, v1, Lcom/cloverchat/app/UpdateRow$Result;->apk:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_3

    const/4 p0, 0x5

    .line 701
    iput p0, v1, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    goto :goto_0

    :cond_3
    iget-object v0, v1, Lcom/cloverchat/app/UpdateRow$Result;->apk:Ljava/lang/String;

    invoke-static {v0}, Lcom/cloverchat/app/UpdateRow;->ok(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const/4 p0, 0x0

    iput p0, v1, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    goto :goto_0

    :cond_4
    const/4 p0, 0x1

    .line 703
    iput p0, v1, Lcom/cloverchat/app/UpdateRow$Result;->state:I
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return-object v1

    .line 711
    :catchall_0
    iput v2, v1, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    goto :goto_1

    .line 709
    :catch_0
    iput v3, v1, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    goto :goto_1

    .line 707
    :catch_1
    iput v3, v1, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    :goto_1
    return-object v1
.end method

.method static get(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 790
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const/16 v0, 0xfa0

    .line 791
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x1388

    .line 792
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v0, 0x1

    .line 793
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v0, "Cache-Control"

    const-string v1, "no-cache"

    .line 794
    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "User-Agent"

    const-string v1, "CloverChat"

    .line 795
    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 796
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 797
    sput v0, Lcom/cloverchat/app/UpdateRow;->lastCode:I

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_0

    .line 799
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 p0, 0x0

    return-object p0

    .line 802
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 803
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 805
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    .line 809
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 810
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 811
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 806
    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    .line 807
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0
.end method

.method public static kick(Landroid/app/Activity;)V
    .locals 2

    if-eqz p0, :cond_1

    .line 443
    sget-boolean v0, Lcom/cloverchat/app/UpdateRow;->kicked:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 446
    sput-boolean v0, Lcom/cloverchat/app/UpdateRow;->kicked:Z

    .line 448
    :try_start_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cloverchat/app/UpdateRow$6;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/UpdateRow$6;-><init>(Landroid/app/Activity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 485
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method static niceVersion(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    :try_start_0
    const-string v0, "(\\d+\\.\\d+(?:\\.\\d+)?)"

    .line 132
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 133
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 134
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    nop

    :cond_0
    const-string p0, ""

    if-eqz p1, :cond_1

    const-string v0, "v"

    .line 139
    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method static notifyNew(Landroid/content/Context;Ljava/lang/String;)V
    .locals 12

    const-string v0, "upd_notified"

    if-eqz p0, :cond_8

    if-eqz p1, :cond_8

    .line 319
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 323
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, ""

    .line 324
    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    .line 327
    :cond_1
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_2

    const-string v2, "android.permission.POST_NOTIFICATIONS"

    .line 328
    invoke-virtual {p0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_2

    return-void

    :cond_2
    const-string v2, "notification"

    .line 333
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 332
    check-cast v2, Landroid/app/NotificationManager;

    if-nez v2, :cond_3

    return-void

    :cond_3
    const-string v3, "updates"

    .line 338
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v5, 0x1

    const/16 v6, 0x1a

    if-lt v4, v6, :cond_4

    .line 339
    new-instance v4, Landroid/app/NotificationChannel;

    const-string v7, "\u062a\u062d\u062f\u064a\u062b\u0627\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    const/4 v8, 0x3

    invoke-direct {v4, v3, v7, v8}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 341
    invoke-virtual {v4, v5}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 342
    invoke-virtual {v2, v4}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 344
    :cond_4
    new-instance v4, Landroid/content/Intent;

    const-class v7, Lcom/cloverchat/app/SettingsActivity;

    invoke-direct {v4, p0, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v7, 0x14000000

    .line 345
    invoke-virtual {v4, v7}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 347
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x17

    if-lt v7, v8, :cond_5

    const/high16 v7, 0xc000000

    goto :goto_0

    :cond_5
    const/high16 v7, 0x8000000

    :goto_0
    const/4 v8, 0x0

    .line 350
    invoke-static {p0, v8, v4, v7}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 353
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const-string v9, "ic_clover"

    const-string v10, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v9, v10, v11}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    const/4 v7, 0x0

    :goto_1
    if-nez v7, :cond_6

    const v7, 0x108007c

    .line 360
    :cond_6
    :try_start_2
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v9, v6, :cond_7

    .line 361
    new-instance v6, Landroid/app/Notification$Builder;

    invoke-direct {v6, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2

    .line 363
    :cond_7
    new-instance v6, Landroid/app/Notification$Builder;

    invoke-direct {v6, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 364
    invoke-virtual {v6, v8}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    .line 366
    :goto_2
    invoke-virtual {v6, v7}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    const-string v3, "\u0641\u064a\u0647 \u0646\u0633\u062e\u0629 \u062c\u062f\u064a\u062f\u0629 \u0645\u0646 CloverChat"

    .line 367
    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 368
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "\u0627\u0644\u0625\u0635\u062f\u0627\u0631 "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " \u062c\u0627\u0647\u0632 \u2014 \u062f\u0648\u0633 \u0644\u0644\u062a\u062d\u062f\u064a\u062b"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 369
    invoke-virtual {p0, v5}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 370
    invoke-virtual {p0, v4}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 371
    invoke-virtual {v6}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    const/16 v3, 0x5550

    invoke-virtual {v2, v3, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 372
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_8
    :goto_3
    return-void
.end method

.method static ok(Ljava/lang/String;)Z
    .locals 3

    if-nez p0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    const/16 v2, 0xfa0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x1388

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v2, "User-Agent"

    const-string v0, "CloverChat"

    invoke-virtual {v1, v2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Range"

    const-string v0, "bytes=0-0"

    invoke-virtual {v1, v2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Cache-Control"

    const-string v0, "no-cache"

    invoke-virtual {v1, v2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    sput v2, Lcom/cloverchat/app/UpdateRow;->lastCode:I

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v0, 0xc8

    if-eq v2, v0, :cond_1

    const/16 v0, 0xce

    if-eq v2, v0, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    const/4 v0, 0x1

    return v0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    const-string v0, "cloverchat_ui"

    const/4 v1, 0x0

    .line 173
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static resetButton(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 160
    :cond_0
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/UpdateRow;->pending:Ljava/lang/String;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/cloverchat/app/UpdateRow;->pendingMd5:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/cloverchat/app/Install;->hasVerified(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "\u062a\u062b\u0628\u064a\u062a"

    .line 161
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 162
    :cond_1
    sget-object p0, Lcom/cloverchat/app/UpdateRow;->pending:Ljava/lang/String;

    if-eqz p0, :cond_2

    const-string p0, "\u062a\u062d\u062f\u064a\u062b"

    .line 163
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_2
    const-string p0, "\u062a\u062d\u0642\u0642"

    .line 165
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    const/4 p0, 0x1

    .line 167
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setEnabled(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static setInstallReady(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string p0, "\u062a\u062b\u0628\u064a\u062a"

    .line 148
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    .line 149
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setEnabled(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static shortErr(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 1

    .line 778
    instance-of v0, p0, Ljava/net/UnknownHostException;

    if-eqz v0, :cond_0

    const-string p0, "\u0645\u0641\u064a\u0634 \u0627\u062a\u0635\u0627\u0644"

    return-object p0

    .line 781
    :cond_0
    instance-of v0, p0, Ljava/net/SocketTimeoutException;

    if-eqz v0, :cond_1

    const-string p0, "\u0627\u0646\u062a\u0647\u0649 \u0627\u0644\u0648\u0642\u062a"

    return-object p0

    .line 784
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static stamp(J)Ljava/lang/String;
    .locals 3

    .line 178
    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "dd/MM HH:mm"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const-string p0, ""

    return-object p0
.end method

.method static start(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 8

    const/4 v0, 0x0

    .line 491
    sput-object v0, Lcom/cloverchat/app/UpdateRow;->pending:Ljava/lang/String;

    const/4 v0, 0x0

    .line 493
    :try_start_0
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setEnabled(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const-string v0, "\u062c\u0627\u0631\u064d \u0627\u0644\u062a\u062d\u0642\u0642\u2026"

    .line 497
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 498
    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->versionCode(Landroid/app/Activity;)I

    move-result v2

    .line 499
    new-instance v0, Ljava/lang/Thread;

    new-instance v7, Lcom/cloverchat/app/UpdateRow$7;

    move-object v1, v7

    move-object v3, p0

    move-object v4, p3

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/cloverchat/app/UpdateRow$7;-><init>(ILandroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-direct {v0, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 584
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static tagVersion(Ljava/lang/String;)I
    .locals 5

    const/4 v0, 0x0

    .line 718
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 719
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v2, v3, :cond_0

    goto :goto_1

    .line 720
    :cond_0
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x30

    if-lt v3, v4, :cond_1

    const/16 v4, 0x39

    if-gt v3, v4, :cond_1

    .line 722
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 723
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_3

    .line 727
    :goto_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_2

    return v0

    .line 730
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :cond_3
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    return v0
.end method

.method static versionCode(Landroid/app/Activity;)I
    .locals 2

    const/4 v0, 0x0

    .line 194
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v0
.end method

.method static versionName(Landroid/app/Activity;)Ljava/lang/String;
    .locals 2

    .line 186
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const-string p0, "?"

    return-object p0
.end method
