.class Lcom/cloverchat/app/Accounts$7;
.super Ljava/lang/Object;
.source "Accounts.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Accounts;->choose(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$rowJson:Lorg/json/JSONObject;

.field private final synthetic val$s:Lcom/cloverchat/app/Store;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;)V
    .locals 0

    .line 631
    iput-object p1, p0, Lcom/cloverchat/app/Accounts$7;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/Accounts$7;->val$s:Lcom/cloverchat/app/Store;

    iput-object p3, p0, Lcom/cloverchat/app/Accounts$7;->val$rowJson:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 633
    iget-object p1, p0, Lcom/cloverchat/app/Accounts$7;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/cloverchat/app/Accounts$7;->val$s:Lcom/cloverchat/app/Store;

    iget-object v1, p0, Lcom/cloverchat/app/Accounts$7;->val$rowJson:Lorg/json/JSONObject;

    invoke-static {p1, v0, v1}, Lcom/cloverchat/app/Accounts;->access$3(Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;)V

    return-void
.end method
