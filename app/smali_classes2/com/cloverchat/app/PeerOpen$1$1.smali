.class Lcom/cloverchat/app/PeerOpen$1$1;
.super Ljava/lang/Object;
.source "PeerOpen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/PeerOpen$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/PeerOpen$1;

.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$fPhoto:Ljava/lang/String;

.field private final synthetic val$name:Ljava/lang/String;

.field private final synthetic val$resolved:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/PeerOpen$1;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/cloverchat/app/PeerOpen$1$1;->this$1:Lcom/cloverchat/app/PeerOpen$1;

    iput-object p2, p0, Lcom/cloverchat/app/PeerOpen$1$1;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/cloverchat/app/PeerOpen$1$1;->val$resolved:Ljava/lang/String;

    iput-object p4, p0, Lcom/cloverchat/app/PeerOpen$1$1;->val$name:Ljava/lang/String;

    iput-object p5, p0, Lcom/cloverchat/app/PeerOpen$1$1;->val$fPhoto:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 52
    iget-object v0, p0, Lcom/cloverchat/app/PeerOpen$1$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/PeerOpen$1$1;->val$resolved:Ljava/lang/String;

    iget-object v2, p0, Lcom/cloverchat/app/PeerOpen$1$1;->val$name:Ljava/lang/String;

    iget-object v3, p0, Lcom/cloverchat/app/PeerOpen$1$1;->val$fPhoto:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/cloverchat/app/PeerOpen;->go(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
