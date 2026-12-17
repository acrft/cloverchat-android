.class public final Lcom/alamchat/app/PushService;
.super Lcom/google/firebase/messaging/FirebaseMessagingService;
.source "PushService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/alamchat/app/PushService$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0018\u0000 \u00162\u00020\u0001:\u0001\u0016B\u0005\u00a2\u0006\u0002\u0010\u0002J,\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\tH\u0002J\u0010\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u000c\u001a\u00020\rH\u0016J\u0010\u0010\u000e\u001a\u00020\u00042\u0006\u0010\u000f\u001a\u00020\u0006H\u0016J&\u0010\u0010\u001a\u00020\u00042\u0014\u0010\u0011\u001a\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00122\u0006\u0010\u0014\u001a\u00020\u0013H\u0002J&\u0010\u0015\u001a\u00020\u00042\u0006\u0010\u000f\u001a\u00020\u00062\u0014\u0010\u0011\u001a\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0012H\u0002\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/alamchat/app/PushService;",
        "Lcom/google/firebase/messaging/FirebaseMessagingService;",
        "()V",
        "ack",
        "",
        "mid",
        "",
        "field",
        "prio",
        "",
        "orig",
        "onMessageReceived",
        "message",
        "Lcom/google/firebase/messaging/RemoteMessage;",
        "onNewToken",
        "token",
        "reply",
        "done",
        "Lkotlin/Function1;",
        "",
        "ok",
        "save",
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
.field public static final Companion:Lcom/alamchat/app/PushService$Companion;


