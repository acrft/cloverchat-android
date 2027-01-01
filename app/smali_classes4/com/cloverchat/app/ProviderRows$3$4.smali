.class Lcom/cloverchat/app/ProviderRows$3$4;
.super Ljava/lang/Object;
.source "ProviderRows.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProviderRows$3;->onError(Landroidx/credentials/exceptions/GetCredentialException;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/ProviderRows$3;

.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$code:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ProviderRows$3;Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lcom/cloverchat/app/ProviderRows$3$4;->this$1:Lcom/cloverchat/app/ProviderRows$3;

    iput-object p2, p0, Lcom/cloverchat/app/ProviderRows$3$4;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/cloverchat/app/ProviderRows$3$4;->val$code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 214
    iget-object v0, p0, Lcom/cloverchat/app/ProviderRows$3$4;->val$a:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u062a\u0639\u0630\u0631 \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0628\u062c\u0648\u062c\u0644: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/cloverchat/app/ProviderRows$3$4;->val$code:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/cloverchat/app/ProviderRows;->access$0(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
