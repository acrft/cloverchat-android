.class Lcom/cloverchat/app/LinkedRows$2$3;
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

.field private final synthetic val$s:Lcom/cloverchat/app/Store;

.field private final synthetic val$tok:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/LinkedRows$2;Landroid/app/Activity;Lcom/cloverchat/app/Store;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Runnable;)V
    .locals 0

    .line 308
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$2$3;->this$1:Lcom/cloverchat/app/LinkedRows$2;

    iput-object p2, p0, Lcom/cloverchat/app/LinkedRows$2$3;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/cloverchat/app/LinkedRows$2$3;->val$s:Lcom/cloverchat/app/Store;

    iput-object p4, p0, Lcom/cloverchat/app/LinkedRows$2$3;->val$tok:Ljava/lang/String;

    iput-object p5, p0, Lcom/cloverchat/app/LinkedRows$2$3;->val$anyOk:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p6, p0, Lcom/cloverchat/app/LinkedRows$2$3;->val$finish:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 311
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$2$3;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/LinkedRows$2$3;->val$s:Lcom/cloverchat/app/Store;

    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$2$3;->val$tok:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/cloverchat/app/LinkedRows;->access$12(Landroid/app/Activity;Lcom/cloverchat/app/Store;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const-string v1, "users"

    .line 312
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_b

    .line 313
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_b

    .line 314
    iget-object v1, p0, Lcom/cloverchat/app/LinkedRows$2$3;->val$anyOk:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v1, 0x0

    .line 315
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "providerUserInfo"

    .line 316
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "email"

    const-string v5, ""

    if-eqz v3, :cond_8

    move-object v9, v5

    move-object v10, v9

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 322
    :goto_1
    :try_start_1
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-lt v6, v11, :cond_1

    move-object v5, v9

    goto :goto_3

    .line 323
    :cond_1
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    const-string v12, "providerId"

    .line 324
    invoke-virtual {v11, v12, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "google.com"

    .line 325
    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    .line 327
    invoke-virtual {v11, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 328
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_2

    .line 329
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 331
    :cond_2
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_3

    move-object v9, v7

    :cond_3
    const/4 v7, 0x1

    goto :goto_2

    :cond_4
    const-string v13, "github.com"

    .line 334
    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7

    const-string v8, "displayName"

    .line 336
    invoke-virtual {v11, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 337
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_5

    const-string v8, "screenName"

    .line 338
    invoke-virtual {v11, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 340
    :cond_5
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_6

    move-object v10, v8

    :cond_6
    const/4 v8, 0x1

    :cond_7
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_8
    move-object v10, v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 346
    :goto_3
    invoke-static {v7}, Lcom/cloverchat/app/LinkedRows;->access$13(Z)V

    .line 347
    invoke-static {v8}, Lcom/cloverchat/app/LinkedRows;->access$14(Z)V

    .line 348
    invoke-static {v2}, Lcom/cloverchat/app/LinkedRows;->access$15(Z)V

    .line 349
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$2$3;->val$act:Landroid/app/Activity;

    if-eqz v7, :cond_9

    const/4 v3, 0x0

    goto :goto_4

    :cond_9
    const/4 v3, 0x1

    :goto_4
    invoke-static {v0, v4, v5, v2, v3}, Lcom/cloverchat/app/LinkedRows;->access$16(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZ)Z

    move-result v0

    .line 350
    iget-object v3, p0, Lcom/cloverchat/app/LinkedRows$2$3;->val$act:Landroid/app/Activity;

    const-string v4, "gh"

    if-eqz v8, :cond_a

    const/4 v2, 0x0

    :cond_a
    invoke-static {v3, v4, v10, v1, v2}, Lcom/cloverchat/app/LinkedRows;->access$16(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZ)Z

    move-result v1

    or-int/2addr v0, v1

    if-eqz v0, :cond_b

    .line 352
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$2$3;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/LinkedRows;->access$11(Landroid/app/Activity;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 357
    :catchall_0
    :cond_b
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$2$3;->val$finish:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
