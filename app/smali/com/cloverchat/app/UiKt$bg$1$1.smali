.class final Lcom/cloverchat/app/UiKt$bg$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Ui.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/UiKt;->bg(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $e:Lcom/cloverchat/app/ApiError;

.field final synthetic $this_bg:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/cloverchat/app/ApiError;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/UiKt$bg$1$1;->$this_bg:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/UiKt$bg$1$1;->$e:Lcom/cloverchat/app/ApiError;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/cloverchat/app/UiKt$bg$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/cloverchat/app/UiKt$bg$1$1;->$this_bg:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/UiKt$bg$1$1;->$e:Lcom/cloverchat/app/ApiError;

    invoke-virtual {v1}, Lcom/cloverchat/app/ApiError;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
