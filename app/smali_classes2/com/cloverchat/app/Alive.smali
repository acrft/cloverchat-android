.class public final Lcom/cloverchat/app/Alive;
.super Ljava/lang/Object;
.source "Alive.java"


# static fields
.field private static final FAST:J = 0xea60L

.field private static final SLOW:J = 0xdbba0L


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static intervalMs()J
    .locals 2

    .line 13
    invoke-static {}, Lcom/cloverchat/app/Foreground;->recent()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/32 v0, 0xea60

    goto :goto_0

    :cond_0
    const-wide/32 v0, 0xdbba0

    :goto_0
    return-wide v0
.end method
