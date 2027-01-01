.class Lcom/cloverchat/app/VoiceBubble$2;
.super Ljava/lang/Object;
.source "VoiceBubble.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/VoiceBubble;->player(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$h:Landroid/os/Handler;

.field private final synthetic val$mp:[Landroid/media/MediaPlayer;

.field private final synthetic val$time:Landroid/widget/TextView;

.field private final synthetic val$wave:Lcom/cloverchat/app/VoiceWave;


# direct methods
.method constructor <init>([Landroid/media/MediaPlayer;Lcom/cloverchat/app/VoiceWave;Landroid/widget/TextView;Landroid/os/Handler;)V
    .locals 0

    .line 184
    iput-object p1, p0, Lcom/cloverchat/app/VoiceBubble$2;->val$mp:[Landroid/media/MediaPlayer;

    iput-object p2, p0, Lcom/cloverchat/app/VoiceBubble$2;->val$wave:Lcom/cloverchat/app/VoiceWave;

    iput-object p3, p0, Lcom/cloverchat/app/VoiceBubble$2;->val$time:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/cloverchat/app/VoiceBubble$2;->val$h:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 186
    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$2;->val$mp:[Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-nez v0, :cond_0

    return-void

    .line 189
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    .line 190
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v2

    if-lez v2, :cond_1

    .line 191
    iget-object v3, p0, Lcom/cloverchat/app/VoiceBubble$2;->val$wave:Lcom/cloverchat/app/VoiceWave;

    int-to-float v4, v1

    int-to-float v5, v2

    div-float/2addr v4, v5

    invoke-virtual {v3, v4}, Lcom/cloverchat/app/VoiceWave;->setProgress(F)V

    .line 192
    :cond_1
    iget-object v3, p0, Lcom/cloverchat/app/VoiceBubble$2;->val$time:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_0
    invoke-static {v1}, Lcom/cloverchat/app/Voice;->mmss(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 193
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$2;->val$h:Landroid/os/Handler;

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-void
.end method
