.class Lcom/cloverchat/app/Accounts$14;
.super Ljava/lang/Object;
.source "Accounts.java"

# interfaces
.implements Lcom/cloverchat/app/Accounts$TokenDone;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Accounts;->remove(Landroid/app/Activity;Lcom/cloverchat/app/Store;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$idx:I

.field private final synthetic val$uid:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;ILjava/lang/String;)V
    .locals 0

    .line 1031
    iput-object p1, p0, Lcom/cloverchat/app/Accounts$14;->val$act:Landroid/app/Activity;

    iput p2, p0, Lcom/cloverchat/app/Accounts$14;->val$idx:I

    iput-object p3, p0, Lcom/cloverchat/app/Accounts$14;->val$uid:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Z)V
    .locals 8

    .line 1034
    :try_start_0
    iget-object v6, p0, Lcom/cloverchat/app/Accounts$14;->val$act:Landroid/app/Activity;

    new-instance v7, Lcom/cloverchat/app/Accounts$14$1;

    iget v2, p0, Lcom/cloverchat/app/Accounts$14;->val$idx:I

    iget-object v4, p0, Lcom/cloverchat/app/Accounts$14;->val$uid:Ljava/lang/String;

    move-object v0, v7

    move-object v1, p0

    move-object v3, v6

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/cloverchat/app/Accounts$14$1;-><init>(Lcom/cloverchat/app/Accounts$14;ILandroid/app/Activity;Ljava/lang/String;Z)V

    invoke-virtual {v6, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
