.class Lcom/cloverchat/app/VoiceUi$2;
.super Ljava/lang/Object;
.source "VoiceUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/VoiceUi;->wire()V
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

    .line 118
    iput-object p1, p0, Lcom/cloverchat/app/VoiceUi$2;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 120
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$2;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1}, Lcom/cloverchat/app/VoiceUi;->access$1(Lcom/cloverchat/app/VoiceUi;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 121
    :cond_0
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$2;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1}, Lcom/cloverchat/app/VoiceUi;->access$2(Lcom/cloverchat/app/VoiceUi;)Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$2;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi;->access$2(Lcom/cloverchat/app/VoiceUi;)Landroid/app/Activity;

    move-result-object v0

    const-string v1, "btnSend"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 122
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :cond_1
    return-void
.end method
