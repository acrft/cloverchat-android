.class Lcom/cloverchat/app/LinkedRows$4$1;
.super Ljava/lang/Object;
.source "LinkedRows.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LinkedRows$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/LinkedRows$4;

.field private final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/LinkedRows$4;Landroid/app/Activity;)V
    .locals 0

    .line 602
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$4$1;->this$1:Lcom/cloverchat/app/LinkedRows$4;

    iput-object p2, p0, Lcom/cloverchat/app/LinkedRows$4$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 604
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$4$1;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/LinkedRows;->access$24(Landroid/app/Activity;)V

    return-void
.end method
