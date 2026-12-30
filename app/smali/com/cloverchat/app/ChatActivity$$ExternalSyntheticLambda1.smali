.class public final synthetic Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lcom/cloverchat/app/Store;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lcom/cloverchat/app/Store;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda1;->f$1:Lcom/cloverchat/app/Store;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/cloverchat/app/ChatActivity$$ExternalSyntheticLambda1;->f$1:Lcom/cloverchat/app/Store;

    invoke-static {v0, v1}, Lcom/cloverchat/app/ChatActivity;->$r8$lambda$cf8EhY_J2TzgrqNmunS86nGn4X0(Ljava/lang/String;Lcom/cloverchat/app/Store;)V

    return-void
.end method
