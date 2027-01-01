.class public final Lcom/cloverchat/app/VoiceBubble;
.super Ljava/lang/Object;
.source "VoiceBubble.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cloverchat/app/VoiceBubble$Ready;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CloverChat"

.field private static final TAG_PLAYER:Ljava/lang/String; = "ccVoicePlayer"

.field private static current:Landroid/media/MediaPlayer;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Landroid/app/Activity;Lorg/json/JSONObject;)Ljava/io/File;
    .locals 0

    .line 282
    invoke-static {p0, p1}, Lcom/cloverchat/app/VoiceBubble;->audioFile(Landroid/app/Activity;Lorg/json/JSONObject;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1(Landroid/app/Activity;Ljava/lang/String;)I
    .locals 0

    .line 361
    invoke-static {p0, p1}, Lcom/cloverchat/app/VoiceBubble;->icon(Landroid/app/Activity;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$2(Landroid/app/Activity;Landroid/media/MediaPlayer;Landroid/widget/ImageView;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0

    .line 272
    invoke-static {p0, p1, p2, p3, p4}, Lcom/cloverchat/app/VoiceBubble;->play(Landroid/app/Activity;Landroid/media/MediaPlayer;Landroid/widget/ImageView;Landroid/os/Handler;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$3(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Lcom/cloverchat/app/VoiceBubble$Ready;)V
    .locals 0

    .line 310
    invoke-static {p0, p1, p2, p3}, Lcom/cloverchat/app/VoiceBubble;->load(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Lcom/cloverchat/app/VoiceBubble$Ready;)V

    return-void
.end method

.method private static audioFile(Landroid/app/Activity;Lorg/json/JSONObject;)Ljava/io/File;
    .locals 8

    const-string v0, "data"

    const-string v1, ""

    .line 283
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "id"

    .line 284
    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 285
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    move-object v2, p1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    .line 286
    :goto_0
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "vmsg-"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".m4a"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 287
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-lez v2, :cond_1

    return-object v3

    .line 289
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x0

    if-lez v2, :cond_2

    .line 290
    invoke-static {v0}, Lcom/cloverchat/app/Voice;->b64(Ljava/lang/String;)[B

    move-result-object p0

    goto :goto_1

    .line 291
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 293
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v0

    .line 294
    sget-object v2, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "chats/"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast p0, Lcom/cloverchat/app/ChatActivity;

    invoke-static {p0}, Lcom/cloverchat/app/ChatActivity;->access$getChatId$p(Lcom/cloverchat/app/ChatActivity;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/voice/"

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p0, p1}, Lcom/cloverchat/app/Fs;->getDoc(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_3

    const-string p1, "b64"

    .line 295
    invoke-virtual {p0, p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/cloverchat/app/Voice;->b64(Ljava/lang/String;)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    return-object v4

    :cond_3
    move-object p0, v4

    :goto_1
    if-eqz p0, :cond_6

    .line 300
    array-length p1, p0

    if-nez p1, :cond_4

    goto :goto_3

    .line 301
    :cond_4
    invoke-static {v3, p0}, Lcom/cloverchat/app/Voice;->write(Ljava/io/File;[B)V

    .line 302
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_2

    :cond_5
    move-object v3, v4

    :goto_2
    return-object v3

    :cond_6
    :goto_3
    return-object v4
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 0

    int-to-float p1, p1

    .line 366
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static findBubble(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 73
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lt v1, v2, :cond_0

    return-object v0

    .line 74
    :cond_0
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 75
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-nez v3, :cond_1

    goto :goto_1

    .line 76
    :cond_1
    invoke-virtual {v2}, Landroid/view/View;->hasOnLongClickListeners()Z

    move-result v3

    if-eqz v3, :cond_2

    check-cast v2, Landroid/view/ViewGroup;

    return-object v2

    :cond_2
    if-nez v0, :cond_3

    .line 77
    check-cast v2, Landroid/view/ViewGroup;

    move-object v0, v2

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private static findTagged(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    const/4 v0, 0x0

    .line 60
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lt v0, v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 61
    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "ccVoicePlayer"

    .line 62
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    .line 63
    :cond_1
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2

    .line 64
    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1}, Lcom/cloverchat/app/VoiceBubble;->findTagged(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    return-object v1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private static icon(Landroid/app/Activity;Ljava/lang/String;)I
    .locals 2

    .line 362
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static load(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Lcom/cloverchat/app/VoiceBubble$Ready;)V
    .locals 9

    const-string v0, "id"

    const-string v1, ""

    .line 311
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "data"

    .line 312
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 313
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_0

    move-object p1, v4

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    .line 314
    :goto_0
    new-instance v8, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "vmsg-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".m4a"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v8, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 315
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v5, 0x0

    cmp-long p1, v0, v5

    if-lez p1, :cond_1

    .line 316
    invoke-interface {p3, v8}, Lcom/cloverchat/app/VoiceBubble$Ready;->ready(Ljava/io/File;)V

    return-void

    .line 319
    :cond_1
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/cloverchat/app/VoiceBubble$5;

    move-object v2, v0

    move-object v5, p0

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v2 .. v8}, Lcom/cloverchat/app/VoiceBubble$5;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;Lcom/cloverchat/app/VoiceBubble$Ready;Ljava/io/File;)V

    const-string p0, "voice-load"

    invoke-direct {p1, v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 358
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static onBubble(Landroid/app/Activity;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 4

    if-eqz p0, :cond_7

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string v0, "voice"

    .line 42
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v1, "msgs"

    .line 44
    invoke-static {p0, v1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 45
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_2

    return-void

    .line 46
    :cond_2
    check-cast v1, Landroid/view/ViewGroup;

    .line 47
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-nez v2, :cond_3

    return-void

    .line 48
    :cond_3
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 49
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_4

    return-void

    .line 50
    :cond_4
    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1}, Lcom/cloverchat/app/VoiceBubble;->findBubble(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;

    move-result-object v1

    if-nez v1, :cond_5

    return-void

    .line 52
    :cond_5
    invoke-static {v1}, Lcom/cloverchat/app/VoiceBubble;->findTagged(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_6

    return-void

    :cond_6
    const-string v2, "uid"

    const-string v3, ""

    .line 53
    invoke-virtual {p2, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, v0, p1, p2}, Lcom/cloverchat/app/VoiceBubble;->player(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 55
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "voice bubble failed: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CloverChat"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_0
    return-void
.end method

.method private static parseWave(Lorg/json/JSONObject;)[I
    .locals 4

    const-string v0, "wave"

    const-string v1, ""

    .line 83
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 84
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-array p0, v1, [I

    return-object p0

    :cond_0
    const-string v0, ","

    .line 85
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 86
    array-length v0, p0

    new-array v0, v0, [I

    .line 87
    :goto_0
    array-length v2, p0

    if-lt v1, v2, :cond_1

    return-object v0

    .line 88
    :cond_1
    :try_start_0
    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    const/16 v2, 0x1e

    aput v2, v0, v1

    .line 89
    :goto_1
    aget v2, v0, v1

    const/4 v3, 0x4

    if-ge v2, v3, :cond_2

    aput v3, v0, v1

    .line 90
    :cond_2
    aget v2, v0, v1

    const/16 v3, 0x64

    if-le v2, v3, :cond_3

    aput v3, v0, v1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private static play(Landroid/app/Activity;Landroid/media/MediaPlayer;Landroid/widget/ImageView;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 1

    .line 273
    sget-object v0, Lcom/cloverchat/app/VoiceBubble;->current:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    if-eq v0, p1, :cond_0

    .line 274
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 276
    :catchall_0
    :cond_0
    sput-object p1, Lcom/cloverchat/app/VoiceBubble;->current:Landroid/media/MediaPlayer;

    .line 277
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    const-string p1, "ic_pause"

    .line 278
    invoke-static {p0, p1}, Lcom/cloverchat/app/VoiceBubble;->icon(Landroid/app/Activity;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 279
    invoke-virtual {p3, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static player(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 17

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    const-string v0, "dur"

    const/4 v1, 0x0

    .line 96
    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    .line 98
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const-string v0, "ccVoicePlayer"

    .line 99
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 100
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x10

    .line 101
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 102
    invoke-virtual {v13, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 104
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 106
    new-instance v14, Landroid/widget/ImageView;

    invoke-direct {v14, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const-string v0, "ic_play"

    .line 107
    invoke-static {v4, v0}, Lcom/cloverchat/app/VoiceBubble;->icon(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v14, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    const-string v0, "\u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u0627\u0644\u0635\u0648\u062a\u064a\u0629"

    .line 108
    invoke-virtual {v14, v0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 109
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x22

    invoke-static {v4, v2}, Lcom/cloverchat/app/VoiceBubble;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-static {v4, v2}, Lcom/cloverchat/app/VoiceBubble;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-direct {v0, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x2

    .line 110
    invoke-static {v4, v2}, Lcom/cloverchat/app/VoiceBubble;->dp(Landroid/app/Activity;I)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 111
    invoke-virtual {v13, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance v15, Lcom/cloverchat/app/VoiceWave;

    invoke-direct {v15, v4}, Lcom/cloverchat/app/VoiceWave;-><init>(Landroid/content/Context;)V

    .line 114
    invoke-static/range {p1 .. p1}, Lcom/cloverchat/app/VoiceBubble;->parseWave(Lorg/json/JSONObject;)[I

    move-result-object v0

    invoke-virtual {v15, v0}, Lcom/cloverchat/app/VoiceWave;->setWave([I)V

    const/4 v3, 0x1

    .line 117
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    invoke-virtual {v0, v4}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 118
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_0

    move-object/from16 v6, p3

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :catchall_0
    nop

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    const/4 v0, -0x1

    const v6, 0x66ffffff

    .line 120
    invoke-virtual {v15, v0, v6}, Lcom/cloverchat/app/VoiceWave;->setColors(II)V

    goto :goto_1

    :cond_1
    const v0, -0xe73087

    const v6, -0xa08d8c

    .line 121
    invoke-virtual {v15, v0, v6}, Lcom/cloverchat/app/VoiceWave;->setColors(II)V

    .line 122
    :goto_1
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x1a

    invoke-static {v4, v6}, Lcom/cloverchat/app/VoiceBubble;->dp(Landroid/app/Activity;I)I

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v1, 0x8

    .line 123
    invoke-static {v4, v1}, Lcom/cloverchat/app/VoiceBubble;->dp(Landroid/app/Activity;I)I

    move-result v6

    iput v6, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 124
    invoke-static {v4, v1}, Lcom/cloverchat/app/VoiceBubble;->dp(Landroid/app/Activity;I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 125
    invoke-virtual {v13, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v0, "#a1b4b6"

    .line 128
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v0, 0x41300000    # 11.0f

    .line 129
    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 130
    invoke-static {v12}, Lcom/cloverchat/app/Voice;->mmss(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 132
    invoke-static {v4, v2}, Lcom/cloverchat/app/VoiceBubble;->dp(Landroid/app/Activity;I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 133
    invoke-virtual {v13, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const-string v1, "ic_mic"

    .line 137
    invoke-static {v4, v1}, Lcom/cloverchat/app/VoiceBubble;->icon(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_2

    .line 139
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const v1, 0x3f0ccccd    # 0.55f

    .line 140
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 141
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0xc

    invoke-static {v4, v2}, Lcom/cloverchat/app/VoiceBubble;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-static {v4, v2}, Lcom/cloverchat/app/VoiceBubble;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-direct {v1, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x6

    .line 142
    invoke-static {v4, v2}, Lcom/cloverchat/app/VoiceBubble;->dp(Landroid/app/Activity;I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 143
    invoke-virtual {v13, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    :cond_2
    new-instance v8, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v8, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-string v0, "wave"

    const-string v1, ""

    .line 150
    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "data"

    .line 151
    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "id"

    .line 152
    invoke-virtual {v5, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 153
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const v2, 0x61a80

    if-ge v0, v2, :cond_3

    .line 155
    :try_start_1
    invoke-static/range {p0 .. p1}, Lcom/cloverchat/app/VoiceBubble;->audioFile(Landroid/app/Activity;Lorg/json/JSONObject;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 156
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 157
    invoke-static {v0}, Lcom/cloverchat/app/VoicePeaks;->compute(Ljava/io/File;)[I

    move-result-object v0

    .line 158
    array-length v1, v0

    if-lez v1, :cond_4

    invoke-virtual {v15, v0}, Lcom/cloverchat/app/VoiceWave;->setWave([I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    .line 161
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "inline peaks failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloverChat"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 163
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    .line 164
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cloverchat/app/VoiceBubble$1;

    invoke-direct {v1, v4, v5, v8, v15}, Lcom/cloverchat/app/VoiceBubble$1;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;Landroid/os/Handler;Lcom/cloverchat/app/VoiceWave;)V

    const-string v2, "voice-peaks"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 178
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_4
    :goto_2
    new-array v0, v3, [Landroid/media/MediaPlayer;

    new-array v3, v3, [Z

    .line 184
    new-instance v9, Lcom/cloverchat/app/VoiceBubble$2;

    invoke-direct {v9, v0, v15, v11, v8}, Lcom/cloverchat/app/VoiceBubble$2;-><init>([Landroid/media/MediaPlayer;Lcom/cloverchat/app/VoiceWave;Landroid/widget/TextView;Landroid/os/Handler;)V

    .line 198
    new-instance v10, Lcom/cloverchat/app/VoiceBubble$3;

    move-object v1, v10

    move-object v2, v0

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move-object v7, v14

    move-object/from16 v16, v13

    move-object v13, v10

    move-object v10, v15

    move-object/from16 p0, v11

    invoke-direct/range {v1 .. v12}, Lcom/cloverchat/app/VoiceBubble$3;-><init>([Landroid/media/MediaPlayer;[ZLandroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Landroid/widget/ImageView;Landroid/os/Handler;Ljava/lang/Runnable;Lcom/cloverchat/app/VoiceWave;Landroid/widget/TextView;I)V

    invoke-virtual {v14, v13}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 247
    new-instance v1, Lcom/cloverchat/app/VoiceBubble$4;

    move-object/from16 v2, p0

    invoke-direct {v1, v0, v15, v2}, Lcom/cloverchat/app/VoiceBubble$4;-><init>([Landroid/media/MediaPlayer;Lcom/cloverchat/app/VoiceWave;Landroid/widget/TextView;)V

    invoke-virtual {v15, v1}, Lcom/cloverchat/app/VoiceWave;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object v16
.end method
