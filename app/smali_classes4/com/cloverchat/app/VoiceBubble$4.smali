.class Lcom/cloverchat/app/VoiceBubble$4;
.super Ljava/lang/Object;
.source "VoiceBubble.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/VoiceBubble;->player(Landroid/app/Activity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$mp:[Landroid/media/MediaPlayer;

.field private final synthetic val$time:Landroid/widget/TextView;

.field private final synthetic val$wave:Lcom/cloverchat/app/VoiceWave;


# direct methods
.method constructor <init>([Landroid/media/MediaPlayer;Lcom/cloverchat/app/VoiceWave;Landroid/widget/TextView;)V
    .locals 0

    .line 247
    iput-object p1, p0, Lcom/cloverchat/app/VoiceBubble$4;->val$mp:[Landroid/media/MediaPlayer;

    iput-object p2, p0, Lcom/cloverchat/app/VoiceBubble$4;->val$wave:Lcom/cloverchat/app/VoiceWave;

    iput-object p3, p0, Lcom/cloverchat/app/VoiceBubble$4;->val$time:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    .line 249
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    if-eq v0, v1, :cond_0

    return v1

    .line 251
    :cond_0
    iget-object v2, p0, Lcom/cloverchat/app/VoiceBubble$4;->val$mp:[Landroid/media/MediaPlayer;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    if-nez v2, :cond_1

    return v1

    .line 254
    :cond_1
    :try_start_0
    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v3

    if-lez v3, :cond_2

    .line 256
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    div-float/2addr p2, p1

    .line 257
    invoke-static {v4, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 258
    iget-object p2, p0, Lcom/cloverchat/app/VoiceBubble$4;->val$wave:Lcom/cloverchat/app/VoiceWave;

    invoke-virtual {p2, p1}, Lcom/cloverchat/app/VoiceWave;->setProgress(F)V

    if-ne v0, v1, :cond_2

    int-to-float p2, v3

    mul-float p2, p2, p1

    float-to-int p1, p2

    .line 260
    invoke-virtual {v2, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 261
    iget-object p1, p0, Lcom/cloverchat/app/VoiceBubble$4;->val$time:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result p2

    invoke-static {p2}, Lcom/cloverchat/app/Voice;->mmss(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return v1
.end method
