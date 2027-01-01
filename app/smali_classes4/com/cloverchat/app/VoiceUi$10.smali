.class Lcom/cloverchat/app/VoiceUi$10;
.super Ljava/lang/Object;
.source "VoiceUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/VoiceUi;->upload(Ljava/io/File;I[I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/VoiceUi;

.field private final synthetic val$dur:I

.field private final synthetic val$f:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/VoiceUi;Ljava/io/File;I)V
    .locals 0

    .line 448
    iput-object p1, p0, Lcom/cloverchat/app/VoiceUi$10;->this$0:Lcom/cloverchat/app/VoiceUi;

    iput-object p2, p0, Lcom/cloverchat/app/VoiceUi$10;->val$f:Ljava/io/File;

    iput p3, p0, Lcom/cloverchat/app/VoiceUi$10;->val$dur:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cloverchat/app/VoiceUi$10;)Lcom/cloverchat/app/VoiceUi;
    .locals 0

    .line 448
    iget-object p0, p0, Lcom/cloverchat/app/VoiceUi$10;->this$0:Lcom/cloverchat/app/VoiceUi;

    return-object p0
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 451
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$10;->this$0:Lcom/cloverchat/app/VoiceUi;

    iget-object v1, p0, Lcom/cloverchat/app/VoiceUi$10;->val$f:Ljava/io/File;

    iget v2, p0, Lcom/cloverchat/app/VoiceUi$10;->val$dur:I

    invoke-static {v0, v1, v2}, Lcom/cloverchat/app/VoiceUi;->access$28(Lcom/cloverchat/app/VoiceUi;Ljava/io/File;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 453
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "voice send failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloverChat"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$10;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi;->access$2(Lcom/cloverchat/app/VoiceUi;)Landroid/app/Activity;

    move-result-object v0

    const-string v1, "\u062a\u0639\u0630\u0631 \u0625\u0631\u0633\u0627\u0644 \u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u0627\u0644\u0635\u0648\u062a\u064a\u0629 \u2014 \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Voice;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 455
    iget-object v0, p0, Lcom/cloverchat/app/VoiceUi$10;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v0}, Lcom/cloverchat/app/VoiceUi;->access$27(Lcom/cloverchat/app/VoiceUi;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/cloverchat/app/VoiceUi$10$1;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/VoiceUi$10$1;-><init>(Lcom/cloverchat/app/VoiceUi$10;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method
