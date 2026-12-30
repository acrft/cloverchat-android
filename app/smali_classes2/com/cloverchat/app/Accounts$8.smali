.class Lcom/cloverchat/app/Accounts$8;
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

.field private final synthetic val$s:Lcom/cloverchat/app/Store;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/cloverchat/app/Store;)V
    .locals 0

    .line 644
    iput-object p1, p0, Lcom/cloverchat/app/Accounts$8;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/Accounts$8;->val$s:Lcom/cloverchat/app/Store;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 646
    iget-object p1, p0, Lcom/cloverchat/app/Accounts$8;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/cloverchat/app/Accounts$8;->val$s:Lcom/cloverchat/app/Store;

    invoke-static {p1, v0}, Lcom/cloverchat/app/Accounts;->access$4(Landroid/app/Activity;Lcom/cloverchat/app/Store;)V

    return-void
.end method
