.class Lcom/cloverchat/app/Accounts$15;
.super Ljava/lang/Object;
.source "Accounts.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Accounts;->confirmRemove(Landroid/app/Activity;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$o:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lorg/json/JSONObject;)V
    .locals 0

    .line 1059
    iput-object p1, p0, Lcom/cloverchat/app/Accounts$15;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/Accounts$15;->val$o:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1061
    sget-object p1, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    iget-object p2, p0, Lcom/cloverchat/app/Accounts$15;->val$act:Landroid/app/Activity;

    invoke-virtual {p1, p2}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object p1

    .line 1062
    iget-object p2, p0, Lcom/cloverchat/app/Accounts$15;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/cloverchat/app/Accounts$15;->val$o:Lorg/json/JSONObject;

    invoke-static {p2, p1, v0}, Lcom/cloverchat/app/Accounts;->access$13(Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;)V

    return-void
.end method
