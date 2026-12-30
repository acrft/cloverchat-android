.class Lcom/cloverchat/app/Accounts$10;
.super Ljava/lang/Object;
.source "Accounts.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Accounts;->accountRow(Landroid/app/Activity;Lorg/json/JSONObject;ZLandroid/view/View$OnClickListener;)Landroid/view/View;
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

    .line 759
    iput-object p1, p0, Lcom/cloverchat/app/Accounts$10;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/Accounts$10;->val$o:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 761
    iget-object p1, p0, Lcom/cloverchat/app/Accounts$10;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/cloverchat/app/Accounts$10;->val$o:Lorg/json/JSONObject;

    invoke-static {p1, v0}, Lcom/cloverchat/app/Accounts;->access$6(Landroid/app/Activity;Lorg/json/JSONObject;)V

    const/4 p1, 0x1

    return p1
.end method
