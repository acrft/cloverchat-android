.class Lcom/cloverchat/app/NotifRow$1;
.super Ljava/lang/Object;
.source "NotifRow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/NotifRow;->bind(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/cloverchat/app/NotifRow$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 34
    iget-object p1, p0, Lcom/cloverchat/app/NotifRow$1;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/cloverchat/app/NotifRow;->open(Landroid/app/Activity;)V

    return-void
.end method
