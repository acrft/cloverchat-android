.class Lcom/cloverchat/app/AttachSheet$14;
.super Ljava/lang/Object;
.source "AttachSheet.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AttachSheet;->startMediaFlow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/AttachSheet;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/AttachSheet;)V
    .locals 0

    .line 844
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet$14;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 846
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$14;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$14(Lcom/cloverchat/app/AttachSheet;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 847
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet$14;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->access$18(Lcom/cloverchat/app/AttachSheet;)V

    :cond_0
    return-void
.end method
