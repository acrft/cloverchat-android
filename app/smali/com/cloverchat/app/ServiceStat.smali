.class public final Lcom/cloverchat/app/ServiceStat;
.super Ljava/lang/Object;
.source "KeepAlive.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0005\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001a\u0010\t\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000e\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/cloverchat/app/ServiceStat;",
        "",
        "()V",
        "lastError",
        "",
        "getLastError",
        "()Ljava/lang/String;",
        "setLastError",
        "(Ljava/lang/String;)V",
        "running",
        "",
        "getRunning",
        "()Z",
        "setRunning",
        "(Z)V",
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
.field public static final INSTANCE:Lcom/cloverchat/app/ServiceStat;

.field private static volatile lastError:Ljava/lang/String;

.field private static volatile running:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/cloverchat/app/ServiceStat;

    invoke-direct {v0}, Lcom/cloverchat/app/ServiceStat;-><init>()V

    sput-object v0, Lcom/cloverchat/app/ServiceStat;->INSTANCE:Lcom/cloverchat/app/ServiceStat;

    const-string v0, ""

    .line 19
    sput-object v0, Lcom/cloverchat/app/ServiceStat;->lastError:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getLastError()Ljava/lang/String;
    .locals 1

    .line 19
    sget-object v0, Lcom/cloverchat/app/ServiceStat;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method public final getRunning()Z
    .locals 1

    .line 18
    sget-boolean v0, Lcom/cloverchat/app/ServiceStat;->running:Z

    return v0
.end method

.method public final setLastError(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    sput-object p1, Lcom/cloverchat/app/ServiceStat;->lastError:Ljava/lang/String;

    return-void
.end method

.method public final setRunning(Z)V
    .locals 0

    .line 18
    sput-boolean p1, Lcom/cloverchat/app/ServiceStat;->running:Z

    return-void
.end method
