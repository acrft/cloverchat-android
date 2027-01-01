.class Lcom/cloverchat/app/ProviderRows$3$3;
.super Ljava/lang/Object;
.source "ProviderRows.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProviderRows$3;->onResult(Landroidx/credentials/GetCredentialResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/ProviderRows$3;

.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$googleToken:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ProviderRows$3;Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lcom/cloverchat/app/ProviderRows$3$3;->this$1:Lcom/cloverchat/app/ProviderRows$3;

    iput-object p2, p0, Lcom/cloverchat/app/ProviderRows$3$3;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/cloverchat/app/ProviderRows$3$3;->val$googleToken:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 207
    iget-object v0, p0, Lcom/cloverchat/app/ProviderRows$3$3;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/ProviderRows$3$3;->val$googleToken:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/ProviderRows;->access$2(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
