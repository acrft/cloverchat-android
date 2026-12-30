.class public final synthetic Lcom/cloverchat/app/PushService$Companion$refresh$2$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lcom/cloverchat/app/Store;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lcom/cloverchat/app/Store;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cloverchat/app/PushService$Companion$refresh$2$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/cloverchat/app/PushService$Companion$refresh$2$$ExternalSyntheticLambda1;->f$1:Lcom/cloverchat/app/Store;

    iput-object p3, p0, Lcom/cloverchat/app/PushService$Companion$refresh$2$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/cloverchat/app/PushService$Companion$refresh$2$$ExternalSyntheticLambda1;->f$3:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/cloverchat/app/PushService$Companion$refresh$2$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/cloverchat/app/PushService$Companion$refresh$2$$ExternalSyntheticLambda1;->f$1:Lcom/cloverchat/app/Store;

    iget-object v2, p0, Lcom/cloverchat/app/PushService$Companion$refresh$2$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/cloverchat/app/PushService$Companion$refresh$2$$ExternalSyntheticLambda1;->f$3:Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1, v2, v3}, Lcom/cloverchat/app/PushService$Companion$refresh$2;->$r8$lambda$DrbIQX_W1QUQIfyBh_J2b48WT8w(Ljava/lang/String;Lcom/cloverchat/app/Store;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method
