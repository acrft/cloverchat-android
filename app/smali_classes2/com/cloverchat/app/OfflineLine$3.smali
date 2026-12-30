.class Lcom/cloverchat/app/OfflineLine$3;
.super Ljava/lang/Object;
.source "OfflineLine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/OfflineLine;->set(Landroid/app/Activity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$off:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;Z)V
    .locals 0

    .line 147
    iput-object p1, p0, Lcom/cloverchat/app/OfflineLine$3;->val$a:Landroid/app/Activity;

    iput-boolean p2, p0, Lcom/cloverchat/app/OfflineLine$3;->val$off:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 149
    iget-object v0, p0, Lcom/cloverchat/app/OfflineLine$3;->val$a:Landroid/app/Activity;

    iget-boolean v1, p0, Lcom/cloverchat/app/OfflineLine$3;->val$off:Z

    invoke-static {v0, v1}, Lcom/cloverchat/app/OfflineLine;->access$3(Landroid/app/Activity;Z)V

    return-void
.end method
