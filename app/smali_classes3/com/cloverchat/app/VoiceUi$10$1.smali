.class Lcom/cloverchat/app/VoiceUi$10$1;
.super Ljava/lang/Object;
.source "VoiceUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/VoiceUi$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/VoiceUi$10;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/VoiceUi$10;)V
    .locals 0

    .line 455
    iput-object p1, p0, Lcom/cloverchat/app/VoiceUi$10$1;->this$1:Lcom/cloverchat/app/VoiceUi$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 457
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$10$1;->this$1:Lcom/cloverchat/app/VoiceUi$10;

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi$10;->access$0(Lcom/cloverchat/app/VoiceUi$10;)Lcom/cloverchat/app/VoiceUi;

    move-result-object v0

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi;->access$29(Lcom/cloverchat/app/VoiceUi;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$10$1;->this$1:Lcom/cloverchat/app/VoiceUi$10;

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi$10;->access$0(Lcom/cloverchat/app/VoiceUi$10;)Lcom/cloverchat/app/VoiceUi;

    move-result-object v0

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi;->access$29(Lcom/cloverchat/app/VoiceUi;)Landroid/view/View;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 458
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$10$1;->this$1:Lcom/cloverchat/app/VoiceUi$10;

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi$10;->access$0(Lcom/cloverchat/app/VoiceUi$10;)Lcom/cloverchat/app/VoiceUi;

    move-result-object v0

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi;->access$30(Lcom/cloverchat/app/VoiceUi;)V

    return-void
.end method
