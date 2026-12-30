.class Lcom/cloverchat/app/LinkedRows$1$1;
.super Ljava/lang/Object;
.source "LinkedRows.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LinkedRows$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/LinkedRows$1;

.field private final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/LinkedRows$1;Landroid/app/Activity;)V
    .locals 0

    .line 197
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$1$1;->this$1:Lcom/cloverchat/app/LinkedRows$1;

    iput-object p2, p0, Lcom/cloverchat/app/LinkedRows$1$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 199
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 200
    new-instance v1, Lcom/cloverchat/app/LinkedRows$1$1$1;

    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$1$1;->val$act:Landroid/app/Activity;

    invoke-direct {v1, p0, v2}, Lcom/cloverchat/app/LinkedRows$1$1$1;-><init>(Lcom/cloverchat/app/LinkedRows$1$1;Landroid/app/Activity;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
