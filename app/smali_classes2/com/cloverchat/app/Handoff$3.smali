.class Lcom/cloverchat/app/Handoff$3;
.super Ljava/lang/Object;
.source "Handoff.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Handoff;->fail(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/cloverchat/app/Handoff$3;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/Handoff$3;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 129
    iget-object v0, p0, Lcom/cloverchat/app/Handoff$3;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/Handoff$3;->val$message:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 131
    iget-object v0, p0, Lcom/cloverchat/app/Handoff$3;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/SessionGuard;->ok(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 133
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/Handoff$3;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/SessionGuard;->pastLogin(Landroid/content/Context;)V

    .line 134
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/cloverchat/app/Handoff$3;->val$act:Landroid/app/Activity;

    const-class v2, Lcom/cloverchat/app/ChatsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v1, 0x10008000

    .line 135
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 136
    iget-object v1, p0, Lcom/cloverchat/app/Handoff$3;->val$act:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 139
    :catchall_0
    iget-object v0, p0, Lcom/cloverchat/app/Handoff$3;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void

    .line 142
    :cond_0
    sget-object v0, Lcom/cloverchat/app/Flow;->INSTANCE:Lcom/cloverchat/app/Flow;

    iget-object v1, p0, Lcom/cloverchat/app/Handoff$3;->val$act:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/cloverchat/app/Flow;->toLogin(Landroid/app/Activity;)V

    return-void
.end method
