.class Lcom/cloverchat/app/WhatsNewFix$1$1;
.super Ljava/lang/Object;
.source "WhatsNewFix.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/WhatsNewFix$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/WhatsNewFix$1;

.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$code:I

.field private final synthetic val$fetched:Ljava/lang/String;

.field private final synthetic val$prefs:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/WhatsNewFix$1;Landroid/app/Activity;Landroid/content/SharedPreferences;ILjava/lang/String;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/cloverchat/app/WhatsNewFix$1$1;->this$1:Lcom/cloverchat/app/WhatsNewFix$1;

    iput-object p2, p0, Lcom/cloverchat/app/WhatsNewFix$1$1;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/cloverchat/app/WhatsNewFix$1$1;->val$prefs:Landroid/content/SharedPreferences;

    iput p4, p0, Lcom/cloverchat/app/WhatsNewFix$1$1;->val$code:I

    iput-object p5, p0, Lcom/cloverchat/app/WhatsNewFix$1$1;->val$fetched:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 69
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/WhatsNewFix$1$1;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cloverchat/app/WhatsNewFix$1$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/WhatsNewFix$1$1;->val$prefs:Landroid/content/SharedPreferences;

    iget v2, p0, Lcom/cloverchat/app/WhatsNewFix$1$1;->val$code:I

    iget-object v3, p0, Lcom/cloverchat/app/WhatsNewFix$1$1;->val$fetched:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/cloverchat/app/WhatsNewFix;->access$1(Landroid/app/Activity;Landroid/content/SharedPreferences;ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "whatsnew: dialog failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloverChat"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method
