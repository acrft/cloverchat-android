.class Lcom/cloverchat/app/VoiceBubble$5;
.super Ljava/lang/Object;
.source "VoiceBubble.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/VoiceBubble;->load(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Lcom/cloverchat/app/VoiceBubble$Ready;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$cache:Ljava/io/File;

.field private final synthetic val$cb:Lcom/cloverchat/app/VoiceBubble$Ready;

.field private final synthetic val$chatId:Ljava/lang/String;

.field private final synthetic val$id:Ljava/lang/String;

.field private final synthetic val$inline:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;Lcom/cloverchat/app/VoiceBubble$Ready;Ljava/io/File;)V
    .locals 0

    .line 319
    iput-object p1, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$inline:Ljava/lang/String;

    iput-object p2, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$id:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$chatId:Ljava/lang/String;

    iput-object p5, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$cb:Lcom/cloverchat/app/VoiceBubble$Ready;

    iput-object p6, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$cache:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "CloverChat"

    const/4 v1, 0x0

    .line 323
    :try_start_0
    iget-object v2, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$inline:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 324
    iget-object v2, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$inline:Ljava/lang/String;

    invoke-static {v2}, Lcom/cloverchat/app/Voice;->b64(Ljava/lang/String;)[B

    move-result-object v1

    goto/16 :goto_2

    .line 325
    :cond_0
    iget-object v2, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$id:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_5

    .line 326
    sget-object v2, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    iget-object v3, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$act:Landroid/app/Activity;

    invoke-virtual {v2, v3}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x2

    if-ge v3, v4, :cond_5

    if-eqz v1, :cond_1

    .line 327
    array-length v4, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v4, :cond_1

    goto :goto_2

    .line 329
    :cond_1
    :try_start_1
    sget-object v4, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "chats/"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$chatId:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/voice/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/cloverchat/app/Fs;->getDoc(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_2

    const-string v5, "b64"

    const-string v6, ""

    .line 330
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/cloverchat/app/Voice;->b64(Ljava/lang/String;)[B

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v4

    .line 332
    :try_start_2
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "voice download attempt "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    if-eqz v1, :cond_3

    .line 334
    array-length v4, v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-nez v4, :cond_4

    :cond_3
    const-wide/16 v4, 0x190

    .line 335
    :try_start_3
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_2
    move-exception v2

    .line 340
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "voice download failed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_2
    if-eqz v1, :cond_7

    .line 342
    array-length v0, v1

    if-nez v0, :cond_6

    goto :goto_3

    .line 349
    :cond_6
    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$cache:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->write(Ljava/io/File;[B)V

    .line 350
    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$cb:Lcom/cloverchat/app/VoiceBubble$Ready;

    .line 351
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/cloverchat/app/VoiceBubble$5$2;

    iget-object v3, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$cache:Ljava/io/File;

    invoke-direct {v2, p0, v3, v0}, Lcom/cloverchat/app/VoiceBubble$5$2;-><init>(Lcom/cloverchat/app/VoiceBubble$5;Ljava/io/File;Lcom/cloverchat/app/VoiceBubble$Ready;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 343
    :cond_7
    :goto_3
    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$5;->val$cb:Lcom/cloverchat/app/VoiceBubble$Ready;

    .line 344
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/cloverchat/app/VoiceBubble$5$1;

    invoke-direct {v2, p0, v0}, Lcom/cloverchat/app/VoiceBubble$5$1;-><init>(Lcom/cloverchat/app/VoiceBubble$5;Lcom/cloverchat/app/VoiceBubble$Ready;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
