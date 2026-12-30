.class Lcom/cloverchat/app/LinkedRows$2$1;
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

.field private final synthetic val$left:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/LinkedRows$2;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;)V
    .locals 0

    .line 274
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$2$1;->this$1:Lcom/cloverchat/app/LinkedRows$2;

    iput-object p2, p0, Lcom/cloverchat/app/LinkedRows$2$1;->val$left:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p3, p0, Lcom/cloverchat/app/LinkedRows$2$1;->val$anyOk:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p4, p0, Lcom/cloverchat/app/LinkedRows$2$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$2$1;->val$left:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 277
    invoke-static {v0}, Lcom/cloverchat/app/LinkedRows;->access$6(Z)V

    .line 278
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$2$1;->val$anyOk:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 279
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$2$1;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/LinkedRows;->access$7(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method
