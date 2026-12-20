.class Lcom/alamchat/app/Accounts$6;
.super Ljava/lang/Object;
.source "Accounts.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alamchat/app/Accounts;->wire(Lcom/alamchat/app/ProfileActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Lcom/alamchat/app/ProfileActivity;


# direct methods
.method constructor <init>(Lcom/alamchat/app/ProfileActivity;)V
    .locals 0

    .line 478
    iput-object p1, p0, Lcom/alamchat/app/Accounts$6;->val$act:Lcom/alamchat/app/ProfileActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 480
    iget-object p1, p0, Lcom/alamchat/app/Accounts$6;->val$act:Lcom/alamchat/app/ProfileActivity;

    invoke-static {p1}, Lcom/alamchat/app/Accounts;->choose(Landroid/app/Activity;)V

    return-void
.end method
