.class Lcom/cloverchat/app/VoiceUi$13;
.super Ljava/lang/Object;
.source "VoiceUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/VoiceUi;->deliver(Ljava/io/File;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/VoiceUi;

.field private final synthetic val$msg:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/VoiceUi;Lorg/json/JSONObject;)V
    .locals 0

    .line 520
    iput-object p1, p0, Lcom/cloverchat/app/VoiceUi$13;->this$0:Lcom/cloverchat/app/VoiceUi;

    iput-object p2, p0, Lcom/cloverchat/app/VoiceUi$13;->val$msg:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 523
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$13;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi;->access$2(Lcom/cloverchat/app/VoiceUi;)Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/cloverchat/app/ChatActivity;

    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi$13;->val$msg:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lcom/cloverchat/app/ChatActivity;->access$sendMessage(Lcom/cloverchat/app/ChatActivity;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 525
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "send message failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloverChat"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$13;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi;->access$2(Lcom/cloverchat/app/VoiceUi;)Landroid/app/Activity;

    move-result-object v0

    const-string v1, "\u062a\u0639\u0630\u0631 \u0625\u0631\u0633\u0627\u0644 \u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u0627\u0644\u0635\u0648\u062a\u064a\u0629 \u2014 \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 528
    :goto_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$13;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi;->access$30(Lcom/cloverchat/app/VoiceUi;)V

    .line 529
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$13;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi;->access$29(Lcom/cloverchat/app/VoiceUi;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$13;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi;->access$29(Lcom/cloverchat/app/VoiceUi;)Landroid/view/View;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    return-void
.end method
