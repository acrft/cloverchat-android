.class Lcom/cloverchat/app/OfflineLine$5$1;
.super Ljava/lang/Object;
.source "OfflineLine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/OfflineLine$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/OfflineLine$5;

.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$ok:Z

.field private final synthetic val$seq:I

.field private final synthetic val$start:J


# direct methods
.method constructor <init>(Lcom/cloverchat/app/OfflineLine$5;IZJLandroid/app/Activity;)V
    .locals 0

    .line 214
    iput-object p1, p0, Lcom/cloverchat/app/OfflineLine$5$1;->this$1:Lcom/cloverchat/app/OfflineLine$5;

    iput p2, p0, Lcom/cloverchat/app/OfflineLine$5$1;->val$seq:I

    iput-boolean p3, p0, Lcom/cloverchat/app/OfflineLine$5$1;->val$ok:Z

    iput-wide p4, p0, Lcom/cloverchat/app/OfflineLine$5$1;->val$start:J

    iput-object p6, p0, Lcom/cloverchat/app/OfflineLine$5$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 217
    :try_start_0
    iget v0, p0, Lcom/cloverchat/app/OfflineLine$5$1;->val$seq:I

    invoke-static {}, Lcom/cloverchat/app/OfflineLine;->access$6()I

    move-result v1

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 220
    invoke-static {v0}, Lcom/cloverchat/app/OfflineLine;->access$11(Z)V

    .line 221
    iget-boolean v1, p0, Lcom/cloverchat/app/OfflineLine$5$1;->val$ok:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 222
    invoke-static {v2}, Lcom/cloverchat/app/OfflineLine;->access$9(I)V

    goto :goto_0

    .line 224
    :cond_1
    invoke-static {}, Lcom/cloverchat/app/OfflineLine;->access$8()I

    move-result v1

    add-int/2addr v1, v0

    invoke-static {v1}, Lcom/cloverchat/app/OfflineLine;->access$9(I)V

    :goto_0
    const-string v1, "OfflineLine"

    .line 226
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "probe answered="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v4, p0, Lcom/cloverchat/app/OfflineLine$5$1;->val$ok:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " fails="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/cloverchat/app/OfflineLine;->access$8()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " in "

    .line 227
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/cloverchat/app/OfflineLine$5$1;->val$start:J

    sub-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "ms"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 226
    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    iget-boolean v1, p0, Lcom/cloverchat/app/OfflineLine$5$1;->val$ok:Z

    if-eqz v1, :cond_2

    .line 230
    iget-object v0, p0, Lcom/cloverchat/app/OfflineLine$5$1;->val$a:Landroid/app/Activity;

    invoke-static {v0, v2}, Lcom/cloverchat/app/OfflineLine;->access$3(Landroid/app/Activity;Z)V

    goto :goto_1

    .line 231
    :cond_2
    invoke-static {}, Lcom/cloverchat/app/OfflineLine;->access$8()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_3

    .line 232
    iget-object v1, p0, Lcom/cloverchat/app/OfflineLine$5$1;->val$a:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/cloverchat/app/OfflineLine;->access$3(Landroid/app/Activity;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    :goto_1
    return-void
.end method
