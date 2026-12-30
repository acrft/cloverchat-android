.class Lcom/cloverchat/app/Accounts$12$1;
.super Ljava/lang/Object;
.source "Accounts.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Accounts$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/Accounts$12;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/Accounts$12;Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 940
    iput-object p1, p0, Lcom/cloverchat/app/Accounts$12$1;->this$1:Lcom/cloverchat/app/Accounts$12;

    iput-object p2, p0, Lcom/cloverchat/app/Accounts$12$1;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/cloverchat/app/Accounts$12$1;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 943
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/Accounts$12$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/Accounts$12$1;->val$msg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
