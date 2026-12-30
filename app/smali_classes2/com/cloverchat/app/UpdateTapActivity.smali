.class public final Lcom/cloverchat/app/UpdateTapActivity;
.super Landroid/app/Activity;
.source "UpdateTapActivity.java"


# instance fields
.field private downloading:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 19
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 21
    :try_start_0
    invoke-virtual {p0}, Lcom/cloverchat/app/UpdateTapActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/cloverchat/app/UpdateTapActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "tag"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    .line 22
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    const-string p1, "cloverchat_ui"

    const/4 v0, 0x0

    .line 23
    invoke-virtual {p0, p1, v0}, Lcom/cloverchat/app/UpdateTapActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "upd_tag"

    const-string v1, ""

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 25
    :cond_2
    invoke-static {p0}, Lcom/cloverchat/app/Install;->hasFile(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p0}, Lcom/cloverchat/app/Install;->canInstall(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p0}, Lcom/cloverchat/app/Updater;->openSettings(Landroid/app/Activity;)V

    const-string v1, "\u0639\u0644\u0634\u0627\u0646 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u064a\u062b\u0628\u0651\u062a \u0627\u0644\u062a\u062d\u062f\u064a\u062b\u060c \u0627\u0633\u0645\u062d \u0644\u0647 \u0628\u0627\u0644\u062a\u062b\u0628\u064a\u062a \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0644\u064a \u0647\u062a\u0641\u062a\u062d\u0644\u0643\u060c \u0648\u0628\u0639\u062f\u064a\u0646 \u062f\u0648\u0633 \u062a\u062b\u0628\u064a\u062a \u062a\u0627\u0646\u064a."

    invoke-static {p0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 27
    :cond_3
    invoke-static {p0}, Lcom/cloverchat/app/Install;->installNow(Landroid/app/Activity;)Ljava/lang/String;

    return-void

    :cond_4
    if-eqz p1, :cond_5

    .line 30
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_5

    const/4 v0, 0x1

    .line 31
    iput-boolean v0, p0, Lcom/cloverchat/app/UpdateTapActivity;->downloading:Z

    .line 32
    invoke-static {p0, p1}, Lcom/cloverchat/app/Updater;->install(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 36
    :cond_5
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/cloverchat/app/SettingsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/UpdateTapActivity;->startActivity(Landroid/content/Intent;)V

    .line 37
    invoke-virtual {p0}, Lcom/cloverchat/app/UpdateTapActivity;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 39
    :catchall_0
    invoke-virtual {p0}, Lcom/cloverchat/app/UpdateTapActivity;->finish()V

    :goto_1
    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 44
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 47
    iget-boolean v0, p0, Lcom/cloverchat/app/UpdateTapActivity;->downloading:Z

    if-nez v0, :cond_0

    .line 48
    invoke-virtual {p0}, Lcom/cloverchat/app/UpdateTapActivity;->finish()V

    :cond_0
    return-void
.end method
