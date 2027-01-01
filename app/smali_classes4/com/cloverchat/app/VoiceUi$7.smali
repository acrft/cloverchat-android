.class Lcom/cloverchat/app/VoiceUi$7;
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

    .line 183
    iput-object p1, p0, Lcom/cloverchat/app/VoiceUi$7;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 184
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$7;->this$0:Lcom/cloverchat/app/VoiceUi;

    const-string v0, "\u0627\u062a\u0644\u063a\u0649 \u0627\u0644\u062a\u0633\u062c\u064a\u0644"

    invoke-static {p1, v0}, Lcom/cloverchat/app/VoiceUi;->access$18(Lcom/cloverchat/app/VoiceUi;Ljava/lang/String;)V

    return-void
.end method
