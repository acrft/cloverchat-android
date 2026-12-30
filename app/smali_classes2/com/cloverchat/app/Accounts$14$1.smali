.class Lcom/cloverchat/app/Accounts$14$1;
.super Ljava/lang/Object;
.source "Accounts.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Accounts$14;->done(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/Accounts$14;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$idx:I

.field private final synthetic val$ok:Z

.field private final synthetic val$uid:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/Accounts$14;ILandroid/app/Activity;Ljava/lang/String;Z)V
    .locals 0

    .line 1034
    iput-object p1, p0, Lcom/cloverchat/app/Accounts$14$1;->this$1:Lcom/cloverchat/app/Accounts$14;

    iput p2, p0, Lcom/cloverchat/app/Accounts$14$1;->val$idx:I

    iput-object p3, p0, Lcom/cloverchat/app/Accounts$14$1;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lcom/cloverchat/app/Accounts$14$1;->val$uid:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/cloverchat/app/Accounts$14$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1037
    :try_start_0
    iget v0, p0, Lcom/cloverchat/app/Accounts$14$1;->val$idx:I

    if-ltz v0, :cond_0

    .line 1038
    iget-object v1, p0, Lcom/cloverchat/app/Accounts$14$1;->val$act:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lcom/cloverchat/app/Accounts;->access$9(Landroid/content/Context;ILorg/json/JSONObject;)V

    .line 1040
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/Accounts$14$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/Accounts$14$1;->val$uid:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/Accounts;->access$12(Landroid/content/Context;Ljava/lang/String;)V

    .line 1041
    invoke-static {}, Lcom/cloverchat/app/Accounts;->access$5()V

    .line 1042
    iget-object v0, p0, Lcom/cloverchat/app/Accounts$14$1;->val$act:Landroid/app/Activity;

    iget-boolean v1, p0, Lcom/cloverchat/app/Accounts$14$1;->val$ok:Z

    if-eqz v1, :cond_1

    const-string v1, "\u0627\u062a\u0634\u0627\u0644 \u0627\u0644\u062d\u0633\u0627\u0628 \u0627\u0644\u062a\u0627\u0646\u064a"

    goto :goto_0

    :cond_1
    const-string v1, "\u0627\u062a\u0634\u0627\u0644 \u0645\u0646 \u0627\u0644\u0645\u0648\u0628\u0627\u064a\u0644\u060c \u0628\u0633 \u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a \u0645\u0645\u0643\u0646 \u062a\u0641\u0636\u0644 \u062a\u0648\u0635\u0644 \u0644\u062d\u062f \u0645\u0627 \u062a\u0633\u062c\u0651\u0644 \u062f\u062e\u0648\u0644 \u0648\u062a\u062e\u0631\u062c \u062a\u0627\u0646\u064a"

    :goto_0
    invoke-static {v0, v1}, Lcom/cloverchat/app/Accounts;->access$7(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
