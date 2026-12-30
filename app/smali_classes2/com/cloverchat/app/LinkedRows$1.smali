.class Lcom/cloverchat/app/LinkedRows$1;
.super Ljava/lang/Object;
.source "LinkedRows.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LinkedRows;->fetchOnce(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$token:Ljava/lang/String;

.field private final synthetic val$uid:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$1;->val$uid:Ljava/lang/String;

    iput-object p2, p0, Lcom/cloverchat/app/LinkedRows$1;->val$token:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/LinkedRows$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    .line 179
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Fs;->INSTANCE:Lcom/cloverchat/app/Fs;

    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$1;->val$uid:Ljava/lang/String;

    iget-object v3, p0, Lcom/cloverchat/app/LinkedRows$1;->val$token:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/cloverchat/app/Fs;->profile(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 180
    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$1;->val$act:Landroid/app/Activity;

    invoke-static {v1, v2}, Lcom/cloverchat/app/LinkedRows;->access$0(Lorg/json/JSONObject;Landroid/content/Context;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_0

    .line 186
    :try_start_1
    sget-object v2, Lcom/cloverchat/app/Rtdb;->INSTANCE:Lcom/cloverchat/app/Rtdb;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "users/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/cloverchat/app/LinkedRows$1;->val$uid:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/cloverchat/app/LinkedRows$1;->val$token:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lcom/cloverchat/app/Rtdb;->getObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 187
    iget-object v3, p0, Lcom/cloverchat/app/LinkedRows$1;->val$act:Landroid/app/Activity;

    invoke-static {v2, v3}, Lcom/cloverchat/app/LinkedRows;->access$0(Lorg/json/JSONObject;Landroid/content/Context;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    nop

    .line 191
    :cond_0
    :goto_1
    invoke-static {v0}, Lcom/cloverchat/app/LinkedRows;->access$1(Z)V

    .line 192
    invoke-static {}, Lcom/cloverchat/app/LinkedRows;->access$2()V

    if-nez v1, :cond_1

    .line 194
    invoke-static {}, Lcom/cloverchat/app/LinkedRows;->access$3()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    .line 195
    invoke-static {}, Lcom/cloverchat/app/LinkedRows;->access$3()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/cloverchat/app/LinkedRows;->access$4(I)V

    .line 197
    :try_start_2
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$1;->val$act:Landroid/app/Activity;

    new-instance v1, Lcom/cloverchat/app/LinkedRows$1$1;

    invoke-direct {v1, p0, v0}, Lcom/cloverchat/app/LinkedRows$1$1;-><init>(Lcom/cloverchat/app/LinkedRows$1;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    :cond_1
    return-void
.end method
