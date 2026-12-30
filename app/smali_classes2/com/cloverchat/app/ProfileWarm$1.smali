.class Lcom/cloverchat/app/ProfileWarm$1;
.super Ljava/lang/Object;
.source "ProfileWarm.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfileWarm;->load(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$app:Landroid/content/Context;

.field private final synthetic val$uid:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/cloverchat/app/ProfileWarm$1;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/cloverchat/app/ProfileWarm$1;->val$uid:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v0, 0x0

    .line 38
    :try_start_0
    sget-object v1, Lcom/cloverchat/app/Cache;->INSTANCE:Lcom/cloverchat/app/Cache;

    iget-object v2, p0, Lcom/cloverchat/app/ProfileWarm$1;->val$app:Landroid/content/Context;

    iget-object v3, p0, Lcom/cloverchat/app/ProfileWarm$1;->val$uid:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/cloverchat/app/Cache;->loadProfiles(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    .line 51
    invoke-static {v0}, Lcom/cloverchat/app/ProfileWarm;->access$0(Z)V

    return-void

    .line 42
    :cond_0
    :try_start_1
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catchall_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 44
    :try_start_2
    check-cast v2, Ljava/util/Map$Entry;

    .line 45
    sget-object v3, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    invoke-virtual {v3, v4, v2}, Lcom/cloverchat/app/Users;->put(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 51
    :catchall_1
    :goto_1
    invoke-static {v0}, Lcom/cloverchat/app/ProfileWarm;->access$0(Z)V

    return-void
.end method
