.class Lcom/cloverchat/app/Prefetch$1$1;
.super Ljava/lang/Object;
.source "Prefetch.java"

# interfaces
.implements Lcom/cloverchat/app/Install$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Prefetch$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/Prefetch$1;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/Prefetch$1;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/cloverchat/app/Prefetch$1$1;->this$1:Lcom/cloverchat/app/Prefetch$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public on(JJ)V
    .locals 3

    .line 133
    invoke-static {p1, p2}, Lcom/cloverchat/app/Prefetch;->access$2(J)V

    .line 134
    invoke-static {p3, p4}, Lcom/cloverchat/app/Prefetch;->access$3(J)V

    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-lez v2, :cond_0

    const-wide/16 v0, 0x64

    mul-long p1, p1, v0

    .line 135
    div-long/2addr p1, p3

    long-to-int p2, p1

    goto :goto_0

    :cond_0
    const/4 p2, -0x1

    :goto_0
    sput p2, Lcom/cloverchat/app/Prefetch;->pct:I

    return-void
.end method
