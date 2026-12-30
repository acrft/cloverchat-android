.class public final Lcom/cloverchat/app/NotifyRule;
.super Ljava/lang/Object;
.source "NotifyRule.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J0\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\t2\u0006\u0010\u000b\u001a\u00020\u0004\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/cloverchat/app/NotifyRule;",
        "",
        "()V",
        "shouldNotify",
        "",
        "seen",
        "",
        "time",
        "chatId",
        "",
        "openChat",
        "ownMessage",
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
.field public static final INSTANCE:Lcom/cloverchat/app/NotifyRule;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/cloverchat/app/NotifyRule;

    invoke-direct {v0}, Lcom/cloverchat/app/NotifyRule;-><init>()V

    sput-object v0, Lcom/cloverchat/app/NotifyRule;->INSTANCE:Lcom/cloverchat/app/NotifyRule;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final shouldNotify(JJLjava/lang/String;Ljava/lang/String;Z)Z
    .locals 2

    const-string v0, "chatId"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    cmp-long v1, p3, p1

    if-gtz v1, :cond_0

    return v0

    :cond_0
    const-wide/16 p3, 0x0

    cmp-long v1, p1, p3

    if-gtz v1, :cond_1

    return v0

    :cond_1
    if-eqz p7, :cond_2

    return v0

    .line 12
    :cond_2
    invoke-static {p6, p5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    return v0

    :cond_3
    const/4 p1, 0x1

    return p1
.end method
