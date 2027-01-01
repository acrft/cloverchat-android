.class public final Lcom/cloverchat/app/VoiceUi;
.super Ljava/lang/Object;
.source "VoiceUi.java"


# static fields
.field private static final CANCEL_LEFT:I = 0x46

.field private static final HINT_CANCEL:Ljava/lang/String; = "\u0633\u064a\u0628 \u0635\u0628\u0627\u0639\u0643 \u0639\u0634\u0627\u0646 \u062a\u0644\u063a\u064a"

.field private static final HINT_GESTURES:Ljava/lang/String; = "\u0627\u0633\u062d\u0628 \u0644\u0623\u0639\u0644\u0649 \u0644\u0644\u0642\u0641\u0644 \u2022 \u0627\u0633\u062d\u0628 \u0644\u0644\u064a\u0633\u0627\u0631 \u0644\u0644\u0625\u0644\u063a\u0627\u0621"

.field private static final LOCK_UP:I = 0x46

.field private static final MAX_SAMPLES:I = 0x30

.field private static final REQ_MIC:I = 0xc01

.field private static final TAG:Ljava/lang/String; = "CloverChat"


# instance fields
.field private final act:Landroid/app/Activity;

.field private bar:Landroid/view/View;

.field private baseMs:I

.field private cancelling:Z

.field private composer:Landroid/view/View;

.field private downX:F

.field private downY:F

.field private field:Landroid/view/View;

.field private file:Ljava/io/File;

.field private final h:Landroid/os/Handler;

.field private hint:Landroid/widget/TextView;

.field private holding:Z

.field private locked:Z

.field private mic:Landroid/view/View;

.field private micIcon:Landroid/view/View;

.field private pauseBtn:Landroid/view/View;

.field private pauseIcon:Landroid/view/View;

.field private paused:Z

.field private rec:Landroid/media/MediaRecorder;

.field private resumedAt:J

.field private final samples:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private sending:Z

.field private ticker:Ljava/lang/Runnable;

.field private timer:Landroid/widget/TextView;

.field private wave:Lcom/cloverchat/app/VoiceWave;


# direct methods
.method private constructor <init>(Landroid/app/Activity;)V
    .locals 2

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->h:Landroid/os/Handler;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->samples:Ljava/util/ArrayList;

    .line 67
    iput-object p1, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    return-void
.end method

.method static synthetic access$0(Lcom/cloverchat/app/VoiceUi;Z)V
    .locals 0

    .line 196
    invoke-direct {p0, p1}, Lcom/cloverchat/app/VoiceUi;->paintMic(Z)V

    return-void
.end method

.method static synthetic access$1(Lcom/cloverchat/app/VoiceUi;)Z
    .locals 0

    .line 191
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->hasText()Z

    move-result p0

    return p0
.end method

.method static synthetic access$10(Lcom/cloverchat/app/VoiceUi;)Landroid/media/MediaRecorder;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/cloverchat/app/VoiceUi;->rec:Landroid/media/MediaRecorder;

    return-object p0
.end method

.method static synthetic access$11(Lcom/cloverchat/app/VoiceUi;)Z
    .locals 0

    .line 61
    iget-boolean p0, p0, Lcom/cloverchat/app/VoiceUi;->locked:Z

    return p0
.end method

.method static synthetic access$12(Lcom/cloverchat/app/VoiceUi;)F
    .locals 0

    .line 63
    iget p0, p0, Lcom/cloverchat/app/VoiceUi;->downX:F

    return p0
.end method

.method static synthetic access$13(Lcom/cloverchat/app/VoiceUi;)F
    .locals 0

    .line 62
    iget p0, p0, Lcom/cloverchat/app/VoiceUi;->downY:F

    return p0
.end method

.method static synthetic access$14(Lcom/cloverchat/app/VoiceUi;I)I
    .locals 0

    .line 543
    invoke-direct {p0, p1}, Lcom/cloverchat/app/VoiceUi;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$15(Lcom/cloverchat/app/VoiceUi;Z)V
    .locals 0

    .line 325
    invoke-direct {p0, p1}, Lcom/cloverchat/app/VoiceUi;->setLocked(Z)V

    return-void
.end method

.method static synthetic access$16(Lcom/cloverchat/app/VoiceUi;Z)V
    .locals 0

    .line 336
    invoke-direct {p0, p1}, Lcom/cloverchat/app/VoiceUi;->setCancelling(Z)V

    return-void
.end method

.method static synthetic access$17(Lcom/cloverchat/app/VoiceUi;)Z
    .locals 0

    .line 59
    iget-boolean p0, p0, Lcom/cloverchat/app/VoiceUi;->cancelling:Z

    return p0
.end method

