.class Lcom/cloverchat/app/Accounts$13;
.super Ljava/lang/Object;
.source "Accounts.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Accounts;->swap(Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$cur:Lorg/json/JSONObject;

.field private final synthetic val$from:I

.field private final synthetic val$s:Lcom/cloverchat/app/Store;

.field private final synthetic val$target:Lorg/json/JSONObject;

.field private final synthetic val$to:I


# direct methods
.method constructor <init>(Lorg/json/JSONObject;Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;II)V
    .locals 0

    .line 980
    iput-object p1, p0, Lcom/cloverchat/app/Accounts$13;->val$target:Lorg/json/JSONObject;

    iput-object p2, p0, Lcom/cloverchat/app/Accounts$13;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/cloverchat/app/Accounts$13;->val$s:Lcom/cloverchat/app/Store;

    iput-object p4, p0, Lcom/cloverchat/app/Accounts$13;->val$cur:Lorg/json/JSONObject;

    iput p5, p0, Lcom/cloverchat/app/Accounts$13;->val$from:I

    iput p6, p0, Lcom/cloverchat/app/Accounts$13;->val$to:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 984
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Fb;->INSTANCE:Lcom/cloverchat/app/Fb;

    iget-object v1, p0, Lcom/cloverchat/app/Accounts$13;->val$target:Lorg/json/JSONObject;

    const-string v2, "refreshToken"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cloverchat/app/Fb;->refresh(Ljava/lang/String;)Lcom/cloverchat/app/Fb$Sess;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    :goto_0
    move-object v3, v0

    .line 989
    iget-object v0, p0, Lcom/cloverchat/app/Accounts$13;->val$act:Landroid/app/Activity;

    new-instance v10, Lcom/cloverchat/app/Accounts$13$1;

    iget-object v5, p0, Lcom/cloverchat/app/Accounts$13;->val$s:Lcom/cloverchat/app/Store;

    iget-object v6, p0, Lcom/cloverchat/app/Accounts$13;->val$target:Lorg/json/JSONObject;

    iget-object v7, p0, Lcom/cloverchat/app/Accounts$13;->val$cur:Lorg/json/JSONObject;

    iget v8, p0, Lcom/cloverchat/app/Accounts$13;->val$from:I

    iget v9, p0, Lcom/cloverchat/app/Accounts$13;->val$to:I

    move-object v1, v10

    move-object v2, p0

    move-object v4, v0

    invoke-direct/range {v1 .. v9}, Lcom/cloverchat/app/Accounts$13$1;-><init>(Lcom/cloverchat/app/Accounts$13;Lcom/cloverchat/app/Fb$Sess;Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;Lorg/json/JSONObject;II)V

    invoke-virtual {v0, v10}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
