.class Lcom/cloverchat/app/LoginNative$3$2;
.super Ljava/lang/Object;
.source "LoginNative.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LoginNative$3;->onError(Landroidx/credentials/exceptions/GetCredentialException;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/LoginNative$3;

.field private final synthetic val$code:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/LoginNative$3;Ljava/lang/String;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/cloverchat/app/LoginNative$3$2;->this$1:Lcom/cloverchat/app/LoginNative$3;

    iput-object p2, p0, Lcom/cloverchat/app/LoginNative$3$2;->val$code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 183
    iget-object v0, p0, Lcom/cloverchat/app/LoginNative$3$2;->this$1:Lcom/cloverchat/app/LoginNative$3;

    invoke-static {v0}, Lcom/cloverchat/app/LoginNative$3;->access$2(Lcom/cloverchat/app/LoginNative$3;)Lcom/cloverchat/app/LoginNative;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cloverchat/app/LoginNative;->access$2(Lcom/cloverchat/app/LoginNative;Z)V

    .line 184
    iget-object v0, p0, Lcom/cloverchat/app/LoginNative$3$2;->this$1:Lcom/cloverchat/app/LoginNative$3;

    invoke-static {v0}, Lcom/cloverchat/app/LoginNative$3;->access$2(Lcom/cloverchat/app/LoginNative$3;)Lcom/cloverchat/app/LoginNative;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u062a\u0639\u0630\u0631 \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0628\u062c\u0648\u062c\u0644: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/cloverchat/app/LoginNative$3$2;->val$code:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/cloverchat/app/LoginNative;->access$3(Lcom/cloverchat/app/LoginNative;Ljava/lang/String;)V

    return-void
.end method
