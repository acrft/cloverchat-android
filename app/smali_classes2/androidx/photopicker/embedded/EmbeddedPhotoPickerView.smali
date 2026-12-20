.class public final Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;
.super Landroid/view/ViewGroup;
.source "EmbeddedPhotoPickerView.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$Companion;,
        Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEmbeddedPhotoPickerView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EmbeddedPhotoPickerView.kt\nandroidx/photopicker/embedded/EmbeddedPhotoPickerView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,373:1\n1#2:374\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0088\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\u0008\u0007\u0018\u0000 J2\u00020\u0001:\u0002JKB5\u0008\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0007\u001a\u0002\u0008\u000b\u00a2\u0006\u0004\u0008\t\u0010\nJ0\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u00192\u0006\u0010\u001d\u001a\u00020\u00072\u0006\u0010\u001e\u001a\u00020\u00072\u0006\u0010\u001f\u001a\u00020\u00072\u0006\u0010 \u001a\u00020\u0007H\u0014J-\u0010!\u001a\u00020\u001b2\u0006\u0010\u001d\u001a\u00020\u00072\u0006\u0010\u001e\u001a\u00020\u00072\u0006\u0010\u001f\u001a\u00020\u00072\u0006\u0010 \u001a\u00020\u0007H\u0000\u00a2\u0006\u0002\u0008\"J\u0018\u0010#\u001a\u00020\u001b2\u0006\u0010$\u001a\u00020\u00072\u0006\u0010%\u001a\u00020\u0007H\u0014J\u0012\u0010&\u001a\u00020\u001b2\u0008\u0010\'\u001a\u0004\u0018\u00010(H\u0014J(\u0010)\u001a\u00020\u001b2\u0006\u0010*\u001a\u00020\u00072\u0006\u0010+\u001a\u00020\u00072\u0006\u0010,\u001a\u00020\u00072\u0006\u0010-\u001a\u00020\u0007H\u0014J\u0010\u0010.\u001a\u00020\u001b2\u0006\u0010/\u001a\u00020\u0007H\u0016J\u0008\u00100\u001a\u00020\u001bH\u0014J\u0010\u00101\u001a\u00020\u001b2\u0006\u0010/\u001a\u00020\u0007H\u0014J\u0012\u00102\u001a\u00020\u001b2\u0008\u00103\u001a\u0004\u0018\u000104H\u0016J\u001a\u00102\u001a\u00020\u001b2\u0008\u00103\u001a\u0004\u0018\u0001042\u0006\u00105\u001a\u00020\u0007H\u0016J\"\u00102\u001a\u00020\u001b2\u0008\u00103\u001a\u0004\u0018\u0001042\u0006\u0010*\u001a\u00020\u00072\u0006\u0010+\u001a\u00020\u0007H\u0016J\u001c\u00102\u001a\u00020\u001b2\u0008\u00103\u001a\u0004\u0018\u0001042\u0008\u00106\u001a\u0004\u0018\u000107H\u0016J$\u00102\u001a\u00020\u001b2\u0008\u00103\u001a\u0004\u0018\u0001042\u0006\u00105\u001a\u00020\u00072\u0008\u00106\u001a\u0004\u0018\u000107H\u0016J$\u00108\u001a\u00020\u00192\u0008\u00103\u001a\u0004\u0018\u0001042\u0006\u00105\u001a\u00020\u00072\u0008\u00106\u001a\u0004\u0018\u000107H\u0014J\u0008\u00109\u001a\u00020\u001bH\u0002J\u000e\u0010:\u001a\u00020\u001b2\u0006\u0010;\u001a\u00020\u0012J\u000e\u0010<\u001a\u00020\u001b2\u0006\u0010=\u001a\u00020\u0014J\u0008\u0010>\u001a\u00020?H\u0002J\r\u0010@\u001a\u00020\u001bH\u0000\u00a2\u0006\u0002\u0008AJ\u0015\u0010B\u001a\u00020\u001b2\u0006\u0010C\u001a\u00020\u0014H\u0000\u00a2\u0006\u0002\u0008DJ\r\u0010E\u001a\u00020\u001bH\u0000\u00a2\u0006\u0002\u0008FJ\u000e\u0010G\u001a\u00020\u001b2\u0006\u0010H\u001a\u00020\u000eJ\u000e\u0010I\u001a\u00020\u001b2\u0006\u0010H\u001a\u00020\u000eR\u0014\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008M\u0012\u0008\u0008N\u0012\u0004\u0008\u0003\u0010D\u00ca\u0001\u0016\u0008O\u0012\u0008\u0008P\u0012\u0004\u0008\u0003\u0010D\u0012\u0008\u0008Q\u0012\u0004\u0008\u0003\u0010\u001e\u00ca\u0001\u0002\u0008R\u00a8\u0006L"
    }
    d2 = {
        "Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;",
        "Landroid/view/ViewGroup;",
        "context",
        "Landroid/content/Context;",
        "attrs",
        "Landroid/util/AttributeSet;",
        "defStyleAttr",
        "",
        "defStyleRes",
        "<init>",
        "(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
        "Lkotlin/jvm/JvmOverloads;",
        "listeners",
        "",
        "Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;",
        "surfaceView",
        "Landroid/view/SurfaceView;",
        "embeddedPhotoPickerProvider",
        "Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;",
        "embeddedFeatureInfo",
        "Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;",
        "session",
        "Landroid/widget/photopicker/EmbeddedPhotoPickerSession;",
        "displayId",
        "initialized",
        "",
        "onLayout",
        "",
        "changed",
        "left",
        "top",
        "right",
        "bottom",
        "internalOnLayout",
        "internalOnLayout$photopicker_embedded",
        "onMeasure",
        "widthMeasureSpec",
        "heightMeasureSpec",
        "onConfigurationChanged",
        "newConfig",
        "Landroid/content/res/Configuration;",
        "onSizeChanged",
        "width",
        "height",
        "oldWidth",
        "oldHeight",
        "setVisibility",
        "visibility",
        "onDetachedFromWindow",
        "onWindowVisibilityChanged",
        "addView",
        "child",
        "Landroid/view/View;",
        "index",
        "params",
        "Landroid/view/ViewGroup$LayoutParams;",
        "addViewInLayout",
        "checkAddView",
        "setProvider",
        "provider",
        "setEmbeddedPhotoPickerFeatureInfo",
        "featureInfo",
        "createClient",
        "Landroid/widget/photopicker/EmbeddedPhotoPickerClient;",
        "maybeOpenSession",
        "maybeOpenSession$photopicker_embedded",
        "openSession",
        "embeddedPhotoPickerFeatureInfo",
        "openSession$photopicker_embedded",
        "closeSession",
        "closeSession$photopicker_embedded",
        "addEmbeddedPhotoPickerStateChangeListener",
        "listener",
        "removeEmbeddedPhotoPickerStateChangeListener",
        "Companion",
        "EmbeddedPhotoPickerStateChangeListener",
        "photopicker-embedded",
        "Landroidx/annotation/RequiresApi;",
        "value",
        "Landroidx/annotation/RequiresExtension;",
        "extension",
        "version",
        "Landroidx/photopicker/embedded/ExperimentalPhotoPickerApi;"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$Companion;

.field public static final TAG:Ljava/lang/String; = "EmbeddedPhotoPickerView"


# instance fields
.field private final displayId:I

.field private embeddedFeatureInfo:Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;

.field private embeddedPhotoPickerProvider:Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;

.field private initialized:Z

.field private final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private session:Landroid/widget/photopicker/EmbeddedPhotoPickerSession;

.field private final surfaceView:Landroid/view/SurfaceView;


# direct methods
.method public static synthetic $r8$lambda$DpsXI_61SoFM0VNllT4s17ZHCCo(Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;)V
    .locals 0

    invoke-static {p0, p1, p2}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->openSession$lambda$1(Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$v0-hTTgfRRitwoiSeQZB7hIKh2c(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0, p1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->openSession$lambda$1$post(Landroid/os/Handler;Ljava/lang/Runnable;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->Companion:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xe

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v7}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    invoke-direct/range {v1 .. v7}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 54
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    check-cast p2, Ljava/util/List;

    iput-object p2, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->listeners:Ljava/util/List;

    .line 57
    new-instance p2, Landroid/view/SurfaceView;

    invoke-direct {p2, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    const/4 p3, 0x4

    .line 60
    invoke-virtual {p2, p3}, Landroid/view/SurfaceView;->setVisibility(I)V

    .line 57
    iput-object p2, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->surfaceView:Landroid/view/SurfaceView;

    .line 66
    invoke-virtual {p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display;->getDisplayId()I

    move-result p1

    iput p1, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->displayId:I

    .line 70
    move-object p1, p2

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->addView(Landroid/view/View;)V

    const/4 p1, 0x1

    .line 74
    invoke-virtual {p2, p1}, Landroid/view/SurfaceView;->setZOrderOnTop(Z)V

    .line 76
    iput-boolean p1, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->initialized:Z

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x0

    if-eqz p6, :cond_1

    const/4 p3, 0x0

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    const/4 p4, 0x0

    .line 43
    :cond_2
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public static final synthetic access$getListeners$p(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;)Ljava/util/List;
    .locals 0

    .line 38
    iget-object p0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->listeners:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getSurfaceView$p(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;)Landroid/view/SurfaceView;
    .locals 0

    .line 38
    iget-object p0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->surfaceView:Landroid/view/SurfaceView;

    return-object p0
.end method

.method public static final synthetic access$setSession$p(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;Landroid/widget/photopicker/EmbeddedPhotoPickerSession;)V
    .locals 0

    .line 38
    iput-object p1, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->session:Landroid/widget/photopicker/EmbeddedPhotoPickerSession;

    return-void
.end method

.method private final checkAddView()V
    .locals 4

    .line 197
    iget-boolean v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->initialized:Z

    if-nez v0, :cond_0

    return-void

    .line 198
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 200
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cannot add views to "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "; This View does not support additional children."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 198
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final createClient()Landroid/widget/photopicker/EmbeddedPhotoPickerClient;
    .locals 1

    .line 239
    new-instance v0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1;

    invoke-direct {v0, p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1;-><init>(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;)V

    check-cast v0, Landroid/widget/photopicker/EmbeddedPhotoPickerClient;

    return-object v0
.end method

.method private static final openSession$lambda$1(Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;)V
    .locals 9

    .line 287
    iget-object v0, p1, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->surfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHostToken()Landroid/os/IBinder;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 290
    iget v3, p1, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->displayId:I

    .line 291
    invoke-virtual {p1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->getWidth()I

    move-result v4

    .line 292
    invoke-virtual {p1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->getHeight()I

    move-result v5

    .line 296
    invoke-virtual {p1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const-string v1, "getHandler(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v7, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$$ExternalSyntheticLambda1;

    invoke-direct {v7, v0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$$ExternalSyntheticLambda1;-><init>(Landroid/os/Handler;)V

    .line 297
    invoke-direct {p1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->createClient()Landroid/widget/photopicker/EmbeddedPhotoPickerClient;

    move-result-object v8

    move-object v1, p0

    move-object v6, p2

    .line 285
    invoke-interface/range {v1 .. v8}, Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;->openSession(Landroid/os/IBinder;IIILandroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;Ljava/util/concurrent/Executor;Landroid/widget/photopicker/EmbeddedPhotoPickerClient;)V

    return-void

    .line 287
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Cannot open session with a null surfaceHostToken"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static final synthetic openSession$lambda$1$post(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0

    .line 296
    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public final addEmbeddedPhotoPickerStateChangeListener(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 318
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 319
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addView(Landroid/view/View;)V
    .locals 0

    .line 167
    invoke-direct {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->checkAddView()V

    .line 168
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public addView(Landroid/view/View;I)V
    .locals 0

    .line 172
    invoke-direct {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->checkAddView()V

    .line 173
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    return-void
.end method

.method public addView(Landroid/view/View;II)V
    .locals 0

    .line 177
    invoke-direct {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->checkAddView()V

    .line 178
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 187
    invoke-direct {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->checkAddView()V

    .line 188
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 182
    invoke-direct {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->checkAddView()V

    .line 183
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method protected addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)Z
    .locals 0

    .line 192
    invoke-direct {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->checkAddView()V

    .line 193
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)Z

    move-result p1

    return p1
.end method

.method public final closeSession$photopicker_embedded()V
    .locals 1

    .line 311
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->session:Landroid/widget/photopicker/EmbeddedPhotoPickerSession;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/widget/photopicker/EmbeddedPhotoPickerSession;->close()V

    :cond_0
    return-void
.end method

.method public final internalOnLayout$photopicker_embedded(IIII)V
    .locals 1

    const/4 v0, 0x0

    .line 83
    invoke-virtual {p0, v0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/view/View;->layout(IIII)V

    :cond_0
    return-void
.end method

.method public final maybeOpenSession$photopicker_embedded()V
    .locals 2

    .line 271
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->session:Landroid/widget/photopicker/EmbeddedPhotoPickerSession;

    if-nez v0, :cond_1

    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->embeddedFeatureInfo:Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;

    if-eqz v0, :cond_1

    if-eqz v0, :cond_0

    .line 272
    invoke-virtual {p0, v0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->openSession$photopicker_embedded(Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;)V

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Required value was null."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 116
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->session:Landroid/widget/photopicker/EmbeddedPhotoPickerSession;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Landroid/widget/photopicker/EmbeddedPhotoPickerSession;->notifyConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 145
    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    .line 146
    invoke-virtual {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->closeSession$photopicker_embedded()V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 80
    invoke-virtual {p0, p2, p3, p4, p5}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->internalOnLayout$photopicker_embedded(IIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 5

    const/4 v0, 0x0

    .line 87
    invoke-virtual {p0, v0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_0

    .line 89
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onMeasure(II)V

    return-void

    .line 94
    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    invoke-virtual {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->getPaddingLeft()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 95
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v3

    invoke-virtual {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->getPaddingTop()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 98
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    invoke-static {v2, p1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 99
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p2

    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 97
    invoke-virtual {v1, p1, p2}, Landroid/view/View;->measure(II)V

    .line 103
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->getPaddingLeft()I

    move-result p2

    add-int/2addr p1, p2

    invoke-virtual {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->getPaddingRight()I

    move-result p2

    add-int/2addr p1, p2

    .line 104
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->getPaddingTop()I

    move-result v0

    add-int/2addr p2, v0

    invoke-virtual {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->getPaddingBottom()I

    move-result v0

    add-int/2addr p2, v0

    .line 102
    invoke-virtual {p0, p1, p2}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 125
    iget-object p3, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->session:Landroid/widget/photopicker/EmbeddedPhotoPickerSession;

    if-eqz p3, :cond_0

    invoke-interface {p3, p1, p2}, Landroid/widget/photopicker/EmbeddedPhotoPickerSession;->notifyResized(II)V

    :cond_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 1

    .line 154
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onWindowVisibilityChanged(I)V

    if-eqz p1, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    const/16 v0, 0x8

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 158
    :cond_0
    iget-object p1, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->session:Landroid/widget/photopicker/EmbeddedPhotoPickerSession;

    if-eqz p1, :cond_2

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/widget/photopicker/EmbeddedPhotoPickerSession;->notifyVisibilityChanged(Z)V

    goto :goto_0

    .line 159
    :cond_1
    iget-object p1, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->session:Landroid/widget/photopicker/EmbeddedPhotoPickerSession;

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Landroid/widget/photopicker/EmbeddedPhotoPickerSession;->notifyVisibilityChanged(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final openSession$photopicker_embedded(Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;)V
    .locals 2

    const-string v0, "embeddedPhotoPickerFeatureInfo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 279
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->embeddedPhotoPickerProvider:Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;

    if-eqz v0, :cond_0

    .line 284
    new-instance v1, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p0, p1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$$ExternalSyntheticLambda0;-><init>(Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;)V

    invoke-virtual {p0, v1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 279
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Session cannot be opened without a provider."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final removeEmbeddedPhotoPickerStateChangeListener(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 327
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 328
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public final setEmbeddedPhotoPickerFeatureInfo(Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;)V
    .locals 1

    const-string v0, "featureInfo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 226
    iput-object p1, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->embeddedFeatureInfo:Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;

    .line 227
    invoke-virtual {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->maybeOpenSession$photopicker_embedded()V

    return-void
.end method

.method public final setProvider(Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;)V
    .locals 3

    const-string v0, "provider"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 211
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->session:Landroid/widget/photopicker/EmbeddedPhotoPickerSession;

    if-eqz v0, :cond_0

    const-string v1, "EmbeddedPhotoPickerView"

    const-string v2, "Provider was changed while a session was still open."

    .line 212
    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    invoke-interface {v0}, Landroid/widget/photopicker/EmbeddedPhotoPickerSession;->close()V

    const/4 v0, 0x0

    .line 214
    iput-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->session:Landroid/widget/photopicker/EmbeddedPhotoPickerSession;

    .line 217
    :cond_0
    iput-object p1, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->embeddedPhotoPickerProvider:Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;

    .line 218
    invoke-virtual {p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->maybeOpenSession$photopicker_embedded()V

    return-void
.end method

.method public setVisibility(I)V
    .locals 1

    .line 133
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setVisibility(I)V

    if-eqz p1, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    const/16 v0, 0x8

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 137
    :cond_0
    iget-object p1, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->session:Landroid/widget/photopicker/EmbeddedPhotoPickerSession;

    if-eqz p1, :cond_2

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/widget/photopicker/EmbeddedPhotoPickerSession;->notifyVisibilityChanged(Z)V

    goto :goto_0

    .line 138
    :cond_1
    iget-object p1, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->session:Landroid/widget/photopicker/EmbeddedPhotoPickerSession;

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Landroid/widget/photopicker/EmbeddedPhotoPickerSession;->notifyVisibilityChanged(Z)V

    :cond_2
    :goto_0
    return-void
.end method
