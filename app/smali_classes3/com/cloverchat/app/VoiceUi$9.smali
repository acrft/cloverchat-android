.class Lcom/cloverchat/app/VoiceUi$9;
.super Ljava/lang/Object;
.source "VoiceUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/VoiceUi;->startTicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/VoiceUi;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/VoiceUi;)V
    .locals 0

    .line 288
    iput-object p1, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 290
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi;->access$10(Lcom/cloverchat/app/VoiceUi;)Landroid/media/MediaRecorder;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 291
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi;->access$21(Lcom/cloverchat/app/VoiceUi;)I

    move-result v0

    .line 292
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v1}, Lcom/cloverchat/app/VoiceUi;->access$22(Lcom/cloverchat/app/VoiceUi;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v1}, Lcom/cloverchat/app/VoiceUi;->access$22(Lcom/cloverchat/app/VoiceUi;)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v0}, Lcom/cloverchat/app/Voice;->mmss(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 293
    :cond_1
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v1}, Lcom/cloverchat/app/VoiceUi;->access$23(Lcom/cloverchat/app/VoiceUi;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 295
    :try_start_0
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v1}, Lcom/cloverchat/app/VoiceUi;->access$10(Lcom/cloverchat/app/VoiceUi;)Landroid/media/MediaRecorder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaRecorder;->getMaxAmplitude()I

    move-result v1

    int-to-double v1, v1

    const-wide v3, 0x40dfffc000000000L    # 32767.0

    div-double/2addr v1, v3

    .line 296
    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    const-wide v3, 0x405b800000000000L    # 110.0

    mul-double v1, v1, v3

    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    double-to-int v1, v1

    .line 297
    iget-object v2, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v2}, Lcom/cloverchat/app/VoiceUi;->access$24(Lcom/cloverchat/app/VoiceUi;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 298
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v1}, Lcom/cloverchat/app/VoiceUi;->access$24(Lcom/cloverchat/app/VoiceUi;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v2, 0x30

    if-le v1, v2, :cond_2

    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v1}, Lcom/cloverchat/app/VoiceUi;->access$24(Lcom/cloverchat/app/VoiceUi;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 299
    :cond_2
    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v1}, Lcom/cloverchat/app/VoiceUi;->access$25(Lcom/cloverchat/app/VoiceUi;)Lcom/cloverchat/app/VoiceWave;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v1}, Lcom/cloverchat/app/VoiceUi;->access$25(Lcom/cloverchat/app/VoiceUi;)Lcom/cloverchat/app/VoiceWave;

    move-result-object v1

    iget-object v2, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v2}, Lcom/cloverchat/app/VoiceUi;->access$26(Lcom/cloverchat/app/VoiceUi;)[I

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cloverchat/app/VoiceWave;->setWave([I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :cond_3
    :goto_0
    const v1, 0x2bf20

    if-lt v0, v1, :cond_4

    .line 303
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/cloverchat/app/VoiceUi;->access$19(Lcom/cloverchat/app/VoiceUi;Z)V

    return-void

    .line 306
    :cond_4
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$9;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi;->access$27(Lcom/cloverchat/app/VoiceUi;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x78

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
