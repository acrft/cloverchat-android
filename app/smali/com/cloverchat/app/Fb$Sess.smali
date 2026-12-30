.class public final Lcom/cloverchat/app/Fb$Sess;
.super Ljava/lang/Object;
.source "Net.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cloverchat/app/Fb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Sess"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0008\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0008R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000c\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/cloverchat/app/Fb$Sess;",
        "",
        "idToken",
        "",
        "refreshToken",
        "uid",
        "expiresAt",
        "",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V",
        "getExpiresAt",
        "()J",
        "getIdToken",
        "()Ljava/lang/String;",
        "getRefreshToken",
        "getUid",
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


# instance fields
.field private final expiresAt:J

.field private final idToken:Ljava/lang/String;

.field private final refreshToken:Ljava/lang/String;

.field private final uid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 1

    const-string v0, "idToken"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "refreshToken"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uid"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cloverchat/app/Fb$Sess;->idToken:Ljava/lang/String;

    iput-object p2, p0, Lcom/cloverchat/app/Fb$Sess;->refreshToken:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/Fb$Sess;->uid:Ljava/lang/String;

    iput-wide p4, p0, Lcom/cloverchat/app/Fb$Sess;->expiresAt:J

    return-void
.end method


# virtual methods
.method public final getExpiresAt()J
    .locals 2

    .line 151
    iget-wide v0, p0, Lcom/cloverchat/app/Fb$Sess;->expiresAt:J

    return-wide v0
.end method

.method public final getIdToken()Ljava/lang/String;
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/cloverchat/app/Fb$Sess;->idToken:Ljava/lang/String;

    return-object v0
.end method

.method public final getRefreshToken()Ljava/lang/String;
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/cloverchat/app/Fb$Sess;->refreshToken:Ljava/lang/String;

    return-object v0
.end method

.method public final getUid()Ljava/lang/String;
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/cloverchat/app/Fb$Sess;->uid:Ljava/lang/String;

    return-object v0
.end method
