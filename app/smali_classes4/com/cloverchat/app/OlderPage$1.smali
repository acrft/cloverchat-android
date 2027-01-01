.class Lcom/cloverchat/app/OlderPage$1;
.super Ljava/lang/Object;
.source "OlderPage.java"

# interfaces
.implements Landroid/view/View$OnScrollChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/OlderPage;->attach(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$busy:[Z

.field private final synthetic val$done:[Z

.field private final synthetic val$msgs:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>([Z[ZLandroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/cloverchat/app/OlderPage$1;->val$busy:[Z

    iput-object p2, p0, Lcom/cloverchat/app/OlderPage$1;->val$done:[Z

    iput-object p3, p0, Lcom/cloverchat/app/OlderPage$1;->val$a:Landroid/app/Activity;

    iput-object p4, p0, Lcom/cloverchat/app/OlderPage$1;->val$msgs:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollChange(Landroid/view/View;IIII)V
    .locals 0

    if-gtz p3, :cond_1

    .line 47
    iget-object p1, p0, Lcom/cloverchat/app/OlderPage$1;->val$busy:[Z

    const/4 p2, 0x0

    aget-boolean p3, p1, p2

    if-nez p3, :cond_1

    iget-object p3, p0, Lcom/cloverchat/app/OlderPage$1;->val$done:[Z

    aget-boolean p4, p3, p2

    if-eqz p4, :cond_0

    goto :goto_0

    :cond_0
    const/4 p4, 0x1

    .line 48
    aput-boolean p4, p1, p2

    .line 49
    iget-object p2, p0, Lcom/cloverchat/app/OlderPage$1;->val$a:Landroid/app/Activity;

    iget-object p4, p0, Lcom/cloverchat/app/OlderPage$1;->val$msgs:Landroid/view/ViewGroup;

    invoke-static {p2, p4, p1, p3}, Lcom/cloverchat/app/OlderPage;->access$0(Landroid/app/Activity;Landroid/view/ViewGroup;[Z[Z)V

    :cond_1
    :goto_0
    return-void
.end method
