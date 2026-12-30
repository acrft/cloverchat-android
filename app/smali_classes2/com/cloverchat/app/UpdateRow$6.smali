.class Lcom/cloverchat/app/UpdateRow$6;
.super Ljava/lang/Object;
.source "UpdateRow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/UpdateRow;->kick(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 448
    iput-object p1, p0, Lcom/cloverchat/app/UpdateRow$6;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 452
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$6;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/UpdateRow;->versionCode(Landroid/app/Activity;)I

    move-result v0

    invoke-static {v0}, Lcom/cloverchat/app/UpdateRow;->fetch(I)Lcom/cloverchat/app/UpdateRow$Result;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_0

    .line 456
    iget v1, v0, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_1

    .line 460
    :try_start_1
    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$6;->val$a:Landroid/app/Activity;

    iget-object v3, v0, Lcom/cloverchat/app/UpdateRow$Result;->apk:Ljava/lang/String;

    iget-object v4, v0, Lcom/cloverchat/app/UpdateRow$Result;->apkAlt:Ljava/lang/String;

    iget-object v5, v0, Lcom/cloverchat/app/UpdateRow$Result;->md5:Ljava/lang/String;

    invoke-static {v1, v3, v4, v5}, Lcom/cloverchat/app/Prefetch;->start(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 465
    :catchall_1
    :cond_1
    :try_start_2
    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$6;->val$a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/cloverchat/app/UpdateRow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "upd_new"

    .line 466
    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    if-eqz v2, :cond_2

    .line 468
    iget-object v2, p0, Lcom/cloverchat/app/UpdateRow$6;->val$a:Landroid/app/Activity;

    iget-object v3, v0, Lcom/cloverchat/app/UpdateRow$Result;->tag:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/cloverchat/app/UpdateRow;->notifyNew(Landroid/content/Context;Ljava/lang/String;)V

    const-string v2, "upd_tag"

    .line 469
    iget-object v3, v0, Lcom/cloverchat/app/UpdateRow$Result;->tag:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "upd_body"

    .line 470
    iget-object v0, v0, Lcom/cloverchat/app/UpdateRow$Result;->note:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "upd_ok_at"

    .line 471
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v1, v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 473
    :cond_2
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 477
    :catchall_2
    :try_start_3
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$6;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/cloverchat/app/UpdateRow$6$1;

    invoke-direct {v1, p0, v0}, Lcom/cloverchat/app/UpdateRow$6$1;-><init>(Lcom/cloverchat/app/UpdateRow$6;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    return-void
.end method
