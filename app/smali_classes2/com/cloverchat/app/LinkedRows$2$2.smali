.class Lcom/cloverchat/app/LinkedRows$2$2;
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


# direct methods
.method constructor <init>(Lcom/cloverchat/app/LinkedRows$2;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0

    .line 286
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$2$2;->this$1:Lcom/cloverchat/app/LinkedRows$2;

    iput-object p2, p0, Lcom/cloverchat/app/LinkedRows$2$2;->val$tok:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/LinkedRows$2$2;->val$anyOk:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p4, p0, Lcom/cloverchat/app/LinkedRows$2$2;->val$act:Landroid/app/Activity;

    iput-object p5, p0, Lcom/cloverchat/app/LinkedRows$2$2;->val$finish:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 289
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "idToken"

    .line 290
    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$2$2;->val$tok:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 291
    sget-object v1, Lcom/cloverchat/app/Worker;->INSTANCE:Lcom/cloverchat/app/Worker;

    const-string v2, "/phone/me"

    invoke-virtual {v1, v2, v0}, Lcom/cloverchat/app/Worker;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 293
    iget-object v1, p0, Lcom/cloverchat/app/LinkedRows$2$2;->val$anyOk:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const-string v1, "phone"

    const-string v3, ""

    .line 294
    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 295
    invoke-static {v2}, Lcom/cloverchat/app/LinkedRows;->access$8(Z)V

    .line 296
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {v2}, Lcom/cloverchat/app/LinkedRows;->access$9(Z)V

    .line 297
    iget-object v1, p0, Lcom/cloverchat/app/LinkedRows$2$2;->val$act:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/cloverchat/app/LinkedRows;->access$10(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 298
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$2$2;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/LinkedRows;->access$11(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 303
    :catchall_0
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$2$2;->val$finish:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
