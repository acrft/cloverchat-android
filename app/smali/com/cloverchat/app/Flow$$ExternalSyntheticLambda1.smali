.class public final synthetic Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/json/JSONObject;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Lcom/cloverchat/app/Store;


# direct methods
.method public synthetic constructor <init>(Lorg/json/JSONObject;Landroid/app/Activity;Lcom/cloverchat/app/Store;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda1;->f$0:Lorg/json/JSONObject;

    iput-object p2, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda1;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda1;->f$2:Lcom/cloverchat/app/Store;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda1;->f$0:Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda1;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lcom/cloverchat/app/Flow$$ExternalSyntheticLambda1;->f$2:Lcom/cloverchat/app/Store;

    invoke-static {v0, v1, v2}, Lcom/cloverchat/app/Flow;->$r8$lambda$2r7eBPpcfwgtCfgN8HpUYqq-HcA(Lorg/json/JSONObject;Landroid/app/Activity;Lcom/cloverchat/app/Store;)V

    return-void
.end method
