.class Lcom/cloverchat/app/LinkedRows$2$4;
.super Ljava/lang/Object;
.source "LinkedRows.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LinkedRows$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/LinkedRows$2;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$anyOk:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final synthetic val$finish:Ljava/lang/Runnable;

.field private final synthetic val$tok:Ljava/lang/String;

.field private final synthetic val$uid:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/LinkedRows$2;Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0

    .line 362
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$2$4;->this$1:Lcom/cloverchat/app/LinkedRows$2;

    iput-object p2, p0, Lcom/cloverchat/app/LinkedRows$2$4;->val$uid:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/LinkedRows$2$4;->val$tok:Ljava/lang/String;

    iput-object p4, p0, Lcom/cloverchat/app/LinkedRows$2$4;->val$anyOk:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p5, p0, Lcom/cloverchat/app/LinkedRows$2$4;->val$act:Landroid/app/Activity;

    iput-object p6, p0, Lcom/cloverchat/app/LinkedRows$2$4;->val$finish:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const-string v0, "email"

    .line 365
    :try_start_0
    iget-object v1, p0, Lcom/cloverchat/app/LinkedRows$2$4;->val$uid:Ljava/lang/String;

    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$2$4;->val$tok:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/cloverchat/app/LinkedRows;->access$17(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 367
    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$2$4;->val$anyOk:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 369
    invoke-static {}, Lcom/cloverchat/app/LinkedRows;->access$18()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, ""

    const/4 v5, 0x0

    if-nez v2, :cond_1

    .line 370
    :try_start_1
    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$2$4;->val$act:Landroid/app/Activity;

    invoke-virtual {v1, v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 371
    invoke-static {}, Lcom/cloverchat/app/LinkedRows;->access$19()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-static {}, Lcom/cloverchat/app/LinkedRows;->access$20()Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v7, 0x0

    goto :goto_0

    :cond_0
    const/4 v7, 0x1

    .line 370
    :goto_0
    invoke-static {v2, v0, v6, v3, v7}, Lcom/cloverchat/app/LinkedRows;->access$16(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZ)Z

    move-result v0

    or-int/2addr v0, v5

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 373
    :goto_1
    invoke-static {}, Lcom/cloverchat/app/LinkedRows;->access$21()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3

    .line 374
    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$2$4;->val$act:Landroid/app/Activity;

    const-string v6, "gh"

    const-string v7, "ghLogin"

    invoke-virtual {v1, v7, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 375
    invoke-static {}, Lcom/cloverchat/app/LinkedRows;->access$19()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {}, Lcom/cloverchat/app/LinkedRows;->access$22()Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v3, 0x0

    .line 374
    :cond_2
    invoke-static {v2, v6, v1, v5, v3}, Lcom/cloverchat/app/LinkedRows;->access$16(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZ)Z

    move-result v1

    or-int/2addr v0, v1

    :cond_3
    if-eqz v0, :cond_4

    .line 378
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$2$4;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/LinkedRows;->access$11(Landroid/app/Activity;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 383
    :catchall_0
    :cond_4
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$2$4;->val$finish:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
