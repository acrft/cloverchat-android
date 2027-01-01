.class Lcom/cloverchat/app/VoiceBubble$1;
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
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$h:Landroid/os/Handler;

.field private final synthetic val$v:Lorg/json/JSONObject;

.field private final synthetic val$wave:Lcom/cloverchat/app/VoiceWave;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lorg/json/JSONObject;Landroid/os/Handler;Lcom/cloverchat/app/VoiceWave;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/cloverchat/app/VoiceBubble$1;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/VoiceBubble$1;->val$v:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/cloverchat/app/VoiceBubble$1;->val$h:Landroid/os/Handler;

    iput-object p4, p0, Lcom/cloverchat/app/VoiceBubble$1;->val$wave:Lcom/cloverchat/app/VoiceWave;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 167
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/VoiceBubble$1;->val$v:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lcom/cloverchat/app/VoiceBubble;->access$0(Landroid/app/Activity;Lorg/json/JSONObject;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 169
    invoke-static {v0}, Lcom/cloverchat/app/VoicePeaks;->compute(Ljava/io/File;)[I

    move-result-object v0

    .line 170
    array-length v1, v0

    if-lez v1, :cond_0

    .line 171
    iget-object v1, p0, Lcom/cloverchat/app/VoiceBubble$1;->val$h:Landroid/os/Handler;

    new-instance v2, Lcom/cloverchat/app/VoiceBubble$1$1;

    iget-object v3, p0, Lcom/cloverchat/app/VoiceBubble$1;->val$wave:Lcom/cloverchat/app/VoiceWave;

    invoke-direct {v2, p0, v3, v0}, Lcom/cloverchat/app/VoiceBubble$1$1;-><init>(Lcom/cloverchat/app/VoiceBubble$1;Lcom/cloverchat/app/VoiceWave;[I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
