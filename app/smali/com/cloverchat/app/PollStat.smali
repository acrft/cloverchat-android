.class public final Lcom/cloverchat/app/PollStat;
.super Ljava/lang/Object;
.source "Fs.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\t\n\u0002\u0008\u0011\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001e\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u00042\u0006\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u0004R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001a\u0010\t\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000eR\u001a\u0010\u000f\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0006\"\u0004\u0008\u0011\u0010\u0008R\u001a\u0010\u0012\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u000c\"\u0004\u0008\u0014\u0010\u000eR\u001a\u0010\u0015\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0006\"\u0004\u0008\u0017\u0010\u0008R\u001a\u0010\u0018\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010\u000c\"\u0004\u0008\u001a\u0010\u000e\u00a8\u0006!"
    }
    d2 = {
        "Lcom/cloverchat/app/PollStat;",
        "",
        "()V",
        "lastError",
        "",
        "getLastError",
        "()Ljava/lang/String;",
        "setLastError",
        "(Ljava/lang/String;)V",
        "lastOkAt",
        "",
        "getLastOkAt",
        "()J",
        "setLastOkAt",
        "(J)V",
        "listErr",
        "getListErr",
        "setListErr",
        "listOkAt",
        "getListOkAt",
        "setListOkAt",
        "threadErr",
        "getThreadErr",
        "setThreadErr",
        "threadOkAt",
        "getThreadOkAt",
        "setThreadOkAt",
        "record",
        "",
        "scope",
        "ok",
        "",
        "err",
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
.field public static final INSTANCE:Lcom/cloverchat/app/PollStat;

.field private static volatile lastError:Ljava/lang/String;

.field private static volatile lastOkAt:J

.field private static volatile listErr:Ljava/lang/String;

.field private static volatile listOkAt:J

.field private static volatile threadErr:Ljava/lang/String;

.field private static volatile threadOkAt:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/cloverchat/app/PollStat;

    invoke-direct {v0}, Lcom/cloverchat/app/PollStat;-><init>()V

    sput-object v0, Lcom/cloverchat/app/PollStat;->INSTANCE:Lcom/cloverchat/app/PollStat;

    const-string v0, ""

    .line 303
    sput-object v0, Lcom/cloverchat/app/PollStat;->lastError:Ljava/lang/String;

    .line 305
    sput-object v0, Lcom/cloverchat/app/PollStat;->listErr:Ljava/lang/String;

    .line 307
    sput-object v0, Lcom/cloverchat/app/PollStat;->threadErr:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 301
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getLastError()Ljava/lang/String;
    .locals 1

    .line 303
    sget-object v0, Lcom/cloverchat/app/PollStat;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastOkAt()J
    .locals 2

    .line 302
    sget-wide v0, Lcom/cloverchat/app/PollStat;->lastOkAt:J

    return-wide v0
.end method

.method public final getListErr()Ljava/lang/String;
    .locals 1

    .line 305
    sget-object v0, Lcom/cloverchat/app/PollStat;->listErr:Ljava/lang/String;

    return-object v0
.end method

.method public final getListOkAt()J
    .locals 2

    .line 304
    sget-wide v0, Lcom/cloverchat/app/PollStat;->listOkAt:J

    return-wide v0
.end method

.method public final getThreadErr()Ljava/lang/String;
    .locals 1

    .line 307
    sget-object v0, Lcom/cloverchat/app/PollStat;->threadErr:Ljava/lang/String;

    return-object v0
.end method

.method public final getThreadOkAt()J
    .locals 2

    .line 306
    sget-wide v0, Lcom/cloverchat/app/PollStat;->threadOkAt:J

    return-wide v0
.end method

.method public final record(Ljava/lang/String;ZLjava/lang/String;)V
    .locals 3

    const-string v0, "scope"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "err"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 309
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string v2, "list"

    .line 310
    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const-string v2, ""

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    .line 311
    sput-wide v0, Lcom/cloverchat/app/PollStat;->listOkAt:J

    sput-object v2, Lcom/cloverchat/app/PollStat;->listErr:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sput-object p3, Lcom/cloverchat/app/PollStat;->listErr:Ljava/lang/String;

    sput-object p3, Lcom/cloverchat/app/PollStat;->lastError:Ljava/lang/String;

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 313
    sput-wide v0, Lcom/cloverchat/app/PollStat;->threadOkAt:J

    sput-object v2, Lcom/cloverchat/app/PollStat;->threadErr:Ljava/lang/String;

    goto :goto_0

    :cond_2
    sput-object p3, Lcom/cloverchat/app/PollStat;->threadErr:Ljava/lang/String;

    sput-object p3, Lcom/cloverchat/app/PollStat;->lastError:Ljava/lang/String;

    :goto_0
    if-eqz p2, :cond_3

    .line 315
    sput-wide v0, Lcom/cloverchat/app/PollStat;->lastOkAt:J

    :cond_3
    return-void
.end method

.method public final setLastError(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 303
    sput-object p1, Lcom/cloverchat/app/PollStat;->lastError:Ljava/lang/String;

    return-void
.end method

.method public final setLastOkAt(J)V
    .locals 0

    .line 302
    sput-wide p1, Lcom/cloverchat/app/PollStat;->lastOkAt:J

    return-void
.end method

.method public final setListErr(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 305
    sput-object p1, Lcom/cloverchat/app/PollStat;->listErr:Ljava/lang/String;

    return-void
.end method

.method public final setListOkAt(J)V
    .locals 0

    .line 304
    sput-wide p1, Lcom/cloverchat/app/PollStat;->listOkAt:J

    return-void
.end method

.method public final setThreadErr(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 307
    sput-object p1, Lcom/cloverchat/app/PollStat;->threadErr:Ljava/lang/String;

    return-void
.end method

.method public final setThreadOkAt(J)V
    .locals 0

    .line 306
    sput-wide p1, Lcom/cloverchat/app/PollStat;->threadOkAt:J

    return-void
.end method
