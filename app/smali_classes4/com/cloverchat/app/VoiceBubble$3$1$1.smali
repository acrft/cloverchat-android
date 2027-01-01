.class Lcom/cloverchat/app/VoiceBubble$3$1$1;
.super Ljava/lang/Object;
.source "VoiceBubble.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/VoiceBubble$3$1;->ready(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/cloverchat/app/VoiceBubble$3$1;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$btn:Landroid/widget/ImageView;

.field private final synthetic val$dur:I

.field private final synthetic val$time:Landroid/widget/TextView;

.field private final synthetic val$wave:Lcom/cloverchat/app/VoiceWave;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/VoiceBubble$3$1;Landroid/widget/ImageView;Landroid/app/Activity;Lcom/cloverchat/app/VoiceWave;Landroid/widget/TextView;I)V
    .locals 0

    .line 212
    iput-object p1, p0, Lcom/cloverchat/app/VoiceBubble$3$1$1;->this$2:Lcom/cloverchat/app/VoiceBubble$3$1;

    iput-object p2, p0, Lcom/cloverchat/app/VoiceBubble$3$1$1;->val$btn:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/cloverchat/app/VoiceBubble$3$1$1;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lcom/cloverchat/app/VoiceBubble$3$1$1;->val$wave:Lcom/cloverchat/app/VoiceWave;

    iput-object p5, p0, Lcom/cloverchat/app/VoiceBubble$3$1$1;->val$time:Landroid/widget/TextView;

    iput p6, p0, Lcom/cloverchat/app/VoiceBubble$3$1$1;->val$dur:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 2

    .line 214
    iget-object p1, p0, Lcom/cloverchat/app/VoiceBubble$3$1$1;->val$btn:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$3$1$1;->val$act:Landroid/app/Activity;

    const-string v1, "ic_play"

    invoke-static {v0, v1}, Lcom/cloverchat/app/VoiceBubble;->access$1(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 215
    iget-object p1, p0, Lcom/cloverchat/app/VoiceBubble$3$1$1;->val$wave:Lcom/cloverchat/app/VoiceWave;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/cloverchat/app/VoiceWave;->setProgress(F)V

    .line 216
    iget-object p1, p0, Lcom/cloverchat/app/VoiceBubble$3$1$1;->val$time:Landroid/widget/TextView;

    iget v0, p0, Lcom/cloverchat/app/VoiceBubble$3$1$1;->val$dur:I

    invoke-static {v0}, Lcom/cloverchat/app/Voice;->mmss(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
