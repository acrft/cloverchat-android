.class Lcom/cloverchat/app/ProfileFace$4;
.super Ljava/lang/Object;
.source "ProfileFace.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field private final synthetic val$fBio:Landroid/view/View;

.field private final synthetic val$fName:Landroid/view/View;

.field private final synthetic val$fUser:Landroid/view/View;

.field private final synthetic val$screen:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/app/Activity;)V
    .locals 0

    .line 217
    iput-object p1, p0, Lcom/cloverchat/app/ProfileFace$4;->val$fName:Landroid/view/View;

    iput-object p2, p0, Lcom/cloverchat/app/ProfileFace$4;->val$fBio:Landroid/view/View;

    iput-object p3, p0, Lcom/cloverchat/app/ProfileFace$4;->val$fUser:Landroid/view/View;

    iput-object p4, p0, Lcom/cloverchat/app/ProfileFace$4;->val$screen:Landroid/widget/FrameLayout;

    iput-object p5, p0, Lcom/cloverchat/app/ProfileFace$4;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 220
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/ProfileFace$4;->val$fName:Landroid/view/View;

    instance-of v1, v0, Landroid/widget/EditText;

    if-eqz v1, :cond_0

    .line 221
    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 223
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/ProfileFace$4;->val$fBio:Landroid/view/View;

    instance-of v1, v0, Landroid/widget/EditText;

    if-eqz v1, :cond_1

    .line 224
    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 226
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/ProfileFace$4;->val$fUser:Landroid/view/View;

    instance-of v1, v0, Landroid/widget/EditText;

    if-eqz v1, :cond_2

    .line 227
    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 229
    :cond_2
    iget-object v0, p0, Lcom/cloverchat/app/ProfileFace$4;->val$screen:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestFocus()Z

    .line 232
    iget-object v0, p0, Lcom/cloverchat/app/ProfileFace$4;->val$a:Landroid/app/Activity;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 231
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_3

    .line 234
    iget-object v1, p0, Lcom/cloverchat/app/ProfileFace$4;->val$screen:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-void
.end method
