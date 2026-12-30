.class Lcom/cloverchat/app/AttachSheet$8;
.super Ljava/lang/Object;
.source "AttachSheet.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AttachSheet;->iconButton(Ljava/lang/String;I)Landroid/view/View;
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

    .line 624
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet$8;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 626
    iget-object p1, p0, Lcom/cloverchat/app/AttachSheet$8;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-virtual {p1}, Lcom/cloverchat/app/AttachSheet;->dismiss()V

    return-void
.end method
