.class public final Lcom/cloverchat/app/KeepAliveService;
.super Landroid/app/Service;
.source "KeepAlive.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cloverchat/app/KeepAliveService$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0003\n\u0002\u0008\u0002\u0018\u0000 \u00152\u00020\u0001:\u0001\u0015B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0014\u0010\u0003\u001a\u0004\u0018\u00010\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0008H\u0016J\u0008\u0010\t\u001a\u00020\u0008H\u0016J\"\u0010\n\u001a\u00020\u000b2\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000bH\u0016J\u0012\u0010\u000e\u001a\u00020\u00082\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0006H\u0016J\u0008\u0010\u0010\u001a\u00020\u0011H\u0002J\u0010\u0010\u0012\u001a\u00020\u00082\u0006\u0010\u0013\u001a\u00020\u0014H\u0002\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/cloverchat/app/KeepAliveService;",
        "Landroid/app/Service;",
        "()V",
        "onBind",
        "Landroid/os/IBinder;",
        "intent",
        "Landroid/content/Intent;",
        "onCreate",
        "",
        "onDestroy",
        "onStartCommand",
        "",
        "flags",
        "startId",
        "onTaskRemoved",
        "rootIntent",
        "quiet",
        "Landroid/app/Notification;",
        "report",
        "e",
        "",
        "Companion",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final CHANNEL:Ljava/lang/String; = "cloverchat_service2"

.field public static final Companion:Lcom/cloverchat/app/KeepAliveService$Companion;

.field private static final FG_ID:I = 0x1069

