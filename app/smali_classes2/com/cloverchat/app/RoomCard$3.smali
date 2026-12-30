.class Lcom/cloverchat/app/RoomCard$3;
.super Ljava/lang/Object;
.source "RoomCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/RoomCard;->open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$ask:Z

.field private final synthetic val$d:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Dialog;ZLandroid/app/Activity;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/cloverchat/app/RoomCard$3;->val$d:Landroid/app/Dialog;

    iput-boolean p2, p0, Lcom/cloverchat/app/RoomCard$3;->val$ask:Z

    iput-object p3, p0, Lcom/cloverchat/app/RoomCard$3;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 123
    iget-object p1, p0, Lcom/cloverchat/app/RoomCard$3;->val$d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 124
    iget-boolean p1, p0, Lcom/cloverchat/app/RoomCard$3;->val$ask:Z

    if-eqz p1, :cond_0

    .line 125
    iget-object p1, p0, Lcom/cloverchat/app/RoomCard$3;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/cloverchat/app/RoomCard;->access$0(Landroid/app/Activity;)V

    goto :goto_0

    .line 127
    :cond_0
    iget-object p1, p0, Lcom/cloverchat/app/RoomCard$3;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/cloverchat/app/RoomCard;->access$1(Landroid/app/Activity;)V

    :goto_0
    return-void
.end method
