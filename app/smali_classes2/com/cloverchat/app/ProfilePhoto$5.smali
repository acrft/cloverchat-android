.class Lcom/cloverchat/app/ProfilePhoto$5;
.super Ljava/lang/Object;
.source "ProfilePhoto.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfilePhoto;->row(Ljava/lang/String;Z)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/ProfilePhoto;

.field private final synthetic val$camera:Z


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ProfilePhoto;Z)V
    .locals 0

    .line 228
    iput-object p1, p0, Lcom/cloverchat/app/ProfilePhoto$5;->this$0:Lcom/cloverchat/app/ProfilePhoto;

    iput-boolean p2, p0, Lcom/cloverchat/app/ProfilePhoto$5;->val$camera:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 230
    iget-boolean p1, p0, Lcom/cloverchat/app/ProfilePhoto$5;->val$camera:Z

    if-eqz p1, :cond_0

    .line 231
    iget-object p1, p0, Lcom/cloverchat/app/ProfilePhoto$5;->this$0:Lcom/cloverchat/app/ProfilePhoto;

    invoke-static {p1}, Lcom/cloverchat/app/ProfilePhoto;->access$3(Lcom/cloverchat/app/ProfilePhoto;)V

    goto :goto_0

    .line 233
    :cond_0
    iget-object p1, p0, Lcom/cloverchat/app/ProfilePhoto$5;->this$0:Lcom/cloverchat/app/ProfilePhoto;

    invoke-static {p1}, Lcom/cloverchat/app/ProfilePhoto;->access$4(Lcom/cloverchat/app/ProfilePhoto;)V

    :goto_0
    return-void
.end method
