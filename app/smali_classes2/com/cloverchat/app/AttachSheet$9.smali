.class Lcom/cloverchat/app/AttachSheet$9;
.super Ljava/lang/Object;
.source "AttachSheet.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AttachSheet;->switchButton()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/AttachSheet;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/AttachSheet;)V
    .locals 0

    .line 638
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet$9;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 640
    iget-object p1, p0, Lcom/cloverchat/app/AttachSheet$9;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {p1}, Lcom/cloverchat/app/AttachSheet;->access$11(Lcom/cloverchat/app/AttachSheet;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcom/cloverchat/app/AttachSheet;->access$12(Lcom/cloverchat/app/AttachSheet;Z)V

    .line 641
    iget-object p1, p0, Lcom/cloverchat/app/AttachSheet$9;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {p1}, Lcom/cloverchat/app/AttachSheet;->access$13(Lcom/cloverchat/app/AttachSheet;)V

    return-void
.end method
