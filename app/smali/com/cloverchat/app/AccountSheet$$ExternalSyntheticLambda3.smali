.class public final synthetic Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/widget/ScrollView;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;ILandroid/widget/ScrollView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda3;->f$0:Landroid/view/View;

    iput p2, p0, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda3;->f$1:I

    iput-object p3, p0, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda3;->f$2:Landroid/widget/ScrollView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda3;->f$0:Landroid/view/View;

    iget v1, p0, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda3;->f$1:I

    iget-object v2, p0, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda3;->f$2:Landroid/widget/ScrollView;

    invoke-static {v0, v1, v2}, Lcom/cloverchat/app/AccountSheet;->$r8$lambda$klVNkWIA6_Ckmgs76gpjtGAyAYs(Landroid/view/View;ILandroid/widget/ScrollView;)V

    return-void
.end method
