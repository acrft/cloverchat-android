.class Lcom/cloverchat/app/UpdateRow$6$1;
.super Ljava/lang/Object;
.source "UpdateRow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/UpdateRow$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/UpdateRow$6;

.field private final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/UpdateRow$6;Landroid/app/Activity;)V
    .locals 0

    .line 477
    iput-object p1, p0, Lcom/cloverchat/app/UpdateRow$6$1;->this$1:Lcom/cloverchat/app/UpdateRow$6;

    iput-object p2, p0, Lcom/cloverchat/app/UpdateRow$6$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 479
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$6$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/Nav;->refresh(Landroid/app/Activity;)V

    return-void
.end method
