.class Lcom/cloverchat/app/Accounts$13$1;
.super Ljava/lang/Object;
.source "Accounts.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Accounts$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/Accounts$13;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$cur:Lorg/json/JSONObject;

.field private final synthetic val$from:I

.field private final synthetic val$s:Lcom/cloverchat/app/Store;

.field private final synthetic val$target:Lorg/json/JSONObject;

.field private final synthetic val$to:I

.field private final synthetic val$use:Lcom/cloverchat/app/Fb$Sess;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/Accounts$13;Lcom/cloverchat/app/Fb$Sess;Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;Lorg/json/JSONObject;II)V
    .locals 0

    .line 989
    iput-object p1, p0, Lcom/cloverchat/app/Accounts$13$1;->this$1:Lcom/cloverchat/app/Accounts$13;

    iput-object p2, p0, Lcom/cloverchat/app/Accounts$13$1;->val$use:Lcom/cloverchat/app/Fb$Sess;

    iput-object p3, p0, Lcom/cloverchat/app/Accounts$13$1;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lcom/cloverchat/app/Accounts$13$1;->val$s:Lcom/cloverchat/app/Store;

    iput-object p5, p0, Lcom/cloverchat/app/Accounts$13$1;->val$target:Lorg/json/JSONObject;

    iput-object p6, p0, Lcom/cloverchat/app/Accounts$13$1;->val$cur:Lorg/json/JSONObject;

    iput p7, p0, Lcom/cloverchat/app/Accounts$13$1;->val$from:I

    iput p8, p0, Lcom/cloverchat/app/Accounts$13$1;->val$to:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v0, ""

    const-string v1, "uid"

    .line 992
    :try_start_0
    iget-object v2, p0, Lcom/cloverchat/app/Accounts$13$1;->val$use:Lcom/cloverchat/app/Fb$Sess;

    if-nez v2, :cond_0

    .line 993
    iget-object v0, p0, Lcom/cloverchat/app/Accounts$13$1;->val$act:Landroid/app/Activity;

    const-string v1, "\u0627\u0644\u062d\u0633\u0627\u0628 \u062f\u0647 \u0645\u062d\u062a\u0627\u062c \u062a\u0633\u062c\u064a\u0644 \u062f\u062e\u0648\u0644 \u062a\u0627\u0646\u064a"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Accounts;->access$7(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 997
    :cond_0
    invoke-static {}, Lcom/cloverchat/app/Switching;->start()V

    .line 1000
    invoke-static {}, Lcom/cloverchat/app/Rows;->clearMem()V

    .line 1001
    iget-object v2, p0, Lcom/cloverchat/app/Accounts$13$1;->val$s:Lcom/cloverchat/app/Store;

    iget-object v3, p0, Lcom/cloverchat/app/Accounts$13$1;->val$use:Lcom/cloverchat/app/Fb$Sess;

    invoke-virtual {v2, v3}, Lcom/cloverchat/app/Store;->save(Lcom/cloverchat/app/Fb$Sess;)V

    .line 1003
    iget-object v2, p0, Lcom/cloverchat/app/Accounts$13$1;->val$act:Landroid/app/Activity;

    iget-object v3, p0, Lcom/cloverchat/app/Accounts$13$1;->val$target:Lorg/json/JSONObject;

    invoke-virtual {v3, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/cloverchat/app/Rows;->preload(Landroid/content/Context;Ljava/lang/String;)V

    .line 1004
    iget-object v2, p0, Lcom/cloverchat/app/Accounts$13$1;->val$act:Landroid/app/Activity;

    invoke-static {v2}, Lcom/cloverchat/app/Accounts;->access$8(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "active"

    iget-object v4, p0, Lcom/cloverchat/app/Accounts$13$1;->val$target:Lorg/json/JSONObject;

    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1005
    iget-object v2, p0, Lcom/cloverchat/app/Accounts$13$1;->val$act:Landroid/app/Activity;

    iget-object v3, p0, Lcom/cloverchat/app/Accounts$13$1;->val$cur:Lorg/json/JSONObject;

    invoke-virtual {v3, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/cloverchat/app/Accounts$13$1;->val$target:Lorg/json/JSONObject;

    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/cloverchat/app/Accounts;->moveState(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 1006
    iget-object v2, p0, Lcom/cloverchat/app/Accounts$13$1;->val$act:Landroid/app/Activity;

    iget v3, p0, Lcom/cloverchat/app/Accounts$13$1;->val$from:I

    iget-object v4, p0, Lcom/cloverchat/app/Accounts$13$1;->val$cur:Lorg/json/JSONObject;

    invoke-static {v2, v3, v4}, Lcom/cloverchat/app/Accounts;->access$9(Landroid/content/Context;ILorg/json/JSONObject;)V

    .line 1007
    iget-object v2, p0, Lcom/cloverchat/app/Accounts$13$1;->val$act:Landroid/app/Activity;

    iget v3, p0, Lcom/cloverchat/app/Accounts$13$1;->val$to:I

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lcom/cloverchat/app/Accounts;->access$9(Landroid/content/Context;ILorg/json/JSONObject;)V

    .line 1008
    iget-object v2, p0, Lcom/cloverchat/app/Accounts$13$1;->val$act:Landroid/app/Activity;

    iget-object v3, p0, Lcom/cloverchat/app/Accounts$13$1;->val$target:Lorg/json/JSONObject;

    invoke-virtual {v3, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/cloverchat/app/Accounts$13$1;->val$use:Lcom/cloverchat/app/Fb$Sess;

    invoke-virtual {v1}, Lcom/cloverchat/app/Fb$Sess;->getIdToken()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/cloverchat/app/Accounts;->access$10(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 1009
    invoke-static {}, Lcom/cloverchat/app/Accounts;->access$5()V

    .line 1010
    iget-object v0, p0, Lcom/cloverchat/app/Accounts$13$1;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/Accounts;->access$11(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
