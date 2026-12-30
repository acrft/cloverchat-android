.class Lcom/cloverchat/app/LinkedRows$10;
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
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$boxRef:Landroid/widget/LinearLayout;

.field private final synthetic val$labelRef:Landroid/widget/TextView;

.field private final synthetic val$prov:Ljava/lang/String;

.field private final synthetic val$provName:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0

    .line 1106
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$10;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/LinkedRows$10;->val$prov:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/LinkedRows$10;->val$provName:Ljava/lang/String;

    iput-object p4, p0, Lcom/cloverchat/app/LinkedRows$10;->val$boxRef:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lcom/cloverchat/app/LinkedRows$10;->val$labelRef:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1108
    iget-object p1, p0, Lcom/cloverchat/app/LinkedRows$10;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$10;->val$prov:Ljava/lang/String;

    iget-object v1, p0, Lcom/cloverchat/app/LinkedRows$10;->val$provName:Ljava/lang/String;

    iget-object v2, p0, Lcom/cloverchat/app/LinkedRows$10;->val$boxRef:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/cloverchat/app/LinkedRows$10;->val$labelRef:Landroid/widget/TextView;

    invoke-static {p1, v0, v1, v2, v3}, Lcom/cloverchat/app/LinkedRows;->access$28(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    return-void
.end method
