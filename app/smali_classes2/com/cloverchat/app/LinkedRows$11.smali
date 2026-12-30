.class Lcom/cloverchat/app/LinkedRows$11;
.super Ljava/lang/Object;
.source "LinkedRows.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LinkedRows;->decorate(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$box:Landroid/widget/LinearLayout;

.field private final synthetic val$name:Landroid/widget/TextView;

.field private final synthetic val$phone:Ljava/lang/String;

.field private final synthetic val$tgAct:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0

    .line 1119
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$11;->val$tgAct:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/LinkedRows$11;->val$phone:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/LinkedRows$11;->val$box:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/cloverchat/app/LinkedRows$11;->val$name:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1121
    iget-object p1, p0, Lcom/cloverchat/app/LinkedRows$11;->val$tgAct:Landroid/app/Activity;

    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$11;->val$phone:Ljava/lang/String;

    iget-object v1, p0, Lcom/cloverchat/app/LinkedRows$11;->val$box:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$11;->val$name:Landroid/widget/TextView;

    invoke-static {p1, v0, v1, v2}, Lcom/cloverchat/app/LinkedRows;->access$29(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    return-void
.end method
