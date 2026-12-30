.class Lcom/cloverchat/app/ProfileFace$1;
.super Ljava/lang/Object;
.source "ProfileFace.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfileFace;->apply(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$close:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/app/Activity;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/cloverchat/app/ProfileFace$1;->val$close:Landroid/view/View;

    iput-object p2, p0, Lcom/cloverchat/app/ProfileFace$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 92
    iget-object p1, p0, Lcom/cloverchat/app/ProfileFace$1;->val$close:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 93
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    goto :goto_0

    .line 95
    :cond_0
    iget-object p1, p0, Lcom/cloverchat/app/ProfileFace$1;->val$a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :goto_0
    return-void
.end method
