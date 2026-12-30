.class public final synthetic Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/cloverchat/app/ChatActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;Lorg/json/JSONObject;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda5;->f$0:Lcom/cloverchat/app/ChatActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda5;->f$2:Lorg/json/JSONObject;

    iput-boolean p4, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda5;->f$3:Z

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 4

    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda5;->f$0:Lcom/cloverchat/app/ChatActivity;

    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda5;->f$2:Lorg/json/JSONObject;

    iget-boolean v3, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda5;->f$3:Z

    invoke-static {v0, v1, v2, v3, p1}, Lcom/cloverchat/app/ChatActivity;->$r8$lambda$OK-83GSrVw-fLWyRz2rt49RlcyE(Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;Lorg/json/JSONObject;ZLandroid/view/View;)Z

    move-result p1

    return p1
.end method
