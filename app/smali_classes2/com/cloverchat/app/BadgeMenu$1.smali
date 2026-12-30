.class Lcom/cloverchat/app/BadgeMenu$1;
.super Ljava/lang/Object;
.source "BadgeMenu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/BadgeMenu;->sheet(Landroid/app/Activity;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$d:Landroid/app/Dialog;

.field private final synthetic val$request:I


# direct methods
.method constructor <init>(Landroid/app/Dialog;Landroid/app/Activity;I)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcom/cloverchat/app/BadgeMenu$1;->val$d:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/cloverchat/app/BadgeMenu$1;->val$act:Landroid/app/Activity;

    iput p3, p0, Lcom/cloverchat/app/BadgeMenu$1;->val$request:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 153
    iget-object p1, p0, Lcom/cloverchat/app/BadgeMenu$1;->val$d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 155
    :try_start_0
    iget-object p1, p0, Lcom/cloverchat/app/BadgeMenu$1;->val$act:Landroid/app/Activity;

    iget v0, p0, Lcom/cloverchat/app/BadgeMenu$1;->val$request:I

    invoke-static {p1, v0}, Lcom/cloverchat/app/AttachSheet;->shoot(Landroid/app/Activity;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
