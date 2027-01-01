.class Lcom/cloverchat/app/VoiceBubble$5$2;
.super Ljava/lang/Object;
.source "VoiceBubble.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/VoiceBubble$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/VoiceBubble$5;

.field private final synthetic val$cache:Ljava/io/File;

.field private final synthetic val$r:Lcom/cloverchat/app/VoiceBubble$Ready;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/VoiceBubble$5;Ljava/io/File;Lcom/cloverchat/app/VoiceBubble$Ready;)V
    .locals 0

    .line 351
    iput-object p1, p0, Lcom/cloverchat/app/VoiceBubble$5$2;->this$1:Lcom/cloverchat/app/VoiceBubble$5;

    iput-object p2, p0, Lcom/cloverchat/app/VoiceBubble$5$2;->val$cache:Ljava/io/File;

    iput-object p3, p0, Lcom/cloverchat/app/VoiceBubble$5$2;->val$r:Lcom/cloverchat/app/VoiceBubble$Ready;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 353
    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$5$2;->val$cache:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$5$2;->val$cache:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$5$2;->val$r:Lcom/cloverchat/app/VoiceBubble$Ready;

    iget-object v1, p0, Lcom/cloverchat/app/VoiceBubble$5$2;->val$cache:Ljava/io/File;

    invoke-interface {v0, v1}, Lcom/cloverchat/app/VoiceBubble$Ready;->ready(Ljava/io/File;)V

    goto :goto_0

    .line 354
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$5$2;->val$r:Lcom/cloverchat/app/VoiceBubble$Ready;

    invoke-interface {v0}, Lcom/cloverchat/app/VoiceBubble$Ready;->failed()V

    :goto_0
    return-void
.end method
