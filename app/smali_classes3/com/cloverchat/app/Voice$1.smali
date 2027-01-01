.class Lcom/cloverchat/app/Voice$1;
.super Ljava/lang/Object;
.source "Voice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Voice;->toast(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$m:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/cloverchat/app/Voice$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/Voice$1;->val$m:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 104
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/Voice$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/Voice$1;->val$m:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 106
    :catchall_0
    :try_start_1
    iget-object v0, p0, Lcom/cloverchat/app/Voice$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/Voice$1;->val$m:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :goto_0
    return-void
.end method
