.class Lcom/cloverchat/app/VoiceBubble$5$1;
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

.field private final synthetic val$r:Lcom/cloverchat/app/VoiceBubble$Ready;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/VoiceBubble$5;Lcom/cloverchat/app/VoiceBubble$Ready;)V
    .locals 0

    .line 344
    iput-object p1, p0, Lcom/cloverchat/app/VoiceBubble$5$1;->this$1:Lcom/cloverchat/app/VoiceBubble$5;

    iput-object p2, p0, Lcom/cloverchat/app/VoiceBubble$5$1;->val$r:Lcom/cloverchat/app/VoiceBubble$Ready;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 345
    iget-object v0, p0, Lcom/cloverchat/app/VoiceBubble$5$1;->val$r:Lcom/cloverchat/app/VoiceBubble$Ready;

    invoke-interface {v0}, Lcom/cloverchat/app/VoiceBubble$Ready;->failed()V

    return-void
.end method
