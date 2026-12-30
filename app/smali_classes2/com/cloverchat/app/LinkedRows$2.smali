.class Lcom/cloverchat/app/LinkedRows$2;
.super Ljava/lang/Object;
.source "LinkedRows.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LinkedRows;->sync(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$s:Lcom/cloverchat/app/Store;

.field private final synthetic val$uid:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/Store;Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 255
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$2;->val$s:Lcom/cloverchat/app/Store;

    iput-object p2, p0, Lcom/cloverchat/app/LinkedRows$2;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/cloverchat/app/LinkedRows$2;->val$uid:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    const-string v0, ""

    .line 259
    :try_start_0
    iget-object v1, p0, Lcom/cloverchat/app/LinkedRows$2;->val$s:Lcom/cloverchat/app/Store;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/cloverchat/app/LinkedRows$2;->val$s:Lcom/cloverchat/app/Store;

    invoke-virtual {v1}, Lcom/cloverchat/app/Store;->token()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :cond_1
    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 263
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    .line 271
    :cond_2
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 273
    new-instance v8, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v8, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 274
    new-instance v9, Lcom/cloverchat/app/LinkedRows$2$1;

    iget-object v1, p0, Lcom/cloverchat/app/LinkedRows$2;->val$act:Landroid/app/Activity;

    invoke-direct {v9, p0, v2, v8, v1}, Lcom/cloverchat/app/LinkedRows$2$1;-><init>(Lcom/cloverchat/app/LinkedRows$2;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;)V

    .line 286
    new-instance v7, Ljava/lang/Thread;

    new-instance v10, Lcom/cloverchat/app/LinkedRows$2$2;

    iget-object v5, p0, Lcom/cloverchat/app/LinkedRows$2;->val$act:Landroid/app/Activity;

    move-object v1, v10

    move-object v2, p0

    move-object v3, v0

    move-object v4, v8

    move-object v6, v9

    invoke-direct/range {v1 .. v6}, Lcom/cloverchat/app/LinkedRows$2$2;-><init>(Lcom/cloverchat/app/LinkedRows$2;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-direct {v7, v10}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 305
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    .line 308
    new-instance v10, Ljava/lang/Thread;

    new-instance v11, Lcom/cloverchat/app/LinkedRows$2$3;

    iget-object v3, p0, Lcom/cloverchat/app/LinkedRows$2;->val$act:Landroid/app/Activity;

    iget-object v4, p0, Lcom/cloverchat/app/LinkedRows$2;->val$s:Lcom/cloverchat/app/Store;

    move-object v1, v11

    move-object v5, v0

    move-object v6, v8

    move-object v7, v9

    invoke-direct/range {v1 .. v7}, Lcom/cloverchat/app/LinkedRows$2$3;-><init>(Lcom/cloverchat/app/LinkedRows$2;Landroid/app/Activity;Lcom/cloverchat/app/Store;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Runnable;)V

    invoke-direct {v10, v11}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 359
    invoke-virtual {v10}, Ljava/lang/Thread;->start()V

    .line 362
    new-instance v10, Ljava/lang/Thread;

    new-instance v11, Lcom/cloverchat/app/LinkedRows$2$4;

    iget-object v3, p0, Lcom/cloverchat/app/LinkedRows$2;->val$uid:Ljava/lang/String;

    iget-object v6, p0, Lcom/cloverchat/app/LinkedRows$2;->val$act:Landroid/app/Activity;

    move-object v1, v11

    move-object v4, v0

    move-object v5, v8

    invoke-direct/range {v1 .. v7}, Lcom/cloverchat/app/LinkedRows$2$4;-><init>(Lcom/cloverchat/app/LinkedRows$2;Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-direct {v10, v11}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 385
    invoke-virtual {v10}, Ljava/lang/Thread;->start()V

    return-void

    .line 264
    :cond_3
    :goto_1
    invoke-static {v1}, Lcom/cloverchat/app/LinkedRows;->access$6(Z)V

    .line 265
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$2;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/LinkedRows;->access$7(Landroid/app/Activity;)V

    return-void
.end method
