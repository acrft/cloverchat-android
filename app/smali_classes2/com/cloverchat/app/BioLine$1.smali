.class Lcom/cloverchat/app/BioLine$1;
.super Ljava/lang/Object;
.source "BioLine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/BioLine;->fill(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$fUid:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/cloverchat/app/BioLine$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/BioLine$1;->val$fUid:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 47
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/BioLine$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/BioLine$1;->val$fUid:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/BioLine;->access$0(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string v0, ""

    .line 51
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 55
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/cloverchat/app/BioLine$1;->val$a:Landroid/app/Activity;

    new-instance v2, Lcom/cloverchat/app/BioLine$1$1;

    invoke-direct {v2, p0, v1, v0}, Lcom/cloverchat/app/BioLine$1$1;-><init>(Lcom/cloverchat/app/BioLine$1;Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method
