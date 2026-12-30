.class Lcom/cloverchat/app/OfflineLine$4;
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


# direct methods
.method constructor <init>(ILandroid/app/Activity;)V
    .locals 0

    .line 196
    iput p1, p0, Lcom/cloverchat/app/OfflineLine$4;->val$seq:I

    iput-object p2, p0, Lcom/cloverchat/app/OfflineLine$4;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 199
    :try_start_0
    iget v0, p0, Lcom/cloverchat/app/OfflineLine$4;->val$seq:I

    invoke-static {}, Lcom/cloverchat/app/OfflineLine;->access$6()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/cloverchat/app/OfflineLine;->access$7()Z

    move-result v0

    if-nez v0, :cond_0

    .line 200
    invoke-static {}, Lcom/cloverchat/app/OfflineLine;->access$8()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-static {v0}, Lcom/cloverchat/app/OfflineLine;->access$9(I)V

    const-string v0, "OfflineLine"

    .line 201
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "probe timeout, fails="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/cloverchat/app/OfflineLine;->access$8()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    invoke-static {}, Lcom/cloverchat/app/OfflineLine;->access$8()I

    move-result v0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_0

    .line 203
    iget-object v0, p0, Lcom/cloverchat/app/OfflineLine$4;->val$a:Landroid/app/Activity;

    invoke-static {v0, v1}, Lcom/cloverchat/app/OfflineLine;->access$3(Landroid/app/Activity;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
