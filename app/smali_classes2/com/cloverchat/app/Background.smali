.class public final Lcom/cloverchat/app/Background;
.super Ljava/lang/Object;
.source "Background.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cloverchat/app/Background$StopReceiver;
    }
.end annotation


# static fields
.field private static final KEY_ALLOWED:Ljava/lang/String; = "svc_allowed"

.field private static final PREFS:Ljava/lang/String; = "cloverchat_ui"

.field private static final REQ_STOP:I = 0x232a


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static action(Landroid/content/Context;)Landroid/app/Notification$Action;
    .locals 5

    .line 77
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/cloverchat/app/Background$StopReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.cloverchat.app.STOP_BACKGROUND"

    .line 78
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 79
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_0

    const/high16 v1, 0xc000000

    goto :goto_0

    :cond_0
    const/high16 v1, 0x8000000

    :goto_0
    const/16 v2, 0x232a

    .line 82
    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const v1, 0x1080038

    .line 85
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "ic_logout"

    const-string v4, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, v3, v4, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    move v1, p0

    .line 91
    :catchall_0
    :goto_1
    :try_start_2
    new-instance p0, Landroid/app/Notification$Action$Builder;

    const-string v2, "\u0625\u064a\u0642\u0627\u0641"

    invoke-direct {p0, v1, v2, v0}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p0}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object p0

    :catchall_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static allowed(Landroid/content/Context;)Z
    .locals 3

    const/4 v0, 0x1

    :try_start_0
    const-string v1, "cloverchat_ui"

    const/4 v2, 0x0

    .line 26
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "svc_allowed"

    .line 27
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v0
.end method

.method static clearNotification(Landroid/content/Context;)V
    .locals 1

    :try_start_0
    const-string v0, "notification"

    .line 66
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 65
    check-cast p0, Landroid/app/NotificationManager;

    if-eqz p0, :cond_0

    .line 68
    const-class v0, Lcom/cloverchat/app/KeepAliveService;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static running(Landroid/content/Context;)Z
    .locals 0

    .line 36
    :try_start_0
    sget-object p0, Lcom/cloverchat/app/ServiceStat;->INSTANCE:Lcom/cloverchat/app/ServiceStat;

    invoke-virtual {p0}, Lcom/cloverchat/app/ServiceStat;->getRunning()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/4 p0, 0x0

    return p0
.end method

.method public static set(Landroid/content/Context;Z)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "cloverchat_ui"

    const/4 v1, 0x0

    .line 47
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "svc_allowed"

    .line 48
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 49
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :goto_0
    if-eqz p1, :cond_1

    .line 54
    :try_start_1
    sget-object p1, Lcom/cloverchat/app/KeepAliveService;->Companion:Lcom/cloverchat/app/KeepAliveService$Companion;

    invoke-virtual {p1, p0}, Lcom/cloverchat/app/KeepAliveService$Companion;->start(Landroid/content/Context;)V

    goto :goto_1

    .line 56
    :cond_1
    sget-object p1, Lcom/cloverchat/app/KeepAliveService;->Companion:Lcom/cloverchat/app/KeepAliveService$Companion;

    invoke-virtual {p1, p0}, Lcom/cloverchat/app/KeepAliveService$Companion;->stop(Landroid/content/Context;)V

    .line 57
    invoke-static {p0}, Lcom/cloverchat/app/Background;->clearNotification(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :goto_1
    return-void
.end method
