.class public final synthetic Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Lcom/cloverchat/app/Store;

.field public final synthetic f$2:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(ILcom/cloverchat/app/Store;Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda2;->f$0:I

    iput-object p2, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda2;->f$1:Lcom/cloverchat/app/Store;

    iput-object p3, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda2;->f$2:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget v0, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda2;->f$0:I

    iget-object v1, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda2;->f$1:Lcom/cloverchat/app/Store;

    iget-object v2, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda2;->f$2:Landroid/app/Activity;

    invoke-static {v0, v1, v2}, Lcom/cloverchat/app/Flow;->$r8$lambda$NR4_dubIZiY25yH1dSdr3JHszgM(ILcom/cloverchat/app/Store;Landroid/app/Activity;)V

    return-void
.end method
