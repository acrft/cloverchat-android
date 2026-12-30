.class Lcom/cloverchat/app/ProfileFace$3;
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


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lcom/cloverchat/app/ProfileFace$3;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 189
    :try_start_0
    iget-object p1, p0, Lcom/cloverchat/app/ProfileFace$3;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/cloverchat/app/BadgeMenu;->open(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
