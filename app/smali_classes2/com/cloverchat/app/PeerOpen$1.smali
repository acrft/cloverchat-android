.class Lcom/cloverchat/app/PeerOpen$1;
.super Ljava/lang/Object;
.source "PeerOpen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/PeerOpen;->open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$fHandle:Ljava/lang/String;

.field private final synthetic val$fPhoto:Ljava/lang/String;

.field private final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/cloverchat/app/PeerOpen$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/PeerOpen$1;->val$fHandle:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/PeerOpen$1;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lcom/cloverchat/app/PeerOpen$1;->val$fPhoto:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 48
    iget-object v0, p0, Lcom/cloverchat/app/PeerOpen$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/PeerOpen$1;->val$fHandle:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/PeerOpen;->lookup(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 50
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/PeerOpen$1;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/cloverchat/app/PeerOpen$1$1;

    iget-object v6, p0, Lcom/cloverchat/app/PeerOpen$1;->val$name:Ljava/lang/String;

    iget-object v7, p0, Lcom/cloverchat/app/PeerOpen$1;->val$fPhoto:Ljava/lang/String;

    move-object v2, v1

    move-object v3, p0

    move-object v4, v0

    invoke-direct/range {v2 .. v7}, Lcom/cloverchat/app/PeerOpen$1$1;-><init>(Lcom/cloverchat/app/PeerOpen$1;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
