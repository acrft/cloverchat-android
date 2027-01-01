.class public final Lcom/cloverchat/app/LoginActivity;
.super Landroid/app/Activity;
.source "LoginActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cloverchat/app/LoginActivity$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLoginActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LoginActivity.kt\ncom/cloverchat/app/LoginActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,138:1\n1#2:139\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000V\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0018\u0000 #2\u00020\u0001:\u0001#B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0013\u001a\u00020\tH\u0002J\u0008\u0010\u0014\u001a\u00020\tH\u0002J\u0012\u0010\u0015\u001a\u00020\t2\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0017H\u0014J\u0008\u0010\u0018\u001a\u00020\tH\u0014J\u0008\u0010\u0019\u001a\u00020\tH\u0002J\u0010\u0010\u001a\u001a\u00020\t2\u0006\u0010\u001b\u001a\u00020\u0004H\u0002J\u001e\u0010\u001c\u001a\u00020\t2\u0006\u0010\u001d\u001a\u00020\u001e2\u000c\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u0002J&\u0010 \u001a\u00020\t2\u0006\u0010!\u001a\u00020\"2\u0006\u0010\u001d\u001a\u00020\u001e2\u000c\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006$"
    }
    d2 = {
        "Lcom/cloverchat/app/LoginActivity;",
        "Landroid/app/Activity;",
        "()V",
        "busy",
        "",
        "escapeRow",
        "Landroid/view/View;",
        "lastRetry",
        "Lkotlin/Function0;",
        "",
        "progress",
        "Landroid/widget/ProgressBar;",
        "routed",
        "status",
        "Landroid/widget/TextView;",
        "store",
        "Lcom/cloverchat/app/Store;",
        "watchdog",
        "Ljava/lang/Runnable;",
        "cancelWatchdog",
        "hideEscape",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onResume",
        "openSite",
        "showBusy",
        "on",
        "showEscape",
        "message",
        "",
        "retry",
        "startWatchdog",
        "seconds",
        "",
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
.field public static final Companion:Lcom/cloverchat/app/LoginActivity$Companion;

.field private static final WEB_LOGIN_URL:Ljava/lang/String; = "https://cloverchat.github.io/?app=1"


# instance fields
.field private busy:Z

.field private escapeRow:Landroid/view/View;

.field private lastRetry:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private progress:Landroid/widget/ProgressBar;

.field private routed:Z

.field private status:Landroid/widget/TextView;

.field private store:Lcom/cloverchat/app/Store;

.field private watchdog:Ljava/lang/Runnable;


# direct methods
.method public static synthetic $r8$lambda$6AzKhRd1xKc-TuuSbYdUTGV3xxg(Lcom/cloverchat/app/LoginActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/cloverchat/app/LoginActivity;->onCreate$lambda$1(Lcom/cloverchat/app/LoginActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9PUbnkuwjgEMEeAHqG60yXKiRe0(Lcom/cloverchat/app/LoginActivity;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/LoginActivity;->startWatchdog$lambda$2(Lcom/cloverchat/app/LoginActivity;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public static synthetic $r8$lambda$R9RznFq2S38hzBPxRkYR0q6Azlg(Lcom/cloverchat/app/LoginActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/cloverchat/app/LoginActivity;->onCreate$lambda$0(Lcom/cloverchat/app/LoginActivity;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/cloverchat/app/LoginActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/cloverchat/app/LoginActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/cloverchat/app/LoginActivity;->Companion:Lcom/cloverchat/app/LoginActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static final synthetic access$openSite(Lcom/cloverchat/app/LoginActivity;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/cloverchat/app/LoginActivity;->openSite()V

    return-void
.end method

.method private final cancelWatchdog()V
    .locals 3

    .line 116
    iget-object v0, p0, Lcom/cloverchat/app/LoginActivity;->watchdog:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    const/4 v0, 0x0

    .line 117
    iput-object v0, p0, Lcom/cloverchat/app/LoginActivity;->watchdog:Ljava/lang/Runnable;

    return-void
.end method

.method private final hideEscape()V
    .locals 3

    .line 128
    iget-object v0, p0, Lcom/cloverchat/app/LoginActivity;->escapeRow:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "escapeRow"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 129
    iget-object v0, p0, Lcom/cloverchat/app/LoginActivity;->status:Landroid/widget/TextView;

    if-nez v0, :cond_1

    const-string v0, "status"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private static final onCreate$lambda$0(Lcom/cloverchat/app/LoginActivity;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    iget-object p1, p0, Lcom/cloverchat/app/LoginActivity;->lastRetry:Lkotlin/jvm/functions/Function0;

    .line 43
    invoke-direct {p0}, Lcom/cloverchat/app/LoginActivity;->hideEscape()V

    if-eqz p1, :cond_0

    .line 44
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private static final onCreate$lambda$1(Lcom/cloverchat/app/LoginActivity;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    invoke-direct {p0}, Lcom/cloverchat/app/LoginActivity;->openSite()V

    return-void
.end method

.method private final openSite()V
    .locals 6

    .line 74
    iget-boolean v0, p0, Lcom/cloverchat/app/LoginActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-class v1, Lcom/cloverchat/app/AuthWeb;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/cloverchat/app/LoginActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 75
    invoke-direct {p0, v0}, Lcom/cloverchat/app/LoginActivity;->showBusy(Z)V

    .line 76
    invoke-direct {p0}, Lcom/cloverchat/app/LoginActivity;->hideEscape()V

    .line 77
    new-instance v0, Lcom/cloverchat/app/LoginActivity$openSite$1;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/LoginActivity$openSite$1;-><init>(Lcom/cloverchat/app/LoginActivity;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    const/16 v1, 0xb4

    const-string v2, "\u0627\u0644\u062f\u062e\u0648\u0644 \u0645\u0646 \u0627\u0644\u0645\u062a\u0635\u0641\u062d \u0648\u0627\u062e\u062f \u0648\u0642\u062a \u0637\u0648\u064a\u0644. \u0627\u0631\u062c\u0639 \u0644\u0644\u062a\u0637\u0628\u064a\u0642 \u0648\u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a."

    invoke-direct {p0, v1, v2, v0}, Lcom/cloverchat/app/LoginActivity;->startWatchdog(ILjava/lang/String;Lkotlin/jvm/functions/Function0;)V

    .line 78
    new-instance v0, Landroid/content/Intent;

    const-string v1, "https://cloverchat.github.io/?app=1"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v1, "android.intent.category.BROWSABLE"

    .line 79
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 81
    :try_start_0
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "android.support.customtabs.extra.SESSION"

    const/4 v3, 0x0

    .line 82
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    const-string v2, "android.support.customtabs.extra.TOOLBAR_COLOR"

    const-string v3, "#101C20"

    .line 83
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 84
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-string v1, "com.chrome.beta"

    const-string v2, "com.brave.browser"

    const-string v3, "com.android.chrome"

    .line 87
    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x3

    if-ge v3, v4, :cond_1

    aget-object v4, v1, v3

    .line 89
    :try_start_1
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, v0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    invoke-virtual {v5, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/cloverchat/app/LoginActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 95
    :cond_1
    :try_start_2
    invoke-virtual {p0, v0}, Lcom/cloverchat/app/LoginActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    .line 97
    :catch_2
    invoke-direct {p0}, Lcom/cloverchat/app/LoginActivity;->cancelWatchdog()V

    .line 98
    invoke-direct {p0, v2}, Lcom/cloverchat/app/LoginActivity;->showBusy(Z)V

    .line 99
    new-instance v0, Lcom/cloverchat/app/LoginActivity$openSite$2;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/LoginActivity$openSite$2;-><init>(Lcom/cloverchat/app/LoginActivity;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    const-string v1, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u0641\u062a\u062d \u0627\u0644\u0645\u062a\u0635\u0641\u062d. \u0627\u062a\u0623\u0643\u062f \u0625\u0646 \u0641\u064a\u0647 \u0645\u062a\u0635\u0641\u062d \u0639\u0644\u0649 \u0627\u0644\u0645\u0648\u0628\u0627\u064a\u0644 \u0648\u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a."

    invoke-direct {p0, v1, v0}, Lcom/cloverchat/app/LoginActivity;->showEscape(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    :goto_1
    return-void
.end method

.method private final showBusy(Z)V
    .locals 1

    .line 68
    iput-boolean p1, p0, Lcom/cloverchat/app/LoginActivity;->busy:Z

    .line 69
    iget-object v0, p0, Lcom/cloverchat/app/LoginActivity;->progress:Landroid/widget/ProgressBar;

    if-nez v0, :cond_0

    const-string v0, "progress"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method private final showEscape(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 121
    iput-object p2, p0, Lcom/cloverchat/app/LoginActivity;->lastRetry:Lkotlin/jvm/functions/Function0;

    .line 122
    iget-object p2, p0, Lcom/cloverchat/app/LoginActivity;->status:Landroid/widget/TextView;

    const-string v0, "status"

    const/4 v1, 0x0

    if-nez p2, :cond_0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v1

    :cond_0
    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 123
    iget-object p2, p0, Lcom/cloverchat/app/LoginActivity;->status:Landroid/widget/TextView;

    if-nez p2, :cond_1

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v1

    :cond_1
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    iget-object p1, p0, Lcom/cloverchat/app/LoginActivity;->escapeRow:Landroid/view/View;

    if-nez p1, :cond_2

    const-string p1, "escapeRow"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v1, p1

    :goto_0
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private final startWatchdog(ILjava/lang/String;Lkotlin/jvm/functions/Function0;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 104
    invoke-direct {p0}, Lcom/cloverchat/app/LoginActivity;->cancelWatchdog()V

    .line 105
    new-instance v0, Lcom/cloverchat/app/LoginActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p2, p3}, Lcom/cloverchat/app/LoginActivity$$ExternalSyntheticLambda2;-><init>(Lcom/cloverchat/app/LoginActivity;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    .line 111
    iput-object v0, p0, Lcom/cloverchat/app/LoginActivity;->watchdog:Ljava/lang/Runnable;

    .line 112
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    int-to-long v1, p1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static final startWatchdog$lambda$2(Lcom/cloverchat/app/LoginActivity;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$message"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$retry"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    iget-boolean v0, p0, Lcom/cloverchat/app/LoginActivity;->busy:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 107
    invoke-direct {p0, v0}, Lcom/cloverchat/app/LoginActivity;->showBusy(Z)V

    .line 108
    invoke-direct {p0, p1, p2}, Lcom/cloverchat/app/LoginActivity;->showEscape(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 28
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/cloverchat/app/CrashReport;->install(Landroid/content/Context;)V

    .line 29
    sget-object p1, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object p1

    iput-object p1, p0, Lcom/cloverchat/app/LoginActivity;->store:Lcom/cloverchat/app/Store;

    if-nez p1, :cond_0

    const-string p1, "store"

    .line 31
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    invoke-static {v0}, Lcom/cloverchat/app/SessionGuard;->ok(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 32
    iput-boolean p1, p0, Lcom/cloverchat/app/LoginActivity;->routed:Z

    .line 33
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->pastLogin(Landroid/content/Context;)V

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/cloverchat/app/ChatsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    .line 36
    :cond_1
    sget p1, Lcom/cloverchat/app/R$layout;->activity_login:I

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/LoginActivity;->setContentView(I)V

    invoke-static {p0}, Lcom/cloverchat/app/ProviderRows;->attach(Landroid/app/Activity;)V

    .line 37
    sget-object p1, Lcom/cloverchat/app/Fonts;->INSTANCE:Lcom/cloverchat/app/Fonts;

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lcom/cloverchat/app/Fonts;->apply(Landroid/app/Activity;)V

    .line 38
    sget p1, Lcom/cloverchat/app/R$id;->status:I

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/cloverchat/app/LoginActivity;->status:Landroid/widget/TextView;

    .line 39
    sget p1, Lcom/cloverchat/app/R$id;->escapeRow:I

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/cloverchat/app/LoginActivity;->escapeRow:Landroid/view/View;

    .line 40
    sget p1, Lcom/cloverchat/app/R$id;->progress:I

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/cloverchat/app/LoginActivity;->progress:Landroid/widget/ProgressBar;

    .line 41
    sget p1, Lcom/cloverchat/app/R$id;->retryBtn:I

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/cloverchat/app/LoginActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/LoginActivity$$ExternalSyntheticLambda0;-><init>(Lcom/cloverchat/app/LoginActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 46
    sget p1, Lcom/cloverchat/app/R$id;->btnSite:I

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/cloverchat/app/LoginActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/LoginActivity$$ExternalSyntheticLambda1;-><init>(Lcom/cloverchat/app/LoginActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->bind(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/cloverchat/app/UpdateRow;->autoCheck(Landroid/app/Activity;)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 50
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 51
    iget-boolean v0, p0, Lcom/cloverchat/app/LoginActivity;->routed:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/cloverchat/app/LoginActivity;->status:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_0

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/LoginActivity;->store:Lcom/cloverchat/app/Store;

    if-nez v0, :cond_1

    const-string v0, "store"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_1
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->ok(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    .line 54
    iput-boolean v0, p0, Lcom/cloverchat/app/LoginActivity;->routed:Z

    .line 55
    invoke-direct {p0, v0}, Lcom/cloverchat/app/LoginActivity;->showBusy(Z)V

    .line 56
    invoke-static {p0}, Lcom/cloverchat/app/SessionGuard;->pastLogin(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/cloverchat/app/ChatsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    .line 59
    :cond_2
    iget-boolean v0, p0, Lcom/cloverchat/app/LoginActivity;->busy:Z

    if-eqz v0, :cond_3

    .line 61
    invoke-direct {p0}, Lcom/cloverchat/app/LoginActivity;->cancelWatchdog()V

    const/4 v0, 0x0

    .line 62
    invoke-direct {p0, v0}, Lcom/cloverchat/app/LoginActivity;->showBusy(Z)V

    .line 63
    new-instance v0, Lcom/cloverchat/app/LoginActivity$onResume$1;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/LoginActivity$onResume$1;-><init>(Ljava/lang/Object;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    const-string v1, "\u0644\u0633\u0647 \u0645\u0633\u062c\u0644\u062a\u0634 \u0639\u0644\u0649 \u0627\u0644\u0645\u0648\u0642\u0639. \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a \u0648\u0647\u062a\u0644\u0627\u0642\u064a \u062d\u0633\u0627\u0628\u0643 \u0647\u0646\u0627\u0643."

    invoke-direct {p0, v1, v0}, Lcom/cloverchat/app/LoginActivity;->showEscape(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    :cond_3
    :goto_0
    return-void
.end method
