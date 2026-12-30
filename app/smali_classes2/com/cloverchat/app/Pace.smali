.class public final Lcom/cloverchat/app/Pace;
.super Ljava/lang/Object;
.source "Pace.java"


# static fields
.field private static final R:Ljava/util/Random;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 7
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lcom/cloverchat/app/Pace;->R:Ljava/util/Random;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static jitter(J)J
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    return-wide p0

    :cond_0
    long-to-double v0, p0

    const-wide/high16 v2, 0x3fd0000000000000L    # 0.25

    mul-double v0, v0, v2

    .line 12
    sget-object v2, Lcom/cloverchat/app/Pace;->R:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextDouble()D

    move-result-wide v2

    mul-double v0, v0, v2

    double-to-long v0, v0

    add-long/2addr p0, v0

    const-wide/16 v0, 0x3e8

    cmp-long v2, p0, v0

    if-gez v2, :cond_1

    move-wide p0, v0

    :cond_1
    return-wide p0
.end method
