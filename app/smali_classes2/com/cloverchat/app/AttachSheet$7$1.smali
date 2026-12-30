.class Lcom/cloverchat/app/AttachSheet$7$1;
.super Ljava/lang/Object;
.source "AttachSheet.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AttachSheet$7;->onActivityResumed(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/AttachSheet$7;

.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$u:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/AttachSheet$7;Landroid/app/Activity;Landroid/net/Uri;)V
    .locals 0

    .line 469
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet$7$1;->this$1:Lcom/cloverchat/app/AttachSheet$7;

    iput-object p2, p0, Lcom/cloverchat/app/AttachSheet$7$1;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/cloverchat/app/AttachSheet$7$1;->val$u:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "AttachSheet"

    const/4 v1, 0x0

    .line 471
    invoke-static {v1}, Lcom/cloverchat/app/AttachSheet;->access$7(Z)V

    const/4 v2, 0x0

    .line 472
    invoke-static {v2}, Lcom/cloverchat/app/AttachSheet;->access$8(Landroid/net/Uri;)V

    const-wide/16 v2, -0x1

    .line 478
    :try_start_0
    iget-object v4, p0, Lcom/cloverchat/app/AttachSheet$7$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet$7$1;->val$u:Landroid/net/Uri;

    const-string v6, "r"

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 480
    invoke-virtual {v4}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v2

    .line 481
    invoke-virtual {v4}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :cond_0
    :goto_0
    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    const/4 v1, 0x1

    .line 486
    :cond_1
    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "capture back: uri="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet$7$1;->val$u:Landroid/net/Uri;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " bytes="

    .line 487
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 486
    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v1, :cond_3

    .line 490
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet$7$1;->val$a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet$7$1;->val$u:Landroid/net/Uri;

    invoke-static {v1, v2}, Lcom/cloverchat/app/AttachSheet;->access$9(Landroid/app/Activity;Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v1

    .line 491
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "capture copied: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$7$1;->val$a:Landroid/app/Activity;

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet$7$1;->val$u:Landroid/net/Uri;

    :cond_2
    invoke-static {v0, v1}, Lcom/cloverchat/app/AttachSheet;->access$10(Landroid/app/Activity;Landroid/net/Uri;)V

    goto :goto_1

    :cond_3
    const-string v1, "capture cancelled, nothing opened"

    .line 495
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :goto_1
    return-void
.end method
