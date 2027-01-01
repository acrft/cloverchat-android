.class Lcom/cloverchat/app/VoiceUi$8;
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

    .line 186
    iput-object p1, p0, Lcom/cloverchat/app/VoiceUi$8;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 187
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$8;->this$0:Lcom/cloverchat/app/VoiceUi;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/cloverchat/app/VoiceUi;->access$19(Lcom/cloverchat/app/VoiceUi;Z)V

    return-void
.end method
