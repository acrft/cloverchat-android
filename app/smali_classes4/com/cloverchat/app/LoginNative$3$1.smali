.class Lcom/cloverchat/app/LoginNative$3$1;
.super Ljava/lang/Object;
.source "LoginNative.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LoginNative$3;->onResult(Landroidx/credentials/GetCredentialResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/LoginNative$3;

.field private final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/LoginNative$3;Ljava/lang/String;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lcom/cloverchat/app/LoginNative$3$1;->this$1:Lcom/cloverchat/app/LoginNative$3;

    iput-object p2, p0, Lcom/cloverchat/app/LoginNative$3$1;->val$token:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 173
    iget-object v0, p0, Lcom/cloverchat/app/LoginNative$3$1;->this$1:Lcom/cloverchat/app/LoginNative$3;

    invoke-static {v0}, Lcom/cloverchat/app/LoginNative$3;->access$2(Lcom/cloverchat/app/LoginNative$3;)Lcom/cloverchat/app/LoginNative;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cloverchat/app/LoginNative;->access$2(Lcom/cloverchat/app/LoginNative;Z)V

    .line 174
    iget-object v0, p0, Lcom/cloverchat/app/LoginNative$3$1;->this$1:Lcom/cloverchat/app/LoginNative$3;

    invoke-static {v0}, Lcom/cloverchat/app/LoginNative$3;->access$2(Lcom/cloverchat/app/LoginNative$3;)Lcom/cloverchat/app/LoginNative;

    move-result-object v0

    iget-object v1, p0, Lcom/cloverchat/app/LoginNative$3$1;->val$token:Ljava/lang/String;

    if-eqz v1, :cond_0

    const-string v1, "\u062a\u0645 \u0627\u0633\u062a\u0644\u0627\u0645 \u0631\u0645\u0632 \u062c\u0648\u062c\u0644"

    goto :goto_0

    :cond_0
    const-string v1, "\u062a\u0639\u0630\u0631 \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0628\u062c\u0648\u062c\u0644: \u0631\u0645\u0632 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    :goto_0
    invoke-static {v0, v1}, Lcom/cloverchat/app/LoginNative;->access$3(Lcom/cloverchat/app/LoginNative;Ljava/lang/String;)V

    return-void
.end method
