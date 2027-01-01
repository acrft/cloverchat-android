.class Lcom/cloverchat/app/VoiceBubble$3$1;
.super Ljava/lang/Object;
.source "VoiceBubble.java"

# interfaces
.implements Lcom/cloverchat/app/VoiceBubble$Ready;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/VoiceBubble$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/VoiceBubble$3;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$btn:Landroid/widget/ImageView;

.field private final synthetic val$dur:I

.field private final synthetic val$h:Landroid/os/Handler;

.field private final synthetic val$loading:[Z

.field private final synthetic val$mp:[Landroid/media/MediaPlayer;

.field private final synthetic val$progress:Ljava/lang/Runnable;

.field private final synthetic val$time:Landroid/widget/TextView;

.field private final synthetic val$wave:Lcom/cloverchat/app/VoiceWave;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/VoiceBubble$3;[Z[Landroid/media/MediaPlayer;Landroid/app/Activity;Landroid/widget/ImageView;Landroid/os/Handler;Ljava/lang/Runnable;Lcom/cloverchat/app/VoiceWave;Landroid/widget/TextView;I)V
    .locals 0

    .line 204
    iput-object p1, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->this$1:Lcom/cloverchat/app/VoiceBubble$3;

    iput-object p2, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$loading:[Z

    iput-object p3, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$mp:[Landroid/media/MediaPlayer;

    iput-object p4, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$act:Landroid/app/Activity;

    iput-object p5, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$btn:Landroid/widget/ImageView;

    iput-object p6, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$h:Landroid/os/Handler;

    iput-object p7, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$progress:Ljava/lang/Runnable;

    iput-object p8, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$wave:Lcom/cloverchat/app/VoiceWave;

    iput-object p9, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$time:Landroid/widget/TextView;

    iput p10, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$dur:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public failed()V
    .locals 2

    .line 227
    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$loading:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    .line 228
    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$act:Landroid/app/Activity;

    const-string v1, "\u062a\u0639\u0630\u0631 \u062a\u062d\u0645\u064a\u0644 \u0627\u0644\u062a\u0633\u062c\u064a\u0644"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public ready(Ljava/io/File;)V
    .locals 9

    .line 206
    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$loading:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    .line 208
    :try_start_0
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 209
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 210
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 211
    iget-object p1, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$mp:[Landroid/media/MediaPlayer;

    aput-object v0, p1, v1

    .line 212
    new-instance p1, Lcom/cloverchat/app/VoiceBubble$3$1$1;

    iget-object v4, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$btn:Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$act:Landroid/app/Activity;

    iget-object v6, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$wave:Lcom/cloverchat/app/VoiceWave;

    iget-object v7, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$time:Landroid/widget/TextView;

    iget v8, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$dur:I

    move-object v2, p1

    move-object v3, p0

    invoke-direct/range {v2 .. v8}, Lcom/cloverchat/app/VoiceBubble$3$1$1;-><init>(Lcom/cloverchat/app/VoiceBubble$3$1;Landroid/widget/ImageView;Landroid/app/Activity;Lcom/cloverchat/app/VoiceWave;Landroid/widget/TextView;I)V

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 219
    iget-object p1, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$btn:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$h:Landroid/os/Handler;

    iget-object v3, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$progress:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1, v2, v3}, Lcom/cloverchat/app/VoiceBubble;->access$2(Landroid/app/Activity;Landroid/media/MediaPlayer;Landroid/widget/ImageView;Landroid/os/Handler;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "voice playback failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CloverChat"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    iget-object p1, p0, Lcom/cloverchat/app/VoiceBubble$3$1;->val$act:Landroid/app/Activity;

    const-string v0, "\u062a\u0639\u0630\u0631 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u062a\u0633\u062c\u064a\u0644"

    invoke-static {p1, v0}, Lcom/cloverchat/app/Voice;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