# direct methods
.method public static synthetic $r8$lambda$38nbJKhE0pBU2ELZHlcpK7EU6qE(Ljava/lang/String;Lcom/alamchat/app/Store;Ljava/lang/String;Lcom/alamchat/app/PushService;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/alamchat/app/PushService;->save$lambda$1(Ljava/lang/String;Lcom/alamchat/app/Store;Ljava/lang/String;Lcom/alamchat/app/PushService;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jYgfVlc8hIFpXtwqa493mr0bYX0(Landroid/content/Context;Ljava/lang/String;IILjava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/alamchat/app/PushService;->ack$lambda$0(Landroid/content/Context;Ljava/lang/String;IILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$oc_JugAlAwZYGkaAG9lg7Rq74_A(Lkotlin/jvm/functions/Function1;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/alamchat/app/PushService;->reply$lambda$2(Lkotlin/jvm/functions/Function1;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/alamchat/app/PushService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/alamchat/app/PushService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/alamchat/app/PushService;->Companion:Lcom/alamchat/app/PushService$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/google/firebase/messaging/FirebaseMessagingService;-><init>()V

    return-void
.end method

.method private final ack(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 8

    .line 44
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    return-void

    .line 45
    :cond_1
    invoke-virtual {p0}, Lcom/alamchat/app/PushService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 46
    new-instance v0, Ljava/lang/Thread;

    .line 55
    new-instance v7, Lcom/alamchat/app/PushService$$ExternalSyntheticLambda2;

    move-object v1, v7

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/alamchat/app/PushService$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;Ljava/lang/String;IILjava/lang/String;)V

    .line 46
    invoke-direct {v0, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 55
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static synthetic ack$default(Lcom/alamchat/app/PushService;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p6, p5, 0x4

    const/4 v0, -0x1

    if-eqz p6, :cond_0

    const/4 p3, -0x1

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    const/4 p4, -0x1

    .line 43
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/alamchat/app/PushService;->ack(Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method private static final ack$lambda$0(Landroid/content/Context;Ljava/lang/String;IILjava/lang/String;)V
    .locals 4

    const-string v0, "pushAck/"

    const-string v1, "$field"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$mid"

    invoke-static {p4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    :try_start_0
    sget-object v1, Lcom/alamchat/app/Store;->Companion:Lcom/alamchat/app/Store$Companion;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1, p0}, Lcom/alamchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/alamchat/app/Store;

    move-result-object p0

    .line 49
    invoke-virtual {p0}, Lcom/alamchat/app/Store;->signedIn()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 50
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p1

    if-ltz p2, :cond_1

    const-string v1, "prio"

    .line 51
    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    const-string v1, "orig"

    invoke-virtual {p2, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 52
    :cond_1
    sget-object p2, Lcom/alamchat/app/Rtdb;->INSTANCE:Lcom/alamchat/app/Rtdb;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x2f

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    check-cast p4, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "[^A-Za-z0-9:_-]"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v1, ""

    invoke-virtual {v0, p4, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0}, Lcom/alamchat/app/Store;->token()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p4, "toString(...)"

    invoke-static {p1, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p3, p0, p1}, Lcom/alamchat/app/Rtdb;->patch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private final reply(Lkotlin/jvm/functions/Function1;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;Z)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 77
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/alamchat/app/PushService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p2}, Lcom/alamchat/app/PushService$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function1;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final reply$lambda$2(Lkotlin/jvm/functions/Function1;Z)V
    .locals 0

    .line 77
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final save(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 59
    sget-object v0, Lcom/alamchat/app/Store;->Companion:Lcom/alamchat/app/Store$Companion;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/alamchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/alamchat/app/Store;

    move-result-object v4

    .line 60
    invoke-virtual {v4}, Lcom/alamchat/app/Store;->signedIn()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/alamchat/app/PushService;->reply(Lkotlin/jvm/functions/Function1;Z)V

    return-void

    .line 61
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "android_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x18

    invoke-static {p1, v1}, Lkotlin/text/StringsKt;->takeLast(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v2, Lkotlin/text/Regex;

    const-string v3, "[^A-Za-z0-9_-]"

    invoke-direct {v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v3, ""

    invoke-virtual {v2, v1, v3}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 62
    new-instance v0, Ljava/lang/Thread;

    .line 72
    new-instance v1, Lcom/alamchat/app/PushService$$ExternalSyntheticLambda1;

    move-object v2, v1

    move-object v3, p1

    move-object v6, p0

    move-object v7, p2

    invoke-direct/range {v2 .. v7}, Lcom/alamchat/app/PushService$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Lcom/alamchat/app/Store;Ljava/lang/String;Lcom/alamchat/app/PushService;Lkotlin/jvm/functions/Function1;)V

    .line 62
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 72
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static final save$lambda$1(Ljava/lang/String;Lcom/alamchat/app/Store;Ljava/lang/String;Lcom/alamchat/app/PushService;Lkotlin/jvm/functions/Function1;)V
    .locals 4

    const-string v0, "pushTokens/"

    const-string v1, "$token"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$store"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$key"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "this$0"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "token"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v1, "platform"

    const-string v2, "android"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v1, "at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p0

    .line 67
    sget-object v1, Lcom/alamchat/app/Rtdb;->INSTANCE:Lcom/alamchat/app/Rtdb;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x2f

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/alamchat/app/Store;->token()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "toString(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, p2, p1, p0}, Lcom/alamchat/app/Rtdb;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    .line 71
    :goto_0
    invoke-direct {p3, p4, p0}, Lcom/alamchat/app/PushService;->reply(Lkotlin/jvm/functions/Function1;Z)V

    return-void
.end method


# virtual methods
.method public onMessageReceived(Lcom/google/firebase/messaging/RemoteMessage;)V
    .locals 16

    invoke-static {}, Lcom/alamchat/app/Live;->ping()V

    move-object/from16 v7, p0

    const-string v0, "message"

    move-object/from16 v8, p1

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    sget-object v0, Lcom/alamchat/app/Notifier;->INSTANCE:Lcom/alamchat/app/Notifier;

    move-object v6, v7

    check-cast v6, Landroid/content/Context;

    invoke-virtual {v0, v6}, Lcom/alamchat/app/Notifier;->ensureChannels(Landroid/content/Context;)V

    .line 22
    invoke-virtual/range {p1 .. p1}, Lcom/google/firebase/messaging/RemoteMessage;->getData()Ljava/util/Map;

    move-result-object v0

    const-string v1, "getData(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "mid"

    .line 23
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, ""

    if-nez v1, :cond_0

    move-object v1, v2

    :cond_0
    const-string v3, "chatId"

    .line 24
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_1

    move-object v11, v2

    goto :goto_0

    :cond_1
    move-object v11, v3

    .line 25
    :goto_0
    # delivered means this phone received it: stamp it now, not when the chat is opened
    invoke-static {v6, v11, v1}, Lcom/alamchat/app/Delivered;->mark(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    # الحساب اللي وصل له الإشعار: بيحدد وسم الإشعار عشان حساب ما يستبدلش التاني
    const-string v3, "acct"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/alamchat/app/NotifyTags;->setAccount(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/google/firebase/messaging/RemoteMessage;->getNotification()Lcom/google/firebase/messaging/RemoteMessage$Notification;

    move-result-object v3

    const-string v4, "\u0631\u0633\u0627\u0644\u0629 \u062c\u062f\u064a\u062f\u0629"

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/google/firebase/messaging/RemoteMessage$Notification;->getTitle()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_3

    :cond_2
    const-string v3, "title"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_3

    const-string v3, "name"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_3

    move-object v12, v4

    goto :goto_1

    :cond_3
    move-object v12, v3

    .line 26
    :goto_1
    invoke-virtual/range {p1 .. p1}, Lcom/google/firebase/messaging/RemoteMessage;->getNotification()Lcom/google/firebase/messaging/RemoteMessage$Notification;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lcom/google/firebase/messaging/RemoteMessage$Notification;->getBody()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_5

    :cond_4
    const-string v3, "body"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_5

    move-object v13, v4

    goto :goto_2

    :cond_5
    move-object v13, v3

    :goto_2
    const-string v3, "chat"

    .line 27
    invoke-static {v11, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const-string v3, "global"

    goto :goto_3

    :cond_6
    const-string v3, "dm"

    :goto_3
    move-object v15, v3

    .line 30
    sget-object v9, Lcom/alamchat/app/Notifier;->INSTANCE:Lcom/alamchat/app/Notifier;

    const-string v3, "peer"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_7

    move-object v14, v2

    goto :goto_4

    :cond_7
    move-object v14, v0

    :goto_4
    move-object v10, v6

    invoke-virtual/range {v9 .. v15}, Lcom/alamchat/app/Notifier;->post(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 31
    invoke-virtual/range {p1 .. p1}, Lcom/google/firebase/messaging/RemoteMessage;->getPriority()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lcom/google/firebase/messaging/RemoteMessage;->getOriginalPriority()I

    move-result v3

    const-string v4, "got"

    invoke-direct {v7, v1, v4, v2, v3}, Lcom/alamchat/app/PushService;->ack(Ljava/lang/String;Ljava/lang/String;II)V

    if-eqz v0, :cond_8

    const-string v2, "drawn"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v9, 0x0

    move-object/from16 v0, p0

    move-object v10, v6

    move-object v6, v9

    .line 32
    invoke-static/range {v0 .. v6}, Lcom/alamchat/app/PushService;->ack$default(Lcom/alamchat/app/PushService;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/Object;)V

    goto :goto_5

    :cond_8
    move-object v10, v6

    const-string v2, "nodraw"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v9, 0x0

    move-object/from16 v0, p0

    move-object v6, v9

    invoke-static/range {v0 .. v6}, Lcom/alamchat/app/PushService;->ack$default(Lcom/alamchat/app/PushService;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/Object;)V

    .line 35
    :goto_5
    invoke-virtual/range {p1 .. p1}, Lcom/google/firebase/messaging/RemoteMessage;->getPriority()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_9

    .line 36
    sget-object v0, Lcom/alamchat/app/KeepAliveService;->Companion:Lcom/alamchat/app/KeepAliveService$Companion;

    invoke-virtual {v0, v10}, Lcom/alamchat/app/KeepAliveService$Companion;->start(Landroid/content/Context;)V

    goto :goto_6

    .line 38
    :cond_9
    sget-object v0, Lcom/alamchat/app/KeepAliveService;->Companion:Lcom/alamchat/app/KeepAliveService$Companion;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "delivered "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/google/firebase/messaging/RemoteMessage;->getPriority()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/google/firebase/messaging/RemoteMessage;->getOriginalPriority()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "lowprio"

    invoke-virtual {v0, v10, v1, v2}, Lcom/alamchat/app/KeepAliveService$Companion;->note(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :goto_6
    return-void
.end method

.method public onNewToken(Ljava/lang/String;)V
    .locals 1

    const-string v0, "token"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 17
    invoke-direct {p0, p1, v0}, Lcom/alamchat/app/PushService;->save(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method
