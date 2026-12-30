.class public final synthetic Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/util/ArrayList;

.field public final synthetic f$1:Lcom/cloverchat/app/ChatActivity;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda15;->f$0:Ljava/util/ArrayList;

    iput-object p2, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda15;->f$1:Lcom/cloverchat/app/ChatActivity;

    iput-object p3, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda15;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda15;->f$3:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda15;->f$0:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda15;->f$1:Lcom/cloverchat/app/ChatActivity;

    iget-object v2, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda15;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda15;->f$3:Lorg/json/JSONObject;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/cloverchat/app/ChatActivity;->$r8$lambda$Yzf61Qo8PiSO8NGC4ZssZWP-XRg(Ljava/util/ArrayList;Lcom/cloverchat/app/ChatActivity;Ljava/lang/String;Lorg/json/JSONObject;Landroid/content/DialogInterface;I)V

    return-void
.end method