.method static synthetic access$18(Lcom/cloverchat/app/VoiceUi;Ljava/lang/String;)V
    .locals 0

    .line 413
    invoke-direct {p0, p1}, Lcom/cloverchat/app/VoiceUi;->cancel(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$19(Lcom/cloverchat/app/VoiceUi;Z)V
    .locals 0

    .line 379
    invoke-direct {p0, p1}, Lcom/cloverchat/app/VoiceUi;->finish(Z)V

    return-void
.end method

.method static synthetic access$2(Lcom/cloverchat/app/VoiceUi;)Landroid/app/Activity;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$20(Lcom/cloverchat/app/VoiceUi;)V
    .locals 0

    .line 346
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->togglePause()V

    return-void
.end method

.method static synthetic access$21(Lcom/cloverchat/app/VoiceUi;)I
    .locals 0

    .line 282
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->elapsed()I

    move-result p0

    return p0
.end method

.method static synthetic access$22(Lcom/cloverchat/app/VoiceUi;)Landroid/widget/TextView;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/cloverchat/app/VoiceUi;->timer:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$23(Lcom/cloverchat/app/VoiceUi;)Z
    .locals 0

    .line 57
    iget-boolean p0, p0, Lcom/cloverchat/app/VoiceUi;->paused:Z

    return p0
.end method

.method static synthetic access$24(Lcom/cloverchat/app/VoiceUi;)Ljava/util/ArrayList;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/cloverchat/app/VoiceUi;->samples:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$25(Lcom/cloverchat/app/VoiceUi;)Lcom/cloverchat/app/VoiceWave;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/cloverchat/app/VoiceUi;->wave:Lcom/cloverchat/app/VoiceWave;

    return-object p0
.end method

.method static synthetic access$26(Lcom/cloverchat/app/VoiceUi;)[I
    .locals 0

    .line 319
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->toArray()[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$27(Lcom/cloverchat/app/VoiceUi;)Landroid/os/Handler;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/cloverchat/app/VoiceUi;->h:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$28(Lcom/cloverchat/app/VoiceUi;Ljava/io/File;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 466
    invoke-direct {p0, p1, p2}, Lcom/cloverchat/app/VoiceUi;->deliver(Ljava/io/File;I)V

    return-void
.end method

.method static synthetic access$29(Lcom/cloverchat/app/VoiceUi;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/cloverchat/app/VoiceUi;->bar:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$3(Lcom/cloverchat/app/VoiceUi;)V
    .locals 0

    .line 202
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->insertEmoji()V

    return-void
.end method

.method static synthetic access$30(Lcom/cloverchat/app/VoiceUi;)V
    .locals 0

    .line 425
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->cleanup()V

    return-void
.end method

.method static synthetic access$31(Lcom/cloverchat/app/VoiceUi;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/cloverchat/app/VoiceUi;->composer:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$4(Lcom/cloverchat/app/VoiceUi;F)V
    .locals 0

    .line 62
    iput p1, p0, Lcom/cloverchat/app/VoiceUi;->downY:F

    return-void
.end method

.method static synthetic access$5(Lcom/cloverchat/app/VoiceUi;F)V
    .locals 0

    .line 63
    iput p1, p0, Lcom/cloverchat/app/VoiceUi;->downX:F

    return-void
.end method

.method static synthetic access$6(Lcom/cloverchat/app/VoiceUi;Z)V
    .locals 0

    .line 61
    iput-boolean p1, p0, Lcom/cloverchat/app/VoiceUi;->locked:Z

    return-void
.end method

.method static synthetic access$7(Lcom/cloverchat/app/VoiceUi;Z)V
    .locals 0

    .line 60
    iput-boolean p1, p0, Lcom/cloverchat/app/VoiceUi;->holding:Z

    return-void
.end method

.method static synthetic access$8(Lcom/cloverchat/app/VoiceUi;)Z
    .locals 0

    .line 225
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->begin()Z

    move-result p0

    return p0
.end method

.method static synthetic access$9(Lcom/cloverchat/app/VoiceUi;)Z
    .locals 0

    .line 60
    iget-boolean p0, p0, Lcom/cloverchat/app/VoiceUi;->holding:Z

    return p0
.end method

.method public static attach(Landroid/app/Activity;)V
    .locals 6

    const-string v0, "CloverChat"

    if-nez p0, :cond_0

    return-void

    .line 72
    :cond_0
    :try_start_0
    new-instance v1, Lcom/cloverchat/app/VoiceUi;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/VoiceUi;-><init>(Landroid/app/Activity;)V

    .line 73
    invoke-direct {v1}, Lcom/cloverchat/app/VoiceUi;->bind()Z

    move-result v2

    .line 74
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "voice attach: btnMic id="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "btnMic"

    invoke-static {p0, v4}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " micFound="

    .line 75
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, v1, Lcom/cloverchat/app/VoiceUi;->mic:Landroid/view/View;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " fieldFound="

    .line 76
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, v1, Lcom/cloverchat/app/VoiceUi;->field:Landroid/view/View;

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " rowFound="

    .line 77
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, v1, Lcom/cloverchat/app/VoiceUi;->composer:Landroid/view/View;

    if-eqz p0, :cond_3

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    :goto_2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " bound="

    .line 78
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 74
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v2, :cond_4

    return-void

    .line 80
    :cond_4
    invoke-direct {v1}, Lcom/cloverchat/app/VoiceUi;->wire()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p0

    .line 82
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "voice composer not attached: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    return-void
.end method

.method private begin()Z
    .locals 8

    .line 226
    iget-boolean v0, p0, Lcom/cloverchat/app/VoiceUi;->sending:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 227
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->rec:Landroid/media/MediaRecorder;

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    .line 228
    :cond_1
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->mayRecord()Z

    move-result v0

    const-string v3, "CloverChat"

    if-nez v0, :cond_2

    .line 230
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    new-array v2, v2, [Ljava/lang/String;

    const-string v4, "android.permission.RECORD_AUDIO"

    aput-object v4, v2, v1

    const/16 v4, 0xc01

    invoke-virtual {v0, v2, v4}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 232
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "permission request failed: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    :goto_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v2, "\u0644\u0627\u0632\u0645 \u062a\u0633\u0645\u062d \u0644\u0644\u0645\u064a\u0643\u0631\u0648\u0641\u0648\u0646 \u0639\u0634\u0627\u0646 \u062a\u0628\u0639\u062a \u0631\u0633\u0627\u0644\u0629 \u0635\u0648\u062a\u064a\u0629 \u2014 \u062f\u0648\u0633 \u0645\u0637\u0648\u0651\u0644 \u0639\u0644\u0649 \u0627\u0644\u0645\u064a\u0643\u0631\u0648\u0641\u0648\u0646 \u062a\u0627\u0646\u064a \u0628\u0639\u062f \u0627\u0644\u0645\u0648\u0627\u0641\u0642\u0629"

    invoke-static {v0, v2}, Lcom/cloverchat/app/Voice;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return v1

    .line 237
    :cond_2
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    .line 238
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "voice-"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ".m4a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v4, p0, Lcom/cloverchat/app/VoiceUi;->file:Ljava/io/File;

    .line 239
    new-instance v0, Landroid/media/MediaRecorder;

    invoke-direct {v0}, Landroid/media/MediaRecorder;-><init>()V

    .line 241
    :try_start_1
    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    const/4 v4, 0x2

    .line 242
    invoke-virtual {v0, v4}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    const/4 v4, 0x3

    .line 243
    invoke-virtual {v0, v4}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    const/16 v4, 0x3e80

    .line 244
    invoke-virtual {v0, v4}, Landroid/media/MediaRecorder;->setAudioSamplingRate(I)V

    .line 245
    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setAudioChannels(I)V

    const/16 v4, 0x5dc0

    .line 246
    invoke-virtual {v0, v4}, Landroid/media/MediaRecorder;->setAudioEncodingBitRate(I)V

    .line 247
    iget-object v4, p0, Lcom/cloverchat/app/VoiceUi;->file:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V

    .line 248
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->prepare()V

    .line 249
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 257
    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->rec:Landroid/media/MediaRecorder;

    .line 258
    iput-boolean v1, p0, Lcom/cloverchat/app/VoiceUi;->paused:Z

    .line 259
    iput-boolean v1, p0, Lcom/cloverchat/app/VoiceUi;->cancelling:Z

    .line 260
    iput-boolean v1, p0, Lcom/cloverchat/app/VoiceUi;->sending:Z

    .line 261
    iput v1, p0, Lcom/cloverchat/app/VoiceUi;->baseMs:I

    .line 262
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/cloverchat/app/VoiceUi;->resumedAt:J

    .line 263
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->samples:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 264
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->wave:Lcom/cloverchat/app/VoiceWave;

    if-eqz v0, :cond_3

    const v3, -0xe73087

    const v4, -0xc5b5b4

    .line 265
    invoke-virtual {v0, v3, v4}, Lcom/cloverchat/app/VoiceWave;->setColors(II)V

    .line 266
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->wave:Lcom/cloverchat/app/VoiceWave;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/cloverchat/app/VoiceWave;->setProgress(F)V

    .line 267
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->wave:Lcom/cloverchat/app/VoiceWave;

    new-array v3, v1, [I

    invoke-virtual {v0, v3}, Lcom/cloverchat/app/VoiceWave;->setWave([I)V

    .line 269
    :cond_3
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->timer:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    const-string v3, "0:00"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 270
    :cond_4
    iput-boolean v1, p0, Lcom/cloverchat/app/VoiceUi;->locked:Z

    .line 271
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->hint:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    const-string v3, "\u0627\u0633\u062d\u0628 \u0644\u0623\u0639\u0644\u0649 \u0644\u0644\u0642\u0641\u0644 \u2022 \u0627\u0633\u062d\u0628 \u0644\u0644\u064a\u0633\u0627\u0631 \u0644\u0644\u0625\u0644\u063a\u0627\u0621"

    .line 272
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 273
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->hint:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 275
    :cond_5
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->bar:Landroid/view/View;

    if-eqz v0, :cond_6

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 276
    :cond_6
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->composer:Landroid/view/View;

    if-eqz v0, :cond_7

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 277
    :cond_7
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->paintPause()V

    .line 278
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->startTicker()V

    return v2

    :catchall_1
    move-exception v2

    .line 251
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "recorder start failed: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    :try_start_2
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    const/4 v0, 0x0

    .line 253
    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->file:Ljava/io/File;

    .line 254
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u062a\u0639\u0630\u0631 \u0628\u062f\u0621 \u0627\u0644\u062a\u0633\u062c\u064a\u0644: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/cloverchat/app/VoiceUi;->shortReason(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/cloverchat/app/Voice;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return v1
.end method

.method private bind()Z
    .locals 3

    .line 87
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v1, "btnMic"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->mic:Landroid/view/View;

    if-nez v0, :cond_0

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "voice composer: btnMic not found (id "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    invoke-static {v2, v1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloverChat"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0

    .line 92
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v1, "voiceBar"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->bar:Landroid/view/View;

    .line 93
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v1, "composerRow"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->composer:Landroid/view/View;

    .line 94
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v1, "voiceTimer"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->timer:Landroid/widget/TextView;

    .line 95
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v1, "voiceHint"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->hint:Landroid/widget/TextView;

    .line 96
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v1, "voiceWave"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/cloverchat/app/VoiceWave;

    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->wave:Lcom/cloverchat/app/VoiceWave;

    .line 97
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v1, "voicePause"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->pauseBtn:Landroid/view/View;

    .line 98
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v1, "voicePauseIcon"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->pauseIcon:Landroid/view/View;

    .line 99
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v1, "voiceMicIcon"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->micIcon:Landroid/view/View;

    .line 100
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v1, "inputMessage"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->field:Landroid/view/View;

    const/4 v0, 0x1

    return v0
.end method

.method private cancel(Ljava/lang/String;)V
    .locals 2

    .line 414
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->rec:Landroid/media/MediaRecorder;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 416
    iput-object v1, p0, Lcom/cloverchat/app/VoiceUi;->rec:Landroid/media/MediaRecorder;

    .line 417
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->stopTicker()V

    .line 418
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 419
    :catchall_0
    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    nop

    .line 421
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->cleanup()V

    if-eqz p1, :cond_1

    .line 422
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/cloverchat/app/Voice;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private cleanup()V
    .locals 3

    const/4 v0, 0x0

    .line 426
    iput-boolean v0, p0, Lcom/cloverchat/app/VoiceUi;->holding:Z

    .line 427
    iput-boolean v0, p0, Lcom/cloverchat/app/VoiceUi;->locked:Z

    .line 428
    iput-boolean v0, p0, Lcom/cloverchat/app/VoiceUi;->paused:Z

    .line 429
    invoke-direct {p0, v0}, Lcom/cloverchat/app/VoiceUi;->setCancelling(Z)V

    .line 430
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->file:Ljava/io/File;

    if-eqz v1, :cond_0

    .line 431
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v1, 0x0

    .line 432
    iput-object v1, p0, Lcom/cloverchat/app/VoiceUi;->file:Ljava/io/File;

    .line 434
    :cond_0
    iput v0, p0, Lcom/cloverchat/app/VoiceUi;->baseMs:I

    .line 435
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->samples:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 436
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->bar:Landroid/view/View;

    if-eqz v1, :cond_1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 437
    :cond_1
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->composer:Landroid/view/View;

    if-eqz v1, :cond_2

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 438
    :cond_2
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->wave:Lcom/cloverchat/app/VoiceWave;

    if-eqz v1, :cond_3

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/cloverchat/app/VoiceWave;->setProgress(F)V

    .line 439
    :cond_3
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->timer:Landroid/widget/TextView;

    if-eqz v1, :cond_4

    const-string v2, "0:00"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 440
    :cond_4
    iput-boolean v0, p0, Lcom/cloverchat/app/VoiceUi;->sending:Z

    return-void
.end method

.method private click(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 211
    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method private deliver(Ljava/io/File;I)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v0, p2

    .line 467
    invoke-static/range {p1 .. p1}, Lcom/cloverchat/app/Voice;->read(Ljava/io/File;)[B

    move-result-object v2

    if-eqz v2, :cond_7

    .line 468
    array-length v3, v2

    if-nez v3, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v3, 0x2

    .line 473
    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v3

    .line 474
    iget-object v4, v1, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    check-cast v4, Lcom/cloverchat/app/ChatActivity;

    invoke-static {v4}, Lcom/cloverchat/app/ChatActivity;->access$getChatId$p(Lcom/cloverchat/app/ChatActivity;)Ljava/lang/String;

    move-result-object v4

    .line 475
    sget-object v5, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    iget-object v6, v1, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    invoke-virtual {v5, v6}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v5

    .line 476
    invoke-virtual {v5}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v6

    .line 477
    invoke-virtual {v5}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v5

    .line 478
    sget-object v7, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    invoke-virtual {v7}, Lcom/cloverchat/app/Fs;->newId()Ljava/lang/String;

    move-result-object v7

    .line 480
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    const-string v9, "id"

    .line 481
    invoke-virtual {v8, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v9, "mime"

    const-string v10, "audio/mp4"

    .line 482
    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "dur"

    .line 483
    invoke-virtual {v8, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 484
    array-length v12, v2

    const-string v13, "size"

    invoke-virtual {v8, v13, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 485
    invoke-static/range {p1 .. p1}, Lcom/cloverchat/app/VoicePeaks;->compute(Ljava/io/File;)[I

    move-result-object v12

    .line 486
    array-length v14, v12

    if-lez v14, :cond_1

    const-string v14, "wave"

    invoke-static {v12}, Lcom/cloverchat/app/VoicePeaks;->toWave([I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v14, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 492
    :cond_1
    array-length v12, v2

    const v14, 0x61a80

    const/16 v16, 0x0

    if-gt v12, v14, :cond_2

    const/4 v12, 0x1

    goto :goto_0

    :cond_2
    const/4 v12, 0x0

    :goto_0
    if-eqz v12, :cond_3

    .line 493
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "data:audio/mp4;base64,"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    const-string v15, "data"

    invoke-virtual {v8, v15, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    const-string v14, ""

    if-eqz v4, :cond_5

    .line 496
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v15

    if-lez v15, :cond_5

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v15

    if-lez v15, :cond_5

    .line 498
    :try_start_0
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v17, v8

    :try_start_1
    const-string v8, "b64"

    .line 499
    invoke-virtual {v15, v8, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 500
    invoke-virtual {v15, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 501
    invoke-virtual {v15, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 502
    array-length v0, v2

    invoke-virtual {v15, v13, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "uid"

    if-nez v6, :cond_4

    move-object v6, v14

    .line 503
    :cond_4
    invoke-virtual {v15, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "ts"

    .line 504
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v15, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 505
    sget-object v0, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "chats/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/voice/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v5, v15}, Lcom/cloverchat/app/Fs;->set(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v15, 0x1

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object/from16 v17, v8

    .line 508
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "voice document refused: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "CloverChat"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_5
    move-object/from16 v17, v8

    :goto_2
    const/4 v15, 0x0

    :goto_3
    if-nez v15, :cond_6

    if-nez v12, :cond_6

    .line 512
    iget-object v0, v1, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v2, "\u062a\u0639\u0630\u0631 \u0631\u0641\u0639 \u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u0648\u0627\u0644\u0645\u0644\u0641 \u0643\u0628\u064a\u0631 \u0625\u0646\u0647 \u064a\u062a\u0628\u0639\u062a \u062c\u0648\u0647 \u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u2014 \u062c\u0631\u0651\u0628 \u062a\u0633\u062c\u064a\u0644 \u0623\u0642\u0635\u0631"

    invoke-static {v0, v2}, Lcom/cloverchat/app/Voice;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 513
    iget-object v0, v1, Lcom/cloverchat/app/VoiceUi;->h:Landroid/os/Handler;

    new-instance v2, Lcom/cloverchat/app/VoiceUi$12;

    invoke-direct {v2, v1}, Lcom/cloverchat/app/VoiceUi$12;-><init>(Lcom/cloverchat/app/VoiceUi;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 517
    :cond_6
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "text"

    .line 518
    invoke-virtual {v0, v2, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "voice"

    move-object/from16 v3, v17

    .line 519
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 520
    iget-object v2, v1, Lcom/cloverchat/app/VoiceUi;->h:Landroid/os/Handler;

    new-instance v3, Lcom/cloverchat/app/VoiceUi$13;

    invoke-direct {v3, v1, v0}, Lcom/cloverchat/app/VoiceUi$13;-><init>(Lcom/cloverchat/app/VoiceUi;Lorg/json/JSONObject;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 469
    :cond_7
    :goto_4
    iget-object v0, v1, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v2, "\u062a\u0639\u0630\u0631 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u2014 \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    invoke-static {v0, v2}, Lcom/cloverchat/app/Voice;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 470
    iget-object v0, v1, Lcom/cloverchat/app/VoiceUi;->h:Landroid/os/Handler;

    new-instance v2, Lcom/cloverchat/app/VoiceUi$11;

    invoke-direct {v2, v1}, Lcom/cloverchat/app/VoiceUi$11;-><init>(Lcom/cloverchat/app/VoiceUi;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 544
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private elapsed()I
    .locals 5

    .line 283
    iget-boolean v0, p0, Lcom/cloverchat/app/VoiceUi;->paused:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/cloverchat/app/VoiceUi;->baseMs:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/cloverchat/app/VoiceUi;->baseMs:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/cloverchat/app/VoiceUi;->resumedAt:J

    sub-long/2addr v1, v3

    long-to-int v2, v1

    add-int/2addr v0, v2

    :goto_0
    return v0
.end method

.method private finish(Z)V
    .locals 8

    .line 380
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->rec:Landroid/media/MediaRecorder;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 382
    iput-object v1, p0, Lcom/cloverchat/app/VoiceUi;->rec:Landroid/media/MediaRecorder;

    .line 383
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->stopTicker()V

    .line 384
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->elapsed()I

    move-result v2

    .line 387
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception v3

    .line 390
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "recorder stop failed: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CloverChat"

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    .line 392
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    nop

    .line 394
    :goto_1
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->file:Ljava/io/File;

    const-wide/16 v4, 0x0

    if-nez v0, :cond_1

    move-wide v6, v4

    goto :goto_2

    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v6

    :goto_2
    if-eqz v3, :cond_6

    .line 395
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->file:Ljava/io/File;

    if-eqz v0, :cond_6

    cmp-long v0, v6, v4

    if-lez v0, :cond_6

    const/16 v0, 0x320

    if-ge v2, v0, :cond_2

    goto :goto_3

    :cond_2
    const-wide/32 v3, 0x975e0

    cmp-long v0, v6, v3

    if-lez v0, :cond_3

    .line 401
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->cleanup()V

    .line 402
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v0, "\u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u0637\u0648\u064a\u0644 \u0623\u0648\u064a \u2014 \u062e\u0644\u064a\u0647 \u0623\u0642\u0644 \u0645\u0646 \u0663 \u062f\u0642\u0627\u064a\u0642"

    invoke-static {p1, v0}, Lcom/cloverchat/app/Voice;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :cond_3
    if-nez p1, :cond_4

    .line 406
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->cleanup()V

    return-void

    .line 409
    :cond_4
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi;->timer:Landroid/widget/TextView;

    if-eqz p1, :cond_5

    invoke-static {v2}, Lcom/cloverchat/app/Voice;->mmss(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 410
    :cond_5
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi;->file:Ljava/io/File;

    invoke-direct {p0, p1, v2, v1}, Lcom/cloverchat/app/VoiceUi;->upload(Ljava/io/File;I[I)V

    return-void

    .line 396
    :cond_6
    :goto_3
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->cleanup()V

    .line 397
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v0, "\u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u0642\u0635\u064a\u0631 \u062c\u062f\u064b\u0627 \u2014 \u062f\u0648\u0633 \u0645\u0637\u0648\u0651\u0644 \u0639\u0644\u0649 \u0627\u0644\u0645\u064a\u0643\u0631\u0648\u0641\u0648\u0646 \u0648\u0633\u062c\u0651\u0644 \u0634\u0648\u064a\u0629 \u0623\u0637\u0648\u0644"

    invoke-static {p1, v0}, Lcom/cloverchat/app/Voice;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private fixBottomInset()V
    .locals 2

    .line 559
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->composer:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 560
    :cond_0
    new-instance v1, Lcom/cloverchat/app/VoiceUi$14;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/VoiceUi$14;-><init>(Lcom/cloverchat/app/VoiceUi;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private hasText()Z
    .locals 2

    .line 192
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->field:Landroid/view/View;

    instance-of v1, v0, Landroid/widget/EditText;

    if-eqz v1, :cond_0

    .line 193
    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private insertEmoji()V
    .locals 3

    .line 203
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->field:Landroid/view/View;

    instance-of v1, v0, Landroid/widget/EditText;

    if-nez v1, :cond_0

    return-void

    .line 204
    :cond_0
    check-cast v0, Landroid/widget/EditText;

    const/4 v1, 0x0

    .line 205
    invoke-virtual {v0}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 206
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    const-string v2, "\ud83d\ude42"

    invoke-interface {v0, v1, v2}, Landroid/text/Editable;->insert(ILjava/lang/CharSequence;)Landroid/text/Editable;

    return-void
.end method

.method private mayRecord()Z
    .locals 3

    .line 217
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    return v2

    .line 219
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    return v2

    :cond_1
    const/4 v0, 0x0

    return v0

    :catchall_0
    return v2
.end method

.method private paintMic(Z)V
    .locals 3

    .line 197
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->micIcon:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 198
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz p1, :cond_1

    const-string p1, "ic_send"

    goto :goto_0

    :cond_1
    const-string p1, "ic_mic"

    :goto_0
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 199
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->micIcon:Landroid/view/View;

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private paintPause()V
    .locals 5

    .line 371
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->pauseIcon:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 372
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ic_play"

    const-string v3, "drawable"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 373
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "ic_pause"

    invoke-virtual {v1, v4, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 374
    iget-object v2, p0, Lcom/cloverchat/app/VoiceUi;->pauseIcon:Landroid/view/View;

    check-cast v2, Landroid/widget/ImageView;

    iget-boolean v3, p0, Lcom/cloverchat/app/VoiceUi;->paused:Z

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private setCancelling(Z)V
    .locals 2

    .line 337
    iget-boolean v0, p0, Lcom/cloverchat/app/VoiceUi;->cancelling:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 338
    :cond_0
    iput-boolean p1, p0, Lcom/cloverchat/app/VoiceUi;->cancelling:Z

    .line 339
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->hint:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    if-eqz p1, :cond_1

    const-string v1, "\u0633\u064a\u0628 \u0635\u0628\u0627\u0639\u0643 \u0639\u0634\u0627\u0646 \u062a\u0644\u063a\u064a"

    goto :goto_0

    :cond_1
    const-string v1, "\u0627\u0633\u062d\u0628 \u0644\u0623\u0639\u0644\u0649 \u0644\u0644\u0642\u0641\u0644 \u2022 \u0627\u0633\u062d\u0628 \u0644\u0644\u064a\u0633\u0627\u0631 \u0644\u0644\u0625\u0644\u063a\u0627\u0621"

    .line 340
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 341
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->hint:Landroid/widget/TextView;

    if-nez p1, :cond_3

    iget-boolean v1, p0, Lcom/cloverchat/app/VoiceUi;->locked:Z

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    const/16 v1, 0x8

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 343
    :cond_4
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->wave:Lcom/cloverchat/app/VoiceWave;

    if-eqz v0, :cond_7

    if-eqz p1, :cond_5

    const v1, -0xa5a6

    goto :goto_3

    :cond_5
    const v1, -0xe73087

    :goto_3
    if-eqz p1, :cond_6

    const p1, -0xa5d5d6    # -2.8999063E38f

    goto :goto_4

    :cond_6
    const p1, -0xc5b5b4

    :goto_4
    invoke-virtual {v0, v1, p1}, Lcom/cloverchat/app/VoiceWave;->setColors(II)V

    :cond_7
    return-void
.end method

.method private setLocked(Z)V
    .locals 3

    .line 326
    iget-boolean v0, p0, Lcom/cloverchat/app/VoiceUi;->locked:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 327
    :cond_0
    iput-boolean p1, p0, Lcom/cloverchat/app/VoiceUi;->locked:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 328
    invoke-direct {p0, v0}, Lcom/cloverchat/app/VoiceUi;->setCancelling(Z)V

    .line 329
    :cond_1
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->hint:Landroid/widget/TextView;

    if-eqz v1, :cond_3

    const-string v2, "\u0627\u0633\u062d\u0628 \u0644\u0623\u0639\u0644\u0649 \u0644\u0644\u0642\u0641\u0644 \u2022 \u0627\u0633\u062d\u0628 \u0644\u0644\u064a\u0633\u0627\u0631 \u0644\u0644\u0625\u0644\u063a\u0627\u0621"

    .line 330
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 331
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->hint:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    const/16 v0, 0x8

    :cond_2
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 333
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "recorder locked="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CloverChat"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static shortReason(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    .line 548
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 549
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x50

    if-le v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private startTicker()V
    .locals 4

    .line 287
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->stopTicker()V

    .line 288
    new-instance v0, Lcom/cloverchat/app/VoiceUi$9;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/VoiceUi$9;-><init>(Lcom/cloverchat/app/VoiceUi;)V

    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->ticker:Ljava/lang/Runnable;

    .line 309
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->h:Landroid/os/Handler;

    const-wide/16 v2, 0x78

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private stopTicker()V
    .locals 2

    .line 313
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->ticker:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 314
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->h:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 315
    iput-object v0, p0, Lcom/cloverchat/app/VoiceUi;->ticker:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private toArray()[I
    .locals 4

    .line 320
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->samples:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v0, :cond_0

    return-object v1

    .line 321
    :cond_0
    iget-object v3, p0, Lcom/cloverchat/app/VoiceUi;->samples:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private togglePause()V
    .locals 3

    .line 347
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->rec:Landroid/media/MediaRecorder;

    if-nez v0, :cond_0

    return-void

    .line 348
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_1

    return-void

    .line 350
    :cond_1
    :try_start_0
    iget-boolean v0, p0, Lcom/cloverchat/app/VoiceUi;->paused:Z

    if-eqz v0, :cond_2

    .line 351
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->rec:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->resume()V

    const/4 v0, 0x0

    .line 352
    iput-boolean v0, p0, Lcom/cloverchat/app/VoiceUi;->paused:Z

    .line 353
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cloverchat/app/VoiceUi;->resumedAt:J

    .line 354
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->startTicker()V

    goto :goto_0

    .line 356
    :cond_2
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->elapsed()I

    move-result v0

    iput v0, p0, Lcom/cloverchat/app/VoiceUi;->baseMs:I

    .line 357
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->rec:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->pause()V

    const/4 v0, 0x1

    .line 358
    iput-boolean v0, p0, Lcom/cloverchat/app/VoiceUi;->paused:Z

    .line 359
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->stopTicker()V

    .line 360
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->timer:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    iget v1, p0, Lcom/cloverchat/app/VoiceUi;->baseMs:I

    invoke-static {v1}, Lcom/cloverchat/app/Voice;->mmss(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 367
    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->paintPause()V

    return-void

    :catchall_0
    move-exception v0

    .line 363
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pause toggle failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloverChat"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->act:Landroid/app/Activity;

    const-string v1, "\u062a\u0639\u0630\u0631 \u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u0645\u0624\u0642\u062a\u064b\u0627"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private upload(Ljava/io/File;I[I)V
    .locals 1

    const/4 p3, 0x1

    .line 446
    iput-boolean p3, p0, Lcom/cloverchat/app/VoiceUi;->sending:Z

    .line 447
    iget-object p3, p0, Lcom/cloverchat/app/VoiceUi;->bar:Landroid/view/View;

    if-eqz p3, :cond_0

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p3, v0}, Landroid/view/View;->setAlpha(F)V

    .line 448
    :cond_0
    new-instance p3, Ljava/lang/Thread;

    new-instance v0, Lcom/cloverchat/app/VoiceUi$10;

    invoke-direct {v0, p0, p1, p2}, Lcom/cloverchat/app/VoiceUi$10;-><init>(Lcom/cloverchat/app/VoiceUi;Ljava/io/File;I)V

    const-string p1, "voice-send"

    invoke-direct {p3, v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 463
    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static waveString([I)Ljava/lang/String;
    .locals 3

    .line 535
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 536
    :goto_0
    array-length v2, p0

    if-lt v1, v2, :cond_0

    .line 540
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    if-lez v1, :cond_1

    const/16 v2, 0x2c

    .line 537
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 538
    :cond_1
    aget v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private wire()V
    .locals 4

    .line 105
    invoke-direct {p0}, Lcom/cloverchat/app/VoiceUi;->fixBottomInset()V

    .line 106
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->pauseBtn:Landroid/view/View;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->field:Landroid/view/View;

    instance-of v1, v0, Landroid/widget/EditText;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    .line 110
    check-cast v0, Landroid/widget/EditText;

    new-instance v1, Lcom/cloverchat/app/VoiceUi$1;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/VoiceUi$1;-><init>(Lcom/cloverchat/app/VoiceUi;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 115
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->field:Landroid/view/View;

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, v0}, Lcom/cloverchat/app/VoiceUi;->paintMic(Z)V

    .line 117
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "voice ui wired: field="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->field:Landroid/view/View;

    instance-of v1, v1, Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " micIcon="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->micIcon:Landroid/view/View;

    if-eqz v1, :cond_3

    const/4 v1, 0x1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " bar="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi;->bar:Landroid/view/View;

    if-eqz v1, :cond_4

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloverChat"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->mic:Landroid/view/View;

    new-instance v1, Lcom/cloverchat/app/VoiceUi$2;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/VoiceUi$2;-><init>(Lcom/cloverchat/app/VoiceUi;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    new-instance v0, Lcom/cloverchat/app/VoiceUi$3;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/VoiceUi$3;-><init>(Lcom/cloverchat/app/VoiceUi;)V

    const-string v1, "btnEmoji"

    invoke-direct {p0, v1, v0}, Lcom/cloverchat/app/VoiceUi;->click(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 128
    new-instance v0, Lcom/cloverchat/app/VoiceUi$4;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/VoiceUi$4;-><init>(Lcom/cloverchat/app/VoiceUi;)V

    const-string v1, "btnCamera"

    invoke-direct {p0, v1, v0}, Lcom/cloverchat/app/VoiceUi;->click(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 135
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi;->mic:Landroid/view/View;

    new-instance v1, Lcom/cloverchat/app/VoiceUi$5;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/VoiceUi$5;-><init>(Lcom/cloverchat/app/VoiceUi;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 180
    new-instance v0, Lcom/cloverchat/app/VoiceUi$6;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/VoiceUi$6;-><init>(Lcom/cloverchat/app/VoiceUi;)V

    const-string v1, "voicePause"

    invoke-direct {p0, v1, v0}, Lcom/cloverchat/app/VoiceUi;->click(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 183
    new-instance v0, Lcom/cloverchat/app/VoiceUi$7;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/VoiceUi$7;-><init>(Lcom/cloverchat/app/VoiceUi;)V

    const-string v1, "voiceDelete"

    invoke-direct {p0, v1, v0}, Lcom/cloverchat/app/VoiceUi;->click(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 186
    new-instance v0, Lcom/cloverchat/app/VoiceUi$8;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/VoiceUi$8;-><init>(Lcom/cloverchat/app/VoiceUi;)V

    const-string v1, "voiceSend"

    invoke-direct {p0, v1, v0}, Lcom/cloverchat/app/VoiceUi;->click(Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    return-void
.end method
