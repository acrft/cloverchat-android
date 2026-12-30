.class Lcom/cloverchat/app/AttachSheet$20;
.super Ljava/lang/Object;
.source "AttachSheet.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AttachSheet;->loadStrip()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/AttachSheet;

.field private final synthetic val$u:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/AttachSheet;Landroid/net/Uri;)V
    .locals 0

    .line 1084
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet$20;->this$0:Lcom/cloverchat/app/AttachSheet;

    iput-object p2, p0, Lcom/cloverchat/app/AttachSheet$20;->val$u:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1086
    iget-object p1, p0, Lcom/cloverchat/app/AttachSheet$20;->this$0:Lcom/cloverchat/app/AttachSheet;

    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$20;->val$u:Landroid/net/Uri;

    invoke-static {p1, v0}, Lcom/cloverchat/app/AttachSheet;->access$38(Lcom/cloverchat/app/AttachSheet;Landroid/net/Uri;)V

    .line 1087
    iget-object p1, p0, Lcom/cloverchat/app/AttachSheet$20;->this$0:Lcom/cloverchat/app/AttachSheet;

    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$20;->val$u:Landroid/net/Uri;

    invoke-static {p1, v0}, Lcom/cloverchat/app/AttachSheet;->access$37(Lcom/cloverchat/app/AttachSheet;Landroid/net/Uri;)V

    return-void
.end method