.field private static final OLD_CHANNEL:Ljava/lang/String; = "cloverchat_service"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/cloverchat/app/KeepAliveService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/cloverchat/app/KeepAliveService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/cloverchat/app/KeepAliveService;->Companion:Lcom/cloverchat/app/KeepAliveService$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private final quiet()Landroid/app/Notification;
    .locals 9

    const-string v0, "notification"

    .line 72
    invoke-virtual {p0, v0}, Lcom/cloverchat/app/KeepAliveService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.app.NotificationManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/NotificationManager;

    .line 74
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    const-string v1, "cloverchat_service"

    invoke-static {v0, v1}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationManager;Ljava/lang/String;)V

    .line 75
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v3, "cloverchat_service2"

    const/4 v4, 0x0

    if-lt v1, v2, :cond_1

    invoke-static {v0, v3}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationManager;Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    if-nez v1, :cond_1

    .line 76
    invoke-static {}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m()V

    const-string v1, "\u062a\u0634\u063a\u064a\u0644 \u0641\u064a \u0627\u0644\u062e\u0644\u0641\u064a\u0629"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    invoke-static {v3, v1, v5}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/String;Ljava/lang/CharSequence;I)Landroid/app/NotificationChannel;

    move-result-object v1

    const-string v5, "\u0625\u0634\u0639\u0627\u0631 \u0635\u0627\u0645\u062a \u0628\u064a\u062e\u0644\u0651\u064a \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u064a\u0633\u062a\u0642\u0628\u0644 \u0627\u0644\u0631\u0633\u0627\u064a\u0644 \u0648\u0647\u0648 \u0645\u0642\u0641\u0648\u0644"

    .line 77
    invoke-static {v1, v5}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Ljava/lang/String;)V

    .line 78
    invoke-static {v1, v4}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Z)V

    const/4 v5, 0x0

    .line 79
    invoke-static {v1, v5, v5}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationChannel;Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 80
    invoke-static {v1, v4}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/app/NotificationChannel;Z)V

    .line 81
    invoke-static {v0, v1}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/NotificationManager;Landroid/app/NotificationChannel;)V

    .line 84
    :cond_1
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-class v5, Lcom/cloverchat/app/ChatsActivity;

    invoke-direct {v1, v0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 85
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x17

    if-lt v5, v6, :cond_2

    const/high16 v5, 0x4000000

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    :goto_0
    const/high16 v6, 0x8000000

    or-int/2addr v5, v6

    const/16 v6, 0x2329

    .line 83
    invoke-static {v0, v6, v1, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 87
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v5, v2, :cond_3

    invoke-static {}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m$1()V

    invoke-static {v0, v3}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v0

    goto :goto_1

    :cond_3
    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, v0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    move-object v0, v2

    .line 89
    :goto_1
    sget v2, Lcom/cloverchat/app/R$drawable;->ic_clover:I

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v2, "CloverChat"

    .line 90
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v2, "\u0634\u063a\u0627\u0644 \u0641\u064a \u0627\u0644\u062e\u0644\u0641\u064a\u0629 \u0644\u0623\u062f\u0627\u0621 \u0623\u0641\u0636\u0644"

    .line 91
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-static {p0}, Lcom/cloverchat/app/NotifyReturn;->pending(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v2, 0x1

    .line 92
    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 93
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v2, -0x1

    .line 94
    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 95
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 96
    invoke-static {p0}, Lcom/cloverchat/app/Background;->action(Landroid/content/Context;)Landroid/app/Notification$Action;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object v0

    :cond_4
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    const-string v1, "build(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method private final report(Ljava/lang/Throwable;)V
    .locals 6

    .line 50
    sget-object v0, Lcom/cloverchat/app/KeepAliveService;->Companion:Lcom/cloverchat/app/KeepAliveService$Companion;

    invoke-virtual {p0}, Lcom/cloverchat/app/KeepAliveService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/cloverchat/app/KeepAliveService$Companion;->note$default(Lcom/cloverchat/app/KeepAliveService$Companion;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 5

    const-string v0, ""

    .line 29
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 32
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    const/4 v3, 0x1

    const/16 v4, 0x1069

    if-lt v1, v2, :cond_0

    .line 33
    invoke-direct {p0}, Lcom/cloverchat/app/KeepAliveService;->quiet()Landroid/app/Notification;

    move-result-object v1

    invoke-static {p0, v4, v1, v3}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m(Lcom/cloverchat/app/KeepAliveService;ILandroid/app/Notification;I)V

    goto :goto_0

    .line 35
    :cond_0
    invoke-direct {p0}, Lcom/cloverchat/app/KeepAliveService;->quiet()Landroid/app/Notification;

    move-result-object v1

    invoke-virtual {p0, v4, v1}, Lcom/cloverchat/app/KeepAliveService;->startForeground(ILandroid/app/Notification;)V

    .line 37
    :goto_0
    invoke-static {p0}, Lcom/cloverchat/app/NotifyKeeper;->start(Lcom/cloverchat/app/KeepAliveService;)V

    sget-object v1, Lcom/cloverchat/app/ServiceStat;->INSTANCE:Lcom/cloverchat/app/ServiceStat;

    invoke-virtual {v1, v3}, Lcom/cloverchat/app/ServiceStat;->setRunning(Z)V

    .line 38
    sget-object v1, Lcom/cloverchat/app/ServiceStat;->INSTANCE:Lcom/cloverchat/app/ServiceStat;

    invoke-virtual {v1, v0}, Lcom/cloverchat/app/ServiceStat;->setLastError(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    .line 40
    sget-object v2, Lcom/cloverchat/app/ServiceStat;->INSTANCE:Lcom/cloverchat/app/ServiceStat;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cloverchat/app/ServiceStat;->setRunning(Z)V

    .line 41
    sget-object v2, Lcom/cloverchat/app/ServiceStat;->INSTANCE:Lcom/cloverchat/app/ServiceStat;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v4

    :goto_1
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/cloverchat/app/ServiceStat;->setLastError(Ljava/lang/String;)V

    .line 42
    invoke-direct {p0, v1}, Lcom/cloverchat/app/KeepAliveService;->report(Ljava/lang/Throwable;)V

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "foreground start failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/cloverchat/app/ServiceStat;->INSTANCE:Lcom/cloverchat/app/ServiceStat;

    invoke-virtual {v1}, Lcom/cloverchat/app/ServiceStat;->getLastError()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloverChat"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    invoke-virtual {p0}, Lcom/cloverchat/app/KeepAliveService;->stopSelf()V

    :goto_2
    return-void
.end method

.method public onDestroy()V
    .locals 2

    invoke-static {}, Lcom/cloverchat/app/NotifyKeeper;->stop()V

    .line 64
    sget-object v0, Lcom/cloverchat/app/ServiceStat;->INSTANCE:Lcom/cloverchat/app/ServiceStat;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cloverchat/app/ServiceStat;->setRunning(Z)V

    .line 65
    sget-object v0, Lcom/cloverchat/app/KeepAliveService;->Companion:Lcom/cloverchat/app/KeepAliveService$Companion;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/cloverchat/app/KeepAliveService$Companion;->schedule(Landroid/content/Context;)V

    .line 66
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    :try_start_0
    if-eqz p1, :cond_0

    const-string v0, "repost"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/cloverchat/app/KeepAliveService;->repost()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 54
    :cond_0
    :goto_0
    sget-object p1, Lcom/cloverchat/app/KeepAliveService;->Companion:Lcom/cloverchat/app/KeepAliveService$Companion;

    move-object p2, p0

    check-cast p2, Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/cloverchat/app/KeepAliveService$Companion;->schedule(Landroid/content/Context;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 2

    .line 59
    sget-object v0, Lcom/cloverchat/app/KeepAliveService;->Companion:Lcom/cloverchat/app/KeepAliveService$Companion;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/cloverchat/app/KeepAliveService$Companion;->schedule(Landroid/content/Context;)V

    .line 60
    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    return-void
.end method

.method public final repost()V
    .locals 4

    const/16 v0, 0x1069

    const/4 v1, 0x1

    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_0

    invoke-direct {p0}, Lcom/cloverchat/app/KeepAliveService;->quiet()Landroid/app/Notification;

    move-result-object v2

    invoke-static {p0, v0, v2, v1}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m(Lcom/cloverchat/app/KeepAliveService;ILandroid/app/Notification;I)V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/cloverchat/app/KeepAliveService;->quiet()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/cloverchat/app/KeepAliveService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method
