.class Lcom/cloverchat/app/AiCache$1;
.super Ljava/lang/Object;
.source "AiCache.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AiCache;->saveBubble(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$app:Landroid/content/Context;

.field private final synthetic val$entry:Lorg/json/JSONObject;

.field private final synthetic val$key:Ljava/lang/String;

.field private final synthetic val$uid:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 5

    .line 59
    iput-object p1, p0, Lcom/cloverchat/app/AiCache$1;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/cloverchat/app/AiCache$1;->val$uid:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/AiCache$1;->val$key:Ljava/lang/String;

    iput-object p4, p0, Lcom/cloverchat/app/AiCache$1;->val$entry:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 62
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Cache;->INSTANCE:Lcom/cloverchat/app/Cache;

    iget-object v1, p0, Lcom/cloverchat/app/AiCache$1;->val$app:Landroid/content/Context;

    iget-object v2, p0, Lcom/cloverchat/app/AiCache$1;->val$uid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/cloverchat/app/Cache;->loadAi(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_11

    .line 63
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 64
    :cond_11
    iget-object v1, p0, Lcom/cloverchat/app/AiCache$1;->val$key:Ljava/lang/String;

    iget-object v2, p0, Lcom/cloverchat/app/AiCache$1;->val$entry:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 65
    sget-object v1, Lcom/cloverchat/app/Cache;->INSTANCE:Lcom/cloverchat/app/Cache;

    iget-object v2, p0, Lcom/cloverchat/app/AiCache$1;->val$app:Landroid/content/Context;

    iget-object v3, p0, Lcom/cloverchat/app/AiCache$1;->val$uid:Ljava/lang/String;

    invoke-static {v0}, Lcom/cloverchat/app/AiCache;->cap(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v2, v3, v0}, Lcom/cloverchat/app/Cache;->saveAi(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_25

    :catchall_25
    return-void
.end method
