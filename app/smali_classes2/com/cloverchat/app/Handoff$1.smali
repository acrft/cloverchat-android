.class Lcom/cloverchat/app/Handoff$1;
.super Ljava/lang/Object;
.source "Handoff.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Handoff;->start(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$nonce:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/cloverchat/app/Handoff$1;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/Handoff$1;->val$nonce:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 48
    iget-object v0, p0, Lcom/cloverchat/app/Handoff$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/Handoff$1;->val$nonce:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/Handoff;->access$0(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
