.class Lcom/cloverchat/app/OfflineLine$5;
.super Ljava/lang/Object;
.source "OfflineLine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/OfflineLine;->probe(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$seq:I

.field private final synthetic val$start:J


# direct methods
.method constructor <init>(IJLandroid/app/Activity;)V
    .locals 0

    .line 210
    iput p1, p0, Lcom/cloverchat/app/OfflineLine$5;->val$seq:I

    iput-wide p2, p0, Lcom/cloverchat/app/OfflineLine$5;->val$start:J

    iput-object p4, p0, Lcom/cloverchat/app/OfflineLine$5;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 212
    invoke-static {}, Lcom/cloverchat/app/OfflineLine;->access$10()Z

    move-result v3

    .line 214
    :try_start_0
    new-instance v7, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v7, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v8, Lcom/cloverchat/app/OfflineLine$5$1;

    iget v2, p0, Lcom/cloverchat/app/OfflineLine$5;->val$seq:I

    iget-wide v4, p0, Lcom/cloverchat/app/OfflineLine$5;->val$start:J

    iget-object v6, p0, Lcom/cloverchat/app/OfflineLine$5;->val$a:Landroid/app/Activity;

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/cloverchat/app/OfflineLine$5$1;-><init>(Lcom/cloverchat/app/OfflineLine$5;IZJLandroid/app/Activity;)V

    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
