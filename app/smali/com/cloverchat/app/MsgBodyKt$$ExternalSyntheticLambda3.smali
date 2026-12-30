.class public final synthetic Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/os/Handler;

.field public final synthetic f$3:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;Landroid/widget/ImageView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda3;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda3;->f$2:Landroid/os/Handler;

    iput-object p4, p0, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda3;->f$3:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda3;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda3;->f$2:Landroid/os/Handler;

    iget-object v3, p0, Lcom/cloverchat/app/MsgBodyKt$$ExternalSyntheticLambda3;->f$3:Landroid/widget/ImageView;

    invoke-static {v0, v1, v2, v3}, Lcom/cloverchat/app/MsgBodyKt;->$r8$lambda$UYBJukSUA0NxGuGrXKS0cTzIRdE(Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;Landroid/widget/ImageView;)V

    return-void
.end method
