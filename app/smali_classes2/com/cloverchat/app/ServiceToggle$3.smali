.class Lcom/cloverchat/app/ServiceToggle$3;
.super Ljava/lang/Object;
.source "ServiceToggle.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ServiceToggle;->tick(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$state:Landroid/widget/TextView;

.field private final synthetic val$sw:Landroid/widget/Switch;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/cloverchat/app/ServiceToggle$3;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/ServiceToggle$3;->val$sw:Landroid/widget/Switch;

    iput-object p3, p0, Lcom/cloverchat/app/ServiceToggle$3;->val$state:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 76
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/ServiceToggle$3;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 79
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/ServiceToggle$3;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/ServiceToggle$3;->val$sw:Landroid/widget/Switch;

    iget-object v2, p0, Lcom/cloverchat/app/ServiceToggle$3;->val$state:Landroid/widget/TextView;

    invoke-static {v0, v1, v2}, Lcom/cloverchat/app/ServiceToggle;->access$0(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    :catchall_0
    :try_start_1
    iget-object v0, p0, Lcom/cloverchat/app/ServiceToggle$3;->val$sw:Landroid/widget/Switch;

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, p0, v1, v2}, Landroid/widget/Switch;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method
