.class Lcom/cloverchat/app/LinkedRows$7;
.super Ljava/lang/Object;
.source "LinkedRows.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LinkedRows;->runPhone(Landroid/app/Activity;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$label:Landroid/widget/TextView;

.field private final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0

    .line 795
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$7;->val$token:Ljava/lang/String;

    iput-object p2, p0, Lcom/cloverchat/app/LinkedRows$7;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/cloverchat/app/LinkedRows$7;->val$label:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x0

    .line 799
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "idToken"

    .line 800
    iget-object v3, p0, Lcom/cloverchat/app/LinkedRows$7;->val$token:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 801
    sget-object v2, Lcom/cloverchat/app/Worker;->INSTANCE:Lcom/cloverchat/app/Worker;

    const-string v3, "/phone/unlink"

    invoke-virtual {v2, v3, v1}, Lcom/cloverchat/app/Worker;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    .line 807
    :catchall_0
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/cloverchat/app/LinkedRows$7;->val$act:Landroid/app/Activity;

    new-instance v2, Lcom/cloverchat/app/LinkedRows$7$1;

    iget-object v3, p0, Lcom/cloverchat/app/LinkedRows$7;->val$label:Landroid/widget/TextView;

    invoke-direct {v2, p0, v0, v3, v1}, Lcom/cloverchat/app/LinkedRows$7$1;-><init>(Lcom/cloverchat/app/LinkedRows$7;ZLandroid/widget/TextView;Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method
