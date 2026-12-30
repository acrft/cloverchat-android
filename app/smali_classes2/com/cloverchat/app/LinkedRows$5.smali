.class Lcom/cloverchat/app/LinkedRows$5;
.super Ljava/lang/Object;
.source "LinkedRows.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LinkedRows;->unlink(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$box:Landroid/widget/LinearLayout;

.field private final synthetic val$label:Landroid/widget/TextView;

.field private final synthetic val$name:Ljava/lang/String;

.field private final synthetic val$provider:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0

    .line 762
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$5;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/LinkedRows$5;->val$provider:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/LinkedRows$5;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lcom/cloverchat/app/LinkedRows$5;->val$box:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lcom/cloverchat/app/LinkedRows$5;->val$label:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 764
    iget-object p1, p0, Lcom/cloverchat/app/LinkedRows$5;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/cloverchat/app/LinkedRows$5;->val$provider:Ljava/lang/String;

    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$5;->val$name:Ljava/lang/String;

    iget-object v1, p0, Lcom/cloverchat/app/LinkedRows$5;->val$box:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$5;->val$label:Landroid/widget/TextView;

    invoke-static {p1, p2, v0, v1, v2}, Lcom/cloverchat/app/LinkedRows;->access$25(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    return-void
.end method
