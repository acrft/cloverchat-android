.class public final synthetic Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/cloverchat/app/Store;

.field public final synthetic f$1:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lcom/cloverchat/app/Store;Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda3;->f$0:Lcom/cloverchat/app/Store;

    iput-object p2, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda3;->f$1:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda3;->f$0:Lcom/cloverchat/app/Store;

    iget-object v1, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda3;->f$1:Landroid/app/Activity;

    invoke-static {v0, v1}, Lcom/cloverchat/app/Flow;->$r8$lambda$6d0Frs2SqMxdOmBHqCIM04N870Q(Lcom/cloverchat/app/Store;Landroid/app/Activity;)V

    return-void
.end method
