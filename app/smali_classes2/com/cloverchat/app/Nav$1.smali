.class Lcom/cloverchat/app/Nav$1;
.super Ljava/lang/Object;
.source "Nav.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Nav;->wire(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Class;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$target:Ljava/lang/Class;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Class;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lcom/cloverchat/app/Nav$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/Nav$1;->val$target:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 152
    :try_start_0
    iget-object p1, p0, Lcom/cloverchat/app/Nav$1;->val$a:Landroid/app/Activity;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    iget-object v0, p0, Lcom/cloverchat/app/Nav$1;->val$target:Ljava/lang/Class;

    if-ne p1, v0, :cond_0

    return-void

    .line 155
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/cloverchat/app/Nav$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/Nav$1;->val$target:Ljava/lang/Class;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x20020000

    .line 158
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 159
    iget-object v0, p0, Lcom/cloverchat/app/Nav$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
