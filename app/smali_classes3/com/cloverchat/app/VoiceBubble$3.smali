.class Lcom/cloverchat/app/VoiceBubble$3;
.super Ljava/lang/Object;
.source "VoiceBubble.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/VoiceBubble;->player(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$btn:Landroid/widget/ImageView;

.field private final synthetic val$chatId:Ljava/lang/String;

.field private final synthetic val$dur:I

.field private final synthetic val$h:Landroid/os/Handler;

.field private final synthetic val$loading:[Z

.field private final synthetic val$mp:[Landroid/media/MediaPlayer;

.field private final synthetic val$progress:Ljava/lang/Runnable;

.field private final synthetic val$time:Landroid/widget/TextView;

.field private final synthetic val$v:Lorg/json/JSONObject;

.field private final synthetic val$wave:Lcom/cloverchat/app/VoiceWave;


# direct methods
.method constructor <init>([Landroid/media/MediaPlayer;[ZLandroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Landroid/widget/ImageView;Landroid/os/Handler;Ljava/lang/Runnable;Lcom/cloverchat/app/VoiceWave;Landroid/widget/TextView;I)V
    .locals 0

    .line 198
    iput-object p1, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$mp:[Landroid/media/MediaPlayer;

    iput-object p2, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$loading:[Z

    iput-object p3, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$v:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$chatId:Ljava/lang/String;

    iput-object p6, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$btn:Landroid/widget/ImageView;

    iput-object p7, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$h:Landroid/os/Handler;

    iput-object p8, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$progress:Ljava/lang/Runnable;

    iput-object p9, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$wave:Lcom/cloverchat/app/VoiceWave;

    iput-object p10, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$time:Landroid/widget/TextView;

    iput p11, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$dur:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 14

    .line 200
    iget-object v3, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$mp:[Landroid/media/MediaPlayer;

    const/4 p1, 0x0

    aget-object v0, v3, p1

    if-nez v0, :cond_1

    .line 202
    iget-object v2, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$loading:[Z

    aget-boolean v0, v2, p1

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 203
    aput-boolean v0, v2, p1

    .line 204
    iget-object p1, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$act:Landroid/app/Activity;

    iget-object v11, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$v:Lorg/json/JSONObject;

    iget-object v12, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$chatId:Ljava/lang/String;

    new-instance v13, Lcom/cloverchat/app/VoiceBubble$3$1;

    iget-object v5, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$btn:Landroid/widget/ImageView;

    iget-object v6, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$h:Landroid/os/Handler;

    iget-object v7, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$progress:Ljava/lang/Runnable;

    iget-object v8, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$wave:Lcom/cloverchat/app/VoiceWave;

    iget-object v9, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$time:Landroid/widget/TextView;

    iget v10, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$dur:I

    move-object v0, v13

    move-object v1, p0

    move-object v4, p1

    invoke-direct/range {v0 .. v10}, Lcom/cloverchat/app/VoiceBubble$3$1;-><init>(Lcom/cloverchat/app/VoiceBubble$3;[Z[Landroid/media/MediaPlayer;Landroid/app/Activity;Landroid/widget/ImageView;Landroid/os/Handler;Ljava/lang/Runnable;Lcom/cloverchat/app/VoiceWave;Landroid/widget/TextView;I)V

    invoke-static {p1, v11, v12, v13}, Lcom/cloverchat/app/VoiceBubble;->access$3(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Lcom/cloverchat/app/VoiceBubble$Ready;)V

    return-void

    .line 234
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 235
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 236
    iget-object p1, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$btn:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$act:Landroid/app/Activity;

    const-string v1, "ic_play"

    invoke-static {v0, v1}, Lcom/cloverchat/app/VoiceBubble;->access$1(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 237
    iget-object p1, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$h:Landroid/os/Handler;

    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$progress:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 239
    :cond_2
    iget-object p1, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$btn:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$h:Landroid/os/Handler;

    iget-object v3, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$progress:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1, v2, v3}, Lcom/cloverchat/app/VoiceBubble;->access$2(Landroid/app/Activity;Landroid/media/MediaPlayer;Landroid/widget/ImageView;Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 242
    :catchall_0
    iget-object p1, p0, Lcom/cloverchat/app/VoiceBubble$3;->val$act:Landroid/app/Activity;

    const-string v0, "\u062a\u0639\u0630\u0631 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u062a\u0633\u062c\u064a\u0644"

    invoke-static {p1, v0}, Lcom/cloverchat/app/Voice;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
