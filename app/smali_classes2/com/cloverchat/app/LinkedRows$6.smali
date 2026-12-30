.class Lcom/cloverchat/app/LinkedRows$6;
.super Ljava/lang/Object;
.source "LinkedRows.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LinkedRows;->unlinkPhone(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$label:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0

    .line 779
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$6;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/LinkedRows$6;->val$label:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 781
    iget-object p1, p0, Lcom/cloverchat/app/LinkedRows$6;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/cloverchat/app/LinkedRows$6;->val$label:Landroid/widget/TextView;

    invoke-static {p1, p2}, Lcom/cloverchat/app/LinkedRows;->access$26(Landroid/app/Activity;Landroid/widget/TextView;)V

    return-void
.end method
