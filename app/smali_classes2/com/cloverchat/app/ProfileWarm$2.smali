.class Lcom/cloverchat/app/ProfileWarm$2;
.super Ljava/lang/Object;
.source "ProfileWarm.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfileWarm;->warmOutbox(Landroid/content/Context;Ljava/lang/String;)V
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

    .line 81
    iput-object p1, p0, Lcom/cloverchat/app/ProfileWarm$2;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/cloverchat/app/ProfileWarm$2;->val$uid:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 84
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Outbox;->INSTANCE:Lcom/cloverchat/app/Outbox;

    iget-object v1, p0, Lcom/cloverchat/app/ProfileWarm$2;->val$app:Landroid/content/Context;

    iget-object v2, p0, Lcom/cloverchat/app/ProfileWarm$2;->val$uid:Ljava/lang/String;

    const-string v3, ""

    invoke-virtual {v0, v1, v2, v3}, Lcom/cloverchat/app/Outbox;->items(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
