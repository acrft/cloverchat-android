.class public final Lcom/cloverchat/app/Switching;
.super Ljava/lang/Object;
.source "Switching.java"


# static fields
.field private static volatile shown:Z

.field private static volatile until:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static active()Z
    .locals 5

    .line 23
    sget-wide v0, Lcom/cloverchat/app/Switching;->until:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 24
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-gez v4, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static message()Ljava/lang/String;
    .locals 1

    const-string v0, "\u062c\u0627\u0631\u064d \u062a\u0628\u062f\u064a\u0644 \u0627\u0644\u062d\u0633\u0627\u0628\u2026"

    return-object v0
.end method

.method public static start()V
    .locals 4

    .line 13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x2710

    add-long/2addr v0, v2

    sput-wide v0, Lcom/cloverchat/app/Switching;->until:J

    const/4 v0, 0x0

    .line 14
    sput-boolean v0, Lcom/cloverchat/app/Switching;->shown:Z

    return-void
.end method

.method public static stop()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 18
    sput-wide v0, Lcom/cloverchat/app/Switching;->until:J

    const/4 v0, 0x0

    .line 19
    sput-boolean v0, Lcom/cloverchat/app/Switching;->shown:Z

    return-void
.end method

.method public static take()Ljava/lang/String;
    .locals 6

    .line 33
    sget-wide v0, Lcom/cloverchat/app/Switching;->until:J

    const-wide/16 v2, 0x0

    const-string v4, ""

    cmp-long v5, v0, v2

    if-lez v5, :cond_2

    .line 34
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v5, v2, v0

    if-ltz v5, :cond_0

    goto :goto_0

    .line 37
    :cond_0
    sget-boolean v0, Lcom/cloverchat/app/Switching;->shown:Z

    if-eqz v0, :cond_1

    return-object v4

    :cond_1
    const/4 v0, 0x1

    .line 40
    sput-boolean v0, Lcom/cloverchat/app/Switching;->shown:Z

    .line 41
    invoke-static {}, Lcom/cloverchat/app/Switching;->message()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    :goto_0
    return-object v4
.end method
