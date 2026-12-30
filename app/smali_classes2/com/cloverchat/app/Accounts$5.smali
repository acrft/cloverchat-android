.class Lcom/cloverchat/app/Accounts$5;
.super Ljava/lang/Object;
.source "Accounts.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Accounts;->cleanParkedTokens(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$refresh:Ljava/lang/String;

.field private final synthetic val$stored:Ljava/lang/String;

.field private final synthetic val$uid:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 417
    iput-object p1, p0, Lcom/cloverchat/app/Accounts$5;->val$stored:Ljava/lang/String;

    iput-object p2, p0, Lcom/cloverchat/app/Accounts$5;->val$refresh:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/Accounts$5;->val$uid:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 419
    iget-object v0, p0, Lcom/cloverchat/app/Accounts$5;->val$stored:Ljava/lang/String;

    .line 421
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Fb;->INSTANCE:Lcom/cloverchat/app/Fb;

    iget-object v2, p0, Lcom/cloverchat/app/Accounts$5;->val$refresh:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/cloverchat/app/Fb;->refresh(Ljava/lang/String;)Lcom/cloverchat/app/Fb$Sess;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 422
    invoke-virtual {v1}, Lcom/cloverchat/app/Fb$Sess;->getIdToken()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/cloverchat/app/Fb$Sess;->getIdToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 423
    invoke-virtual {v1}, Lcom/cloverchat/app/Fb$Sess;->getIdToken()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 427
    :catchall_0
    :cond_0
    iget-object v1, p0, Lcom/cloverchat/app/Accounts$5;->val$uid:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lcom/cloverchat/app/Accounts;->removeTokenAsync(Ljava/lang/String;Ljava/lang/String;Lcom/cloverchat/app/Accounts$TokenDone;)V

    return-void
.end method
