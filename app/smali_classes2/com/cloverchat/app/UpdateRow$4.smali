.class Lcom/cloverchat/app/UpdateRow$4;
.super Ljava/lang/Object;
.source "UpdateRow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/UpdateRow;->autoCheck(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$installed:I


# direct methods
.method constructor <init>(ILandroid/app/Activity;)V
    .locals 0

    .line 303
    iput p1, p0, Lcom/cloverchat/app/UpdateRow$4;->val$installed:I

    iput-object p2, p0, Lcom/cloverchat/app/UpdateRow$4;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 306
    :try_start_0
    iget v0, p0, Lcom/cloverchat/app/UpdateRow$4;->val$installed:I

    invoke-static {v0}, Lcom/cloverchat/app/UpdateRow;->fetch(I)Lcom/cloverchat/app/UpdateRow$Result;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 307
    iget v1, v0, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 308
    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$4;->val$a:Landroid/app/Activity;

    iget-object v0, v0, Lcom/cloverchat/app/UpdateRow$Result;->tag:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/cloverchat/app/UpdateRow;->notifyNew(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
