.class Lcom/cloverchat/app/ProviderRows$3;
.super Ljava/lang/Object;
.source "ProviderRows.java"

# interfaces
.implements Landroidx/credentials/CredentialManagerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProviderRows;->startGoogle(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/credentials/CredentialManagerCallback<",
        "Landroidx/credentials/GetCredentialResponse;",
        "Landroidx/credentials/exceptions/GetCredentialException;",
        ">;"
    }
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 159
    iput-object p1, p0, Lcom/cloverchat/app/ProviderRows$3;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroidx/credentials/exceptions/GetCredentialException;)V
    .locals 3

    .line 177
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 178
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "provrows: google error="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroidx/credentials/exceptions/GetCredentialException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "CloverChat"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    iget-object p1, p0, Lcom/cloverchat/app/ProviderRows$3;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/cloverchat/app/ProviderRows$3$4;

    invoke-direct {v1, p0, p1, v0}, Lcom/cloverchat/app/ProviderRows$3$4;-><init>(Lcom/cloverchat/app/ProviderRows$3;Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Landroidx/credentials/exceptions/GetCredentialException;

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/ProviderRows$3;->onError(Landroidx/credentials/exceptions/GetCredentialException;)V

    return-void
.end method

.method public onResult(Landroidx/credentials/GetCredentialResponse;)V
    .locals 3

    .line 161
    invoke-static {p1}, Lcom/cloverchat/app/ProviderRows;->access$1(Landroidx/credentials/GetCredentialResponse;)Ljava/lang/String;

    move-result-object p1

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "provrows: google token received="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloverChat"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_1

    .line 164
    iget-object p1, p0, Lcom/cloverchat/app/ProviderRows$3;->val$a:Landroid/app/Activity;

    new-instance v0, Lcom/cloverchat/app/ProviderRows$3$1;

    invoke-direct {v0, p0, p1}, Lcom/cloverchat/app/ProviderRows$3$1;-><init>(Lcom/cloverchat/app/ProviderRows$3;Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 169
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/ProviderRows$3;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/cloverchat/app/ProviderRows$3$2;

    invoke-direct {v1, p0, v0}, Lcom/cloverchat/app/ProviderRows$3$2;-><init>(Lcom/cloverchat/app/ProviderRows$3;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 172
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cloverchat/app/ProviderRows$3$3;

    iget-object v2, p0, Lcom/cloverchat/app/ProviderRows$3;->val$a:Landroid/app/Activity;

    invoke-direct {v1, p0, v2, p1}, Lcom/cloverchat/app/ProviderRows$3$3;-><init>(Lcom/cloverchat/app/ProviderRows$3;Landroid/app/Activity;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 174
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Landroidx/credentials/GetCredentialResponse;

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/ProviderRows$3;->onResult(Landroidx/credentials/GetCredentialResponse;)V

    return-void
.end method
