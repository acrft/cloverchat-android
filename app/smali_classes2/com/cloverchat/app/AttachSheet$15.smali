.class Lcom/cloverchat/app/AttachSheet$15;
.super Ljava/lang/Object;
.source "AttachSheet.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AttachSheet;->waitPermission()V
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

    .line 901
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 903
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$14(Lcom/cloverchat/app/AttachSheet;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$19(Lcom/cloverchat/app/AttachSheet;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 906
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$20(Lcom/cloverchat/app/AttachSheet;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 907
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$21(Lcom/cloverchat/app/AttachSheet;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 908
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$13(Lcom/cloverchat/app/AttachSheet;)V

    .line 910
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$22(Lcom/cloverchat/app/AttachSheet;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 911
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$18(Lcom/cloverchat/app/AttachSheet;)V

    .line 913
    :cond_2
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$20(Lcom/cloverchat/app/AttachSheet;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$22(Lcom/cloverchat/app/AttachSheet;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    .line 916
    :cond_3
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$23(Lcom/cloverchat/app/AttachSheet;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/cloverchat/app/AttachSheet;->access$24(Lcom/cloverchat/app/AttachSheet;I)V

    .line 917
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$23(Lcom/cloverchat/app/AttachSheet;)I

    move-result v0

    const/16 v1, 0xa

    if-ge v0, v1, :cond_4

    .line 918
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$25(Lcom/cloverchat/app/AttachSheet;)V

    goto :goto_0

    .line 919
    :cond_4
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$20(Lcom/cloverchat/app/AttachSheet;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 920
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$15;->this$0:Lcom/cloverchat/app/AttachSheet;

    const-string v1, "no permission"

    invoke-static {v0, v1}, Lcom/cloverchat/app/AttachSheet;->access$26(Lcom/cloverchat/app/AttachSheet;Ljava/lang/String;)V

    :cond_5
    :goto_0
    return-void
.end method
