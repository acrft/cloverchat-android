.class Lcom/cloverchat/app/WhatsNewFix$1;
.super Ljava/lang/Object;
.source "WhatsNewFix.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/WhatsNewFix;->show(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$code:I

.field private final synthetic val$prefs:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(ILandroid/content/SharedPreferences;Landroid/app/Activity;)V
    .locals 0

    .line 58
    iput p1, p0, Lcom/cloverchat/app/WhatsNewFix$1;->val$code:I

    iput-object p2, p0, Lcom/cloverchat/app/WhatsNewFix$1;->val$prefs:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lcom/cloverchat/app/WhatsNewFix$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 60
    iget v0, p0, Lcom/cloverchat/app/WhatsNewFix$1;->val$code:I

    invoke-static {v0}, Lcom/cloverchat/app/WhatsNewFix;->access$0(I)Ljava/lang/String;

    move-result-object v6

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "whatsnew: fetched note for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/cloverchat/app/WhatsNewFix$1;->val$code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " len="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloverChat"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 64
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/WhatsNewFix$1;->val$prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "upd_body"

    invoke-interface {v0, v1, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    :catchall_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v7, Lcom/cloverchat/app/WhatsNewFix$1$1;

    iget-object v3, p0, Lcom/cloverchat/app/WhatsNewFix$1;->val$act:Landroid/app/Activity;

    iget-object v4, p0, Lcom/cloverchat/app/WhatsNewFix$1;->val$prefs:Landroid/content/SharedPreferences;

    iget v5, p0, Lcom/cloverchat/app/WhatsNewFix$1;->val$code:I

    move-object v1, v7

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/cloverchat/app/WhatsNewFix$1$1;-><init>(Lcom/cloverchat/app/WhatsNewFix$1;Landroid/app/Activity;Landroid/content/SharedPreferences;ILjava/lang/String;)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
