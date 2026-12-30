.class public final Lcom/cloverchat/app/AttachSheet;
.super Ljava/lang/Object;
.source "AttachSheet.java"

# interfaces
.implements Lcom/cloverchat/app/GridSink;
.implements Landroidx/lifecycle/LifecycleOwner;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cloverchat/app/AttachSheet$GridGlyph;
    }
.end annotation


# static fields
.field private static final AUTHORITY:Ljava/lang/String; = "com.cloverchat.app.fileprovider"

.field public static final CAMERA_BAND:F = 0.724f

.field private static final EMBED_SERVICE:Ljava/lang/String; = "com.android.photopicker.core.embedded.EmbeddedService.BIND"

.field public static final GRID_COLUMNS:I = 0x3

.field public static final GRID_GAP_DP:I = 0x4

.field public static final GRID_RADIUS_DP:I = 0x2

.field private static final PICK_IMAGES:Ljava/lang/String; = "android.provider.action.PICK_IMAGES"

.field public static final REQ_AVATAR:I = 0xbb9

.field private static final REQ_CAM:I = 0x7a11

.field public static final REQ_CHAT:I = 0x3e9

.field public static final SHUTTER_AT_BAND:F = 0.843f

.field public static final SHUTTER_OF_WIDTH:F = 0.13f

.field public static final SIDE_AT_WIDTH:F = 0.206f

.field public static final SIDE_OF_WIDTH:F = 0.09f

.field private static volatile delivering:Z = false

.field private static live:Lcom/cloverchat/app/AttachSheet; = null

.field private static liveRef:Lcom/cloverchat/app/AttachSheet; = null

.field private static volatile pendingCapture:Landroid/net/Uri; = null

.field private static volatile pendingReq:I = 0x3e9


# instance fields
.field private final act:Landroid/app/Activity;

.field private final avatar:Z

.field private band:Landroid/widget/FrameLayout;

.field private bandH:I

.field private camNote:Landroid/widget/TextView;

.field private camOk:Z

.field private camStrip:Landroid/widget/LinearLayout;

.field private camTile:Landroid/widget/FrameLayout;

.field private cameraUp:Z

.field private capture:Landroidx/camera/core/ImageCapture;

.field private collapsedH:I

.field private embeddedReady:Z

.field private expanded:Z

.field private finished:Z

.field private flashButton:Landroid/view/View;

.field private front:Z

.field private fullH:I

.field private grid:Landroid/widget/FrameLayout;

.field private gridKind:I

.field private final life:Landroidx/lifecycle/LifecycleRegistry;

.field private final main:Ljava/util/concurrent/Executor;

.field private panel:Landroid/widget/LinearLayout;

.field private panelHpx:I

.field private permTries:I

.field private picked:Landroid/net/Uri;

.field private preview:Landroidx/camera/core/Preview;

.field private previewView:Landroidx/camera/view/PreviewView;

.field private provider:Landroidx/camera/lifecycle/ProcessCameraProvider;

.field private final recent:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private final req:I

.field private root:Landroid/widget/FrameLayout;

.field private sheet:Landroid/widget/FrameLayout;

.field private sheetH:I

.field private shutter:Landroid/view/View;

.field private strip:Landroid/widget/LinearLayout;

.field private title:Landroid/widget/TextView;

.field private torch:Z

.field private final ui:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;IZ)V
    .locals 2

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cloverchat/app/AttachSheet;->recent:Ljava/util/List;

    .line 117
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/cloverchat/app/AttachSheet;->ui:Landroid/os/Handler;

    .line 118
    new-instance v0, Lcom/cloverchat/app/AttachSheet$1;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/AttachSheet$1;-><init>(Lcom/cloverchat/app/AttachSheet;)V

    iput-object v0, p0, Lcom/cloverchat/app/AttachSheet;->main:Ljava/util/concurrent/Executor;

    .line 132
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    .line 133
    iput p2, p0, Lcom/cloverchat/app/AttachSheet;->req:I

    .line 134
    iput-boolean p3, p0, Lcom/cloverchat/app/AttachSheet;->avatar:Z

    .line 135
    iput-boolean p3, p0, Lcom/cloverchat/app/AttachSheet;->front:Z

    .line 136
    new-instance p1, Landroidx/lifecycle/LifecycleRegistry;

    invoke-direct {p1, p0}, Landroidx/lifecycle/LifecycleRegistry;-><init>(Landroidx/lifecycle/LifecycleOwner;)V

    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet;->life:Landroidx/lifecycle/LifecycleRegistry;

    .line 138
    sput-object p0, Lcom/cloverchat/app/AttachSheet;->liveRef:Lcom/cloverchat/app/AttachSheet;

    .line 139
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->build()V

    return-void
.end method

.method static synthetic access$0(Lcom/cloverchat/app/AttachSheet;)Landroid/os/Handler;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/cloverchat/app/AttachSheet;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1(Lcom/cloverchat/app/AttachSheet;)V
    .locals 0

    .line 404
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->showCamera()V

    return-void
.end method

.method static synthetic access$10(Landroid/app/Activity;Landroid/net/Uri;)V
    .locals 0

    .line 539
    invoke-static {p0, p1}, Lcom/cloverchat/app/AttachSheet;->deliverTo(Landroid/app/Activity;Landroid/net/Uri;)V

    return-void
.end method

.method static synthetic access$11(Lcom/cloverchat/app/AttachSheet;)Z
    .locals 0

    .line 127
    iget-boolean p0, p0, Lcom/cloverchat/app/AttachSheet;->front:Z

    return p0
.end method

.method static synthetic access$12(Lcom/cloverchat/app/AttachSheet;Z)V
    .locals 0

    .line 127
    iput-boolean p1, p0, Lcom/cloverchat/app/AttachSheet;->front:Z

    return-void
.end method

.method static synthetic access$13(Lcom/cloverchat/app/AttachSheet;)V
    .locals 0

    .line 930
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->bindCamera()V

    return-void
.end method

.method static synthetic access$14(Lcom/cloverchat/app/AttachSheet;)Z
    .locals 0

    .line 115
    iget-boolean p0, p0, Lcom/cloverchat/app/AttachSheet;->finished:Z

    return p0
.end method

.method static synthetic access$15(Lcom/cloverchat/app/AttachSheet;I)V
    .locals 0

    .line 746
    invoke-direct {p0, p1}, Lcom/cloverchat/app/AttachSheet;->setPanelHeight(I)V

    return-void
.end method

.method static synthetic access$16(Lcom/cloverchat/app/AttachSheet;)Landroid/view/View;
    .locals 0

    .line 105
    iget-object p0, p0, Lcom/cloverchat/app/AttachSheet;->shutter:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$17(Lcom/cloverchat/app/AttachSheet;)Landroid/widget/FrameLayout;
    .locals 0

    .line 101
    iget-object p0, p0, Lcom/cloverchat/app/AttachSheet;->grid:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$18(Lcom/cloverchat/app/AttachSheet;)V
    .locals 0

    .line 1053
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->loadStrip()V

    return-void
.end method

.method static synthetic access$19(Lcom/cloverchat/app/AttachSheet;)Z
    .locals 0

    .line 128
    iget-boolean p0, p0, Lcom/cloverchat/app/AttachSheet;->cameraUp:Z

    return p0
.end method

.method static synthetic access$2(Lcom/cloverchat/app/AttachSheet;)V
    .locals 0

    .line 586
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->closeCamera()V

    return-void
.end method

.method static synthetic access$20(Lcom/cloverchat/app/AttachSheet;)Z
    .locals 0

    .line 868
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->hasCamera()Z

    move-result p0

    return p0
.end method

.method static synthetic access$21(Lcom/cloverchat/app/AttachSheet;)Landroid/widget/TextView;
    .locals 0

    .line 106
    iget-object p0, p0, Lcom/cloverchat/app/AttachSheet;->camNote:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$22(Lcom/cloverchat/app/AttachSheet;)Z
    .locals 0

    .line 1048
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->hasMedia()Z

    move-result p0

    return p0
.end method

.method static synthetic access$23(Lcom/cloverchat/app/AttachSheet;)I
    .locals 0

    .line 129
    iget p0, p0, Lcom/cloverchat/app/AttachSheet;->permTries:I

    return p0
.end method

.method static synthetic access$24(Lcom/cloverchat/app/AttachSheet;I)V
    .locals 0

    .line 129
    iput p1, p0, Lcom/cloverchat/app/AttachSheet;->permTries:I

    return-void
.end method

.method static synthetic access$25(Lcom/cloverchat/app/AttachSheet;)V
    .locals 0

    .line 900
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->waitPermission()V

    return-void
.end method

.method static synthetic access$26(Lcom/cloverchat/app/AttachSheet;Ljava/lang/String;)V
    .locals 0

    .line 990
    invoke-direct {p0, p1}, Lcom/cloverchat/app/AttachSheet;->camFail(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$27(Lcom/cloverchat/app/AttachSheet;Landroidx/camera/lifecycle/ProcessCameraProvider;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet;->provider:Landroidx/camera/lifecycle/ProcessCameraProvider;

    return-void
.end method

.method static synthetic access$28(Lcom/cloverchat/app/AttachSheet;Landroidx/camera/core/Preview;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet;->preview:Landroidx/camera/core/Preview;

    return-void
.end method

.method static synthetic access$29(Lcom/cloverchat/app/AttachSheet;)Landroidx/camera/core/Preview;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/cloverchat/app/AttachSheet;->preview:Landroidx/camera/core/Preview;

    return-object p0
.end method

.method static synthetic access$3(Lcom/cloverchat/app/AttachSheet;)V
    .locals 0

    .line 597
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->toggleFlash()V

    return-void
.end method

.method static synthetic access$30(Lcom/cloverchat/app/AttachSheet;)Landroidx/camera/view/PreviewView;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/cloverchat/app/AttachSheet;->previewView:Landroidx/camera/view/PreviewView;

    return-object p0
.end method

.method static synthetic access$31(Lcom/cloverchat/app/AttachSheet;Landroidx/camera/core/ImageCapture;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet;->capture:Landroidx/camera/core/ImageCapture;

    return-void
.end method

.method static synthetic access$32(Lcom/cloverchat/app/AttachSheet;)Landroidx/camera/lifecycle/ProcessCameraProvider;
    .locals 0

    .line 124
    iget-object p0, p0, Lcom/cloverchat/app/AttachSheet;->provider:Landroidx/camera/lifecycle/ProcessCameraProvider;

    return-object p0
.end method

.method static synthetic access$33(Lcom/cloverchat/app/AttachSheet;)Landroidx/camera/core/CameraSelector;
    .locals 0

    .line 926
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->selector()Landroidx/camera/core/CameraSelector;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$34(Lcom/cloverchat/app/AttachSheet;)Landroidx/camera/core/ImageCapture;
    .locals 0

    .line 126
    iget-object p0, p0, Lcom/cloverchat/app/AttachSheet;->capture:Landroidx/camera/core/ImageCapture;

    return-object p0
.end method

.method static synthetic access$35(Lcom/cloverchat/app/AttachSheet;Z)V
    .locals 0

    .line 128
    iput-boolean p1, p0, Lcom/cloverchat/app/AttachSheet;->cameraUp:Z

    return-void
.end method

.method static synthetic access$36(Lcom/cloverchat/app/AttachSheet;)Landroid/app/Activity;
    .locals 0

    .line 79
    iget-object p0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$37(Lcom/cloverchat/app/AttachSheet;Landroid/net/Uri;)V
    .locals 0

    .line 1239
    invoke-direct {p0, p1}, Lcom/cloverchat/app/AttachSheet;->deliver(Landroid/net/Uri;)V

    return-void
.end method

.method static synthetic access$38(Lcom/cloverchat/app/AttachSheet;Landroid/net/Uri;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet;->picked:Landroid/net/Uri;

    return-void
.end method

.method static synthetic access$4(Lcom/cloverchat/app/AttachSheet;)V
    .locals 0

    .line 956
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->shoot()V

    return-void
.end method

.method static synthetic access$5()Landroid/net/Uri;
    .locals 1

    .line 92
    sget-object v0, Lcom/cloverchat/app/AttachSheet;->pendingCapture:Landroid/net/Uri;

    return-object v0
.end method

.method static synthetic access$6()Z
    .locals 1

    .line 95
    sget-boolean v0, Lcom/cloverchat/app/AttachSheet;->delivering:Z

    return v0
.end method

.method static synthetic access$7(Z)V
    .locals 0

    .line 95
    sput-boolean p0, Lcom/cloverchat/app/AttachSheet;->delivering:Z

    return-void
.end method

.method static synthetic access$8(Landroid/net/Uri;)V
    .locals 0

    .line 92
    sput-object p0, Lcom/cloverchat/app/AttachSheet;->pendingCapture:Landroid/net/Uri;

    return-void
.end method

.method static synthetic access$9(Landroid/app/Activity;Landroid/net/Uri;)Landroid/net/Uri;
    .locals 0

    .line 512
    invoke-static {p0, p1}, Lcom/cloverchat/app/AttachSheet;->copyToCache(Landroid/app/Activity;Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private static act()Landroid/app/Activity;
    .locals 1

    .line 453
    sget-object v0, Lcom/cloverchat/app/AttachSheet;->liveRef:Lcom/cloverchat/app/AttachSheet;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    :goto_0
    return-object v0
.end method

.method private animateTo(I)V
    .locals 8

    .line 813
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v5, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 814
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 815
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->ui:Landroid/os/Handler;

    new-instance v7, Lcom/cloverchat/app/AttachSheet$13;

    move-object v1, v7

    move-object v2, p0

    move v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/cloverchat/app/AttachSheet$13;-><init>(Lcom/cloverchat/app/AttachSheet;JII)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private askPermissions()V
    .locals 2

    .line 878
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    .line 879
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->bindCamera()V

    return-void

    :cond_0
    const-string v0, "no permission"

    .line 883
    invoke-direct {p0, v0}, Lcom/cloverchat/app/AttachSheet;->camFail(Ljava/lang/String;)V

    return-void
.end method

.method private attach()V
    .locals 4

    .line 706
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    .line 708
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 710
    :cond_0
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->root:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    .line 711
    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 710
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 712
    sput-object p0, Lcom/cloverchat/app/AttachSheet;->live:Lcom/cloverchat/app/AttachSheet;

    .line 713
    sput-object p0, Lcom/cloverchat/app/AttachSheet;->liveRef:Lcom/cloverchat/app/AttachSheet;

    .line 714
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->life:Landroidx/lifecycle/LifecycleRegistry;

    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->RESUMED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V

    .line 715
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->buildGrid()V

    .line 716
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->loadStrip()V

    .line 717
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->startMediaFlow()V

    return-void
.end method

.method private bandHidden()Z
    .locals 2

    .line 1171
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method private bindCamera()V
    .locals 3

    .line 932
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-static {v0}, Landroidx/camera/lifecycle/ProcessCameraProvider;->getInstance(Landroid/content/Context;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    .line 933
    new-instance v1, Lcom/cloverchat/app/AttachSheet$16;

    invoke-direct {v1, p0, v0}, Lcom/cloverchat/app/AttachSheet$16;-><init>(Lcom/cloverchat/app/AttachSheet;Lcom/google/common/util/concurrent/ListenableFuture;)V

    .line 950
    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet;->main:Ljava/util/concurrent/Executor;

    .line 933
    invoke-interface {v0, v1, v2}, Lcom/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string v0, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u0641\u062a\u062d \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    .line 952
    invoke-direct {p0, v0}, Lcom/cloverchat/app/AttachSheet;->camFail(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private build()V
    .locals 14

    .line 186
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 187
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 188
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lt v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lcom/cloverchat/app/AttachSheet;->camOk:Z

    .line 189
    iput v0, p0, Lcom/cloverchat/app/AttachSheet;->fullH:I

    .line 190
    iput v0, p0, Lcom/cloverchat/app/AttachSheet;->sheetH:I

    const/high16 v1, 0x43040000    # 132.0f

    .line 191
    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v1

    iput v1, p0, Lcom/cloverchat/app/AttachSheet;->panelHpx:I

    .line 192
    iput v0, p0, Lcom/cloverchat/app/AttachSheet;->bandH:I

    .line 194
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cloverchat/app/AttachSheet;->root:Landroid/widget/FrameLayout;

    const/high16 v1, -0x67000000

    .line 195
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 196
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setLayoutDirection(I)V

    .line 197
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 199
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cloverchat/app/AttachSheet;->sheet:Landroid/widget/FrameLayout;

    .line 200
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0xefe5e3

    .line 201
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 202
    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const/16 v2, 0x8

    new-array v5, v2, [F

    aput v1, v5, v4

    aput v1, v5, v3

    const/4 v6, 0x2

    aput v1, v5, v6

    const/4 v6, 0x3

    aput v1, v5, v6

    const/4 v1, 0x4

    const/4 v6, 0x0

    aput v6, v5, v1

    const/4 v1, 0x5

    aput v6, v5, v1

    const/4 v1, 0x6

    aput v6, v5, v1

    const/4 v1, 0x7

    aput v6, v5, v1

    .line 203
    invoke-virtual {v0, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 204
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->sheet:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 205
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->sheet:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 206
    iget v6, p0, Lcom/cloverchat/app/AttachSheet;->panelHpx:I

    const/4 v7, -0x1

    const/16 v8, 0x50

    invoke-direct {v5, v7, v6, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 205
    invoke-virtual {v0, v1, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cloverchat/app/AttachSheet;->panel:Landroid/widget/LinearLayout;

    .line 209
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 210
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 211
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->sheet:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->panel:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 212
    iget v6, p0, Lcom/cloverchat/app/AttachSheet;->panelHpx:I

    invoke-direct {v5, v7, v6, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 211
    invoke-virtual {v0, v1, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->panel:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->makeHandle()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 216
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 217
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setLayoutDirection(I)V

    .line 218
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42c80000    # 100.0f

    .line 219
    invoke-direct {p0, v5}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v6

    .line 218
    invoke-direct {v1, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x40800000    # 4.0f

    .line 220
    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v9

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v10

    const/high16 v11, 0x41000000    # 8.0f

    invoke-direct {p0, v11}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v12

    invoke-virtual {v1, v9, v4, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 221
    iget-object v9, p0, Lcom/cloverchat/app/AttachSheet;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v9, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v1, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/cloverchat/app/AttachSheet;->strip:Landroid/widget/LinearLayout;

    .line 224
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 225
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->strip:Landroid/widget/LinearLayout;

    const v9, 0x800015

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 226
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->strip:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 227
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->strip:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 228
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->strip:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    .line 229
    invoke-direct {v9, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 228
    invoke-virtual {v0, v1, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v9, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v1, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/cloverchat/app/AttachSheet;->camTile:Landroid/widget/FrameLayout;

    .line 233
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v9, -0xe4d5d1

    .line 234
    invoke-virtual {v1, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 235
    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v1, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v9, 0x3f800000    # 1.0f

    .line 236
    invoke-direct {p0, v9}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v9

    const v10, 0x66ffffff

    invoke-virtual {v1, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 237
    iget-object v9, p0, Lcom/cloverchat/app/AttachSheet;->camTile:Landroid/widget/FrameLayout;

    invoke-virtual {v9, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 238
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->camTile:Landroid/widget/FrameLayout;

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v9

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v10

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v12

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v13

    invoke-virtual {v1, v9, v10, v12, v13}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 239
    invoke-direct {p0, v5}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v9, 0x40400000    # 3.0f

    mul-float v1, v1, v9

    div-float/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 240
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v5}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v5

    const v12, 0x800013

    invoke-direct {v10, v1, v5, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 241
    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v1

    iput v1, v10, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 242
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->camTile:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    new-instance v0, Lcom/cloverchat/app/AttachSheet$GridGlyph;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/cloverchat/app/AttachSheet$GridGlyph;-><init>(Landroid/content/Context;)V

    .line 244
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->camTile:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 245
    invoke-direct {v5, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 244
    invoke-virtual {v1, v0, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camTile:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/cloverchat/app/AttachSheet$2;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/AttachSheet$2;-><init>(Lcom/cloverchat/app/AttachSheet;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 252
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camTile:Landroid/widget/FrameLayout;

    const-string v1, "\u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 253
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camTile:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 255
    iget-boolean v0, p0, Lcom/cloverchat/app/AttachSheet;->camOk:Z

    if-eqz v0, :cond_1

    .line 257
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    const/high16 v1, -0x1000000

    .line 258
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 259
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 260
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 261
    invoke-direct {v5, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 260
    invoke-virtual {v0, v1, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 263
    new-instance v0, Landroidx/camera/view/PreviewView;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroidx/camera/view/PreviewView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cloverchat/app/AttachSheet;->previewView:Landroidx/camera/view/PreviewView;

    .line 264
    sget-object v1, Landroidx/camera/view/PreviewView$ScaleType;->FILL_CENTER:Landroidx/camera/view/PreviewView$ScaleType;

    invoke-virtual {v0, v1}, Landroidx/camera/view/PreviewView;->setScaleType(Landroidx/camera/view/PreviewView$ScaleType;)V

    .line 265
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->previewView:Landroidx/camera/view/PreviewView;

    sget-object v1, Landroidx/camera/view/PreviewView$ImplementationMode;->COMPATIBLE:Landroidx/camera/view/PreviewView$ImplementationMode;

    invoke-virtual {v0, v1}, Landroidx/camera/view/PreviewView;->setImplementationMode(Landroidx/camera/view/PreviewView$ImplementationMode;)V

    .line 266
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->previewView:Landroidx/camera/view/PreviewView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 267
    invoke-direct {v5, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 266
    invoke-virtual {v0, v1, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    invoke-direct {p0, v3}, Lcom/cloverchat/app/AttachSheet;->scrim(Z)Landroid/view/View;

    move-result-object v1

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x42e00000    # 112.0f

    .line 270
    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v6

    const/16 v10, 0x30

    invoke-direct {v5, v7, v6, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 269
    invoke-virtual {v0, v1, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    invoke-direct {p0, v4}, Lcom/cloverchat/app/AttachSheet;->scrim(Z)Landroid/view/View;

    move-result-object v1

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x43480000    # 200.0f

    .line 272
    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v6

    invoke-direct {v5, v7, v6, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 271
    invoke-virtual {v0, v1, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camNote:Landroid/widget/TextView;

    const/high16 v1, 0x41500000    # 13.0f

    .line 275
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 276
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camNote:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-static {v1, v4}, Lcom/cloverchat/app/Faces;->face(Landroid/content/Context;Z)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 277
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camNote:Landroid/widget/TextView;

    const/16 v1, -0x2627

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 278
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camNote:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 279
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camNote:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 280
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet;->camNote:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x2

    .line 281
    invoke-direct {v6, v7, v12, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 280
    invoke-virtual {v0, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u00d7"

    .line 283
    invoke-direct {p0, v0, v10}, Lcom/cloverchat/app/AttachSheet;->iconButton(Ljava/lang/String;I)Landroid/view/View;

    move-result-object v0

    .line 284
    new-instance v5, Lcom/cloverchat/app/AttachSheet$3;

    invoke-direct {v5, p0}, Lcom/cloverchat/app/AttachSheet$3;-><init>(Lcom/cloverchat/app/AttachSheet;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 289
    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    const v6, 0x800033

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->corner4(I)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u26a1"

    .line 290
    invoke-direct {p0, v0, v10}, Lcom/cloverchat/app/AttachSheet;->iconButton(Ljava/lang/String;I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/cloverchat/app/AttachSheet;->flashButton:Landroid/view/View;

    .line 291
    new-instance v5, Lcom/cloverchat/app/AttachSheet$4;

    invoke-direct {v5, p0}, Lcom/cloverchat/app/AttachSheet$4;-><init>(Lcom/cloverchat/app/AttachSheet;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 296
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet;->flashButton:Landroid/view/View;

    const v6, 0x800035

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->corner4(I)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 300
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v5, "\u0635\u0648\u0631\u0629"

    .line 301
    invoke-direct {p0, v5, v3}, Lcom/cloverchat/app/AttachSheet;->chip(Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 302
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x42600000    # 56.0f

    .line 303
    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v6

    .line 302
    invoke-direct {v5, v7, v6, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v6, 0x42fe0000    # 127.0f

    .line 304
    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 305
    iget-object v6, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    invoke-virtual {v6, v0, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 309
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 310
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 311
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 312
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x42900000    # 72.0f

    .line 313
    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v12

    .line 312
    invoke-direct {v5, v7, v12, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v12, 0x41d00000    # 26.0f

    .line 314
    invoke-direct {p0, v12}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v12

    iput v12, v5, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 315
    iget-object v12, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    invoke-virtual {v12, v0, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 317
    new-instance v5, Landroid/widget/FrameLayout;

    iget-object v12, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v5, v12}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 318
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 319
    invoke-virtual {v12, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 320
    invoke-virtual {v12, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 321
    invoke-direct {p0, v9}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v9

    invoke-virtual {v12, v9, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 322
    invoke-virtual {v5, v12}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 323
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v12

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v6

    invoke-direct {v9, v12, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 324
    invoke-virtual {v0, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    new-instance v6, Landroid/view/View;

    iget-object v9, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v6, v9}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lcom/cloverchat/app/AttachSheet;->shutter:Landroid/view/View;

    .line 327
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 328
    invoke-virtual {v6, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v3, -0x302825

    .line 329
    invoke-virtual {v6, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 330
    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet;->shutter:Landroid/view/View;

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 331
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x42780000    # 62.0f

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v9

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v6

    invoke-direct {v3, v9, v6, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 332
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->shutter:Landroid/view/View;

    invoke-virtual {v5, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 333
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->shutter:Landroid/view/View;

    new-instance v3, Lcom/cloverchat/app/AttachSheet$5;

    invoke-direct {v3, p0}, Lcom/cloverchat/app/AttachSheet$5;-><init>(Lcom/cloverchat/app/AttachSheet;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 338
    new-instance v1, Lcom/cloverchat/app/AttachSheet$6;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/AttachSheet$6;-><init>(Lcom/cloverchat/app/AttachSheet;)V

    invoke-virtual {v5, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 344
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42400000    # 48.0f

    invoke-direct {p0, v3}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v3

    invoke-direct {v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 345
    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 346
    invoke-direct {p0, v10}, Lcom/cloverchat/app/AttachSheet;->flipButton(I)Landroid/view/View;

    move-result-object v3

    .line 347
    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 350
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camStrip:Landroid/widget/LinearLayout;

    .line 351
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 352
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camStrip:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 353
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x42b00000    # 88.0f

    .line 354
    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v1

    .line 353
    invoke-direct {v0, v7, v1, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 355
    invoke-direct {p0, v11}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 356
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet;->camStrip:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 358
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camStrip:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    .line 359
    invoke-direct {p0, v0}, Lcom/cloverchat/app/AttachSheet;->dragOn(Landroid/view/View;)V

    .line 361
    :cond_2
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->panel:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/cloverchat/app/AttachSheet;->dragOn(Landroid/view/View;)V

    .line 364
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cloverchat/app/AttachSheet;->grid:Landroid/widget/FrameLayout;

    .line 365
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 366
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->panel:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->grid:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildGrid()V
    .locals 8

    .line 1009
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->grid:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    const/4 v0, 0x1

    .line 1010
    iput v0, p0, Lcom/cloverchat/app/AttachSheet;->gridKind:I

    .line 1011
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 1012
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 1013
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 1014
    invoke-direct {p0, v3}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v4

    int-to-float v4, v4

    const v5, -0xe4d5d1

    invoke-static {v5, v4}, Lcom/cloverchat/app/AttachSheet;->round(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1015
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1016
    invoke-direct {p0, v3}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v7

    invoke-virtual {v1, v4, v6, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1017
    new-instance v3, Lcom/cloverchat/app/AttachSheet$19;

    invoke-direct {v3, p0}, Lcom/cloverchat/app/AttachSheet$19;-><init>(Lcom/cloverchat/app/AttachSheet;)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1022
    new-instance v3, Lcom/cloverchat/app/AttachSheet$GridGlyph;

    iget-object v4, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Lcom/cloverchat/app/AttachSheet$GridGlyph;-><init>(Landroid/content/Context;)V

    .line 1023
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41f00000    # 30.0f

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v7

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v6

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1024
    invoke-direct {p0, v5}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1025
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1026
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1027
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1028
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u0627\u0644\u0645\u0639\u0631\u0636"

    .line 1029
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41700000    # 15.0f

    .line 1030
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1031
    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-static {v5, v0}, Lcom/cloverchat/app/Faces;->face(Landroid/content/Context;Z)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v0, -0x120a0c

    .line 1032
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1033
    new-instance v0, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u0643\u0644 \u0627\u0644\u0635\u0648\u0631 \u0648\u0627\u0644\u0641\u064a\u062f\u064a\u0648"

    .line 1034
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41300000    # 11.0f

    .line 1035
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1036
    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-static {v5, v2}, Lcom/cloverchat/app/Faces;->face(Landroid/content/Context;Z)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v5, -0x5e4b4a

    .line 1037
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1038
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1039
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1040
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v0, v2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1041
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->grid:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    .line 1042
    invoke-direct {v2, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1041
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1043
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->relayout()V

    return-void
.end method

.method private camFail(Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x0

    .line 991
    iput-boolean p1, p0, Lcom/cloverchat/app/AttachSheet;->cameraUp:Z

    .line 992
    iget-boolean p1, p0, Lcom/cloverchat/app/AttachSheet;->finished:Z

    if-eqz p1, :cond_0

    return-void

    .line 996
    :cond_0
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->closeCamera()V

    return-void
.end method

.method private chip(Ljava/lang/String;Z)Landroid/view/View;
    .locals 3

    .line 381
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 382
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41500000    # 13.0f

    .line 383
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 384
    iget-object p1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/cloverchat/app/Faces;->face(Landroid/content/Context;Z)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p2, :cond_0

    const p1, -0xf2e6ea

    goto :goto_0

    :cond_0
    const p1, -0x120a0c

    .line 385
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x11

    .line 386
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    if-eqz p2, :cond_1

    const/4 p1, -0x1

    goto :goto_1

    :cond_1
    const/high16 p1, 0x66000000

    :goto_1
    const/high16 p2, 0x41900000    # 18.0f

    .line 387
    invoke-direct {p0, p2}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1, v1}, Lcom/cloverchat/app/AttachSheet;->round(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 388
    invoke-direct {p0, p2}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result p1

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result p2

    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v1

    invoke-virtual {v0, p1, v2, p2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private static circle(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 176
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x1

    .line 177
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 178
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-lez p2, :cond_0

    .line 180
    invoke-virtual {v0, p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method public static classicPicker(Landroid/app/Activity;)Landroid/content/Intent;
    .locals 3

    const-string v0, "image/*"

    .line 1204
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_0

    .line 1205
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.provider.action.PICK_IMAGES"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1206
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1207
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    return-object v1

    .line 1213
    :catchall_0
    :cond_0
    new-instance p0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {p0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1214
    invoke-virtual {p0, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.category.OPENABLE"

    .line 1215
    invoke-virtual {p0, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    return-object p0
.end method

.method private closeCamera()V
    .locals 2

    .line 587
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const/4 v0, 0x0

    .line 588
    iput-boolean v0, p0, Lcom/cloverchat/app/AttachSheet;->cameraUp:Z

    .line 590
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->provider:Landroidx/camera/lifecycle/ProcessCameraProvider;

    if-eqz v0, :cond_0

    .line 591
    invoke-virtual {v0}, Landroidx/camera/lifecycle/ProcessCameraProvider;->unbindAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private compact()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private compactH()I
    .locals 3

    .line 1000
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->panelBaseH()I

    move-result v0

    .line 1001
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->strip:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->strip:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-lez v1, :cond_0

    const/high16 v1, 0x42900000    # 72.0f

    .line 1002
    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    :cond_0
    return v0
.end method

.method private static copyToCache(Landroid/app/Activity;Landroid/net/Uri;)Landroid/net/Uri;
    .locals 6

    const/4 v0, 0x0

    .line 514
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    .line 515
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "shot_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ".jpg"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 514
    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 516
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-nez p1, :cond_0

    return-object v0

    .line 520
    :cond_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v3, 0x2000

    new-array v3, v3, [B

    .line 523
    :goto_0
    invoke-virtual {p1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-gtz v4, :cond_2

    .line 526
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 527
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 528
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-gtz p1, :cond_1

    return-object v0

    :cond_1
    const-string p1, "com.cloverchat.app.fileprovider"

    .line 531
    invoke-static {p0, p1, v1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 v5, 0x0

    .line 524
    invoke-virtual {v2, v3, v5, v4}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "AttachSheet"

    const-string v1, "copy to cache failed"

    .line 533
    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private corner(I)Landroid/widget/FrameLayout$LayoutParams;
    .locals 3

    .line 611
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x42300000    # 44.0f

    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v1

    invoke-direct {v0, v2, v1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 612
    invoke-direct {p0, p1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/high16 p1, 0x41200000    # 10.0f

    .line 613
    invoke-direct {p0, p1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 614
    invoke-direct {p0, p1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    return-object v0
.end method

.method private corner4(I)Landroid/widget/FrameLayout$LayoutParams;
    .locals 3

    .line 393
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x42400000    # 48.0f

    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v1

    invoke-direct {v0, v2, v1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 394
    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const v2, 0x800003

    and-int/2addr p1, v2

    if-eqz p1, :cond_0

    .line 396
    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    goto :goto_0

    .line 398
    :cond_0
    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    :goto_0
    return-object v0
.end method

.method public static current()Lcom/cloverchat/app/AttachSheet;
    .locals 1

    .line 157
    sget-object v0, Lcom/cloverchat/app/AttachSheet;->live:Lcom/cloverchat/app/AttachSheet;

    return-object v0
.end method

.method private deliver(Landroid/net/Uri;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 1243
    :cond_0
    invoke-virtual {p0}, Lcom/cloverchat/app/AttachSheet;->dismiss()V

    .line 1245
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1246
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1247
    iget-object p1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1}, Lcom/cloverchat/app/AttachSheet;->resultMethod(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    .line 1249
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1250
    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    iget v4, p0, Lcom/cloverchat/app/AttachSheet;->req:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    const/4 v1, 0x2

    aput-object v0, v3, v1

    invoke-virtual {p1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method private deliverNothing()V
    .locals 6

    .line 1258
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->resultMethod(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 1260
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1261
    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    iget v4, p0, Lcom/cloverchat/app/AttachSheet;->req:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const/4 v4, 0x2

    aput-object v1, v3, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static deliverTo(Landroid/app/Activity;Landroid/net/Uri;)V
    .locals 7

    .line 541
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 542
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 543
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Lcom/cloverchat/app/AttachSheet;->resultMethod(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const-string v2, "AttachSheet"

    .line 544
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "capture deliver: handler="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, " to="

    .line 545
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " uri="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 544
    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v1, :cond_1

    .line 547
    invoke-virtual {v1, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const/4 p1, 0x3

    new-array p1, p1, [Ljava/lang/Object;

    .line 548
    sget v2, Lcom/cloverchat/app/AttachSheet;->pendingReq:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, p1, v4

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, p1, v5

    const/4 v2, 0x2

    aput-object v0, p1, v2

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private dragOn(Landroid/view/View;)V
    .locals 1

    .line 722
    new-instance v0, Lcom/cloverchat/app/AttachSheet$11;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/AttachSheet$11;-><init>(Lcom/cloverchat/app/AttachSheet;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private flipButton(I)Landroid/view/View;
    .locals 3

    .line 663
    new-instance p1, Landroid/view/View;

    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {p1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x40000000    # 2.0f

    .line 664
    invoke-direct {p0, v0}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v0

    const v1, 0x33ffffff

    const/4 v2, -0x1

    invoke-static {v1, v2, v0}, Lcom/cloverchat/app/AttachSheet;->circle(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method private galleryButton(I)Landroid/view/View;
    .locals 5

    .line 648
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 649
    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v1

    const v2, 0x33ffffff

    const/4 v3, -0x1

    invoke-static {v2, v3, v1}, Lcom/cloverchat/app/AttachSheet;->circle(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 650
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 651
    new-instance v2, Lcom/cloverchat/app/AttachSheet$GridGlyph;

    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v2, v3}, Lcom/cloverchat/app/AttachSheet$GridGlyph;-><init>(Landroid/content/Context;)V

    .line 652
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    div-int/lit8 p1, p1, 0x2

    const/16 v4, 0x11

    invoke-direct {v3, p1, p1, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 653
    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 654
    new-instance p1, Lcom/cloverchat/app/AttachSheet$10;

    invoke-direct {p1, p0}, Lcom/cloverchat/app/AttachSheet$10;-><init>(Lcom/cloverchat/app/AttachSheet;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private growTo(I)V
    .locals 8

    .line 774
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v5, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 775
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 776
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->ui:Landroid/os/Handler;

    new-instance v7, Lcom/cloverchat/app/AttachSheet$12;

    move-object v1, v7

    move-object v2, p0

    move v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/cloverchat/app/AttachSheet$12;-><init>(Lcom/cloverchat/app/AttachSheet;JII)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private hasCamera()Z
    .locals 3

    const/4 v0, 0x0

    .line 870
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_0

    .line 871
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    const-string v2, "android.permission.CAMERA"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x1

    :catchall_0
    return v0
.end method

.method static hasCameraApp()Z
    .locals 7

    const-string v0, "AttachSheet"

    const/4 v1, 0x1

    .line 430
    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 431
    invoke-static {}, Lcom/cloverchat/app/AttachSheet;->act()Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 432
    invoke-virtual {v2, v3}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 435
    :goto_0
    :try_start_1
    invoke-virtual {v3, v2, v5}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_1

    :catchall_0
    const/4 v2, 0x0

    goto :goto_1

    .line 436
    :cond_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 439
    :goto_1
    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "camera check: resolve="

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, " query="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " sdk="

    .line 440
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 439
    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v4, :cond_2

    if-gtz v2, :cond_2

    return v5

    :cond_2
    return v1

    :catchall_1
    move-exception v2

    const-string v3, "camera check failed, showing the tile"

    .line 445
    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method private hasMedia()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private iconButton(Ljava/lang/String;I)Landroid/view/View;
    .locals 1

    .line 619
    new-instance p2, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {p2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 620
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41b00000    # 22.0f

    .line 621
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, -0x1

    .line 622
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x11

    .line 623
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 624
    new-instance p1, Lcom/cloverchat/app/AttachSheet$8;

    invoke-direct {p1, p0}, Lcom/cloverchat/app/AttachSheet$8;-><init>(Lcom/cloverchat/app/AttachSheet;)V

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method

.method private loadStrip()V
    .locals 10

    .line 1054
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->strip:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1055
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->recent:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1056
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->hasMedia()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x8

    const/4 v1, 0x0

    .line 1061
    :try_start_0
    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v5, v2, [Ljava/lang/String;

    const-string v2, "_id"

    aput-object v2, v5, v1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v8, "date_added DESC"

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_0
    if-eqz v2, :cond_2

    .line 1064
    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet;->recent:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v3, v0, :cond_1

    goto :goto_1

    .line 1065
    :cond_1
    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet;->recent:Ljava/util/List;

    sget-object v4, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-interface {v2, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-static {v4, v5, v6}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz v2, :cond_3

    .line 1072
    :goto_2
    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    nop

    goto :goto_3

    :catchall_1
    const/4 v2, 0x0

    .line 1068
    :catchall_2
    :try_start_3
    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet;->recent:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    :goto_3
    const/4 v2, 0x0

    .line 1077
    :goto_4
    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet;->recent:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    if-lt v2, v3, :cond_7

    .line 1093
    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet;->strip:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-lez v3, :cond_4

    const/4 v0, 0x0

    :cond_4
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1094
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camStrip:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_6

    .line 1095
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    .line 1096
    :goto_5
    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet;->recent:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_5

    goto :goto_6

    .line 1097
    :cond_5
    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet;->recent:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    .line 1098
    new-instance v3, Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v3, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1099
    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1100
    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->outline(Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1101
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42900000    # 72.0f

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v7

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v8

    invoke-direct {v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1102
    invoke-direct {p0, v4}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1103
    new-instance v7, Lcom/cloverchat/app/AttachSheet$21;

    invoke-direct {v7, p0, v2}, Lcom/cloverchat/app/AttachSheet$21;-><init>(Lcom/cloverchat/app/AttachSheet;Landroid/net/Uri;)V

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1109
    iget-object v7, p0, Lcom/cloverchat/app/AttachSheet;->camStrip:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1110
    invoke-direct {p0, v6}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v5

    invoke-direct {p0, v2, v3, v5}, Lcom/cloverchat/app/AttachSheet;->thumb(Landroid/net/Uri;Landroid/widget/ImageView;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 1113
    :cond_6
    :goto_6
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->relayout()V

    return-void

    .line 1078
    :cond_7
    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet;->recent:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;

    .line 1079
    new-instance v5, Landroid/widget/ImageView;

    iget-object v6, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1080
    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1081
    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->outline(Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1082
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42800000    # 64.0f

    invoke-direct {p0, v7}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v9

    invoke-direct {v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1083
    invoke-direct {p0, v4}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v4

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1084
    new-instance v4, Lcom/cloverchat/app/AttachSheet$20;

    invoke-direct {v4, p0, v3}, Lcom/cloverchat/app/AttachSheet$20;-><init>(Lcom/cloverchat/app/AttachSheet;Landroid/net/Uri;)V

    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1090
    iget-object v4, p0, Lcom/cloverchat/app/AttachSheet;->strip:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1091
    invoke-direct {p0, v7}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v4

    invoke-direct {p0, v3, v5, v4}, Lcom/cloverchat/app/AttachSheet;->thumb(Landroid/net/Uri;Landroid/widget/ImageView;I)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_4

    :catchall_3
    move-exception v0

    if-eqz v2, :cond_8

    .line 1072
    :try_start_4
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 1076
    :catchall_4
    :cond_8
    throw v0
.end method

.method private makeHandle()Landroid/view/View;
    .locals 6

    .line 669
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 670
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x40000000    # 2.0f

    .line 671
    invoke-direct {p0, v2}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x66c5d8d6

    invoke-static {v3, v2}, Lcom/cloverchat/app/AttachSheet;->round(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 672
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x42000000    # 32.0f

    invoke-direct {p0, v3}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v4

    const/16 v5, 0x31

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 673
    invoke-direct {p0, v3}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 674
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 675
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x41c00000    # 24.0f

    .line 676
    invoke-direct {p0, v2}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 675
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 677
    invoke-direct {p0, v0}, Lcom/cloverchat/app/AttachSheet;->dragOn(Landroid/view/View;)V

    return-object v0
.end method

.method public static open(Landroid/app/Activity;IZ)Lcom/cloverchat/app/AttachSheet;
    .locals 1

    .line 143
    new-instance v0, Lcom/cloverchat/app/AttachSheet;

    invoke-direct {v0, p0, p1, p2}, Lcom/cloverchat/app/AttachSheet;-><init>(Landroid/app/Activity;IZ)V

    .line 144
    invoke-direct {v0}, Lcom/cloverchat/app/AttachSheet;->attach()V

    return-object v0
.end method

.method public static openAvatar(Landroid/app/Activity;)Lcom/cloverchat/app/AttachSheet;
    .locals 2

    const/16 v0, 0xbb9

    const/4 v1, 0x1

    .line 153
    invoke-static {p0, v0, v1}, Lcom/cloverchat/app/AttachSheet;->open(Landroid/app/Activity;IZ)Lcom/cloverchat/app/AttachSheet;

    move-result-object p0

    return-object p0
.end method

.method public static openChat(Landroid/app/Activity;)Lcom/cloverchat/app/AttachSheet;
    .locals 2

    const/16 v0, 0x3e9

    const/4 v1, 0x0

    .line 149
    invoke-static {p0, v0, v1}, Lcom/cloverchat/app/AttachSheet;->open(Landroid/app/Activity;IZ)Lcom/cloverchat/app/AttachSheet;

    move-result-object p0

    return-object p0
.end method

.method private outline(Z)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 1117
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0xdfc9c4

    .line 1118
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 1119
    invoke-direct {p0, v1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p1, :cond_0

    const/high16 p1, 0x40000000    # 2.0f

    .line 1121
    invoke-direct {p0, p1}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result p1

    const v1, -0xaa1663

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method private panelBaseH()I
    .locals 1

    const/high16 v0, 0x42100000    # 36.0f

    .line 1163
    invoke-direct {p0, v0}, Lcom/cloverchat/app/AttachSheet;->dp(F)I

    move-result v0

    return v0
.end method

.method private panelH()I
    .locals 1

    .line 1167
    iget v0, p0, Lcom/cloverchat/app/AttachSheet;->panelHpx:I

    return v0
.end method

.method private relayout()V
    .locals 2

    .line 1176
    iget-boolean v0, p0, Lcom/cloverchat/app/AttachSheet;->finished:Z

    if-eqz v0, :cond_0

    return-void

    .line 1179
    :cond_0
    iget v0, p0, Lcom/cloverchat/app/AttachSheet;->panelHpx:I

    invoke-direct {p0, v0}, Lcom/cloverchat/app/AttachSheet;->setPanelHeight(I)V

    .line 1180
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camTile:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 1181
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1183
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->grid:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    const/16 v1, 0x8

    .line 1184
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method private requestCamera()V
    .locals 2

    .line 888
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    .line 889
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->bindCamera()V

    return-void

    :cond_0
    const-string v0, "no permission"

    .line 892
    invoke-direct {p0, v0}, Lcom/cloverchat/app/AttachSheet;->camFail(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    .line 896
    iput v0, p0, Lcom/cloverchat/app/AttachSheet;->permTries:I

    .line 897
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->waitPermission()V

    :catchall_0
    return-void
.end method

.method private static resultMethod(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    :goto_0
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    :try_start_0
    const-string v0, "onActivityResult"

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Class;

    .line 1270
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-class v2, Landroid/content/Intent;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1268
    :catchall_0
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0
.end method

.method private static round(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 169
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 170
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 171
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private scrim(Z)Landroid/view/View;
    .locals 5

    .line 371
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 372
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    if-eqz p1, :cond_0

    .line 373
    sget-object p1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    goto :goto_0

    :cond_0
    sget-object p1, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    :goto_0
    const/4 v2, 0x2

    new-array v2, v2, [I

    const/4 v3, 0x0

    const/high16 v4, -0x4d000000

    aput v4, v2, v3

    .line 372
    invoke-direct {v1, p1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 375
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private selector()Landroidx/camera/core/CameraSelector;
    .locals 1

    .line 927
    iget-boolean v0, p0, Lcom/cloverchat/app/AttachSheet;->front:Z

    if-eqz v0, :cond_0

    sget-object v0, Landroidx/camera/core/CameraSelector;->DEFAULT_FRONT_CAMERA:Landroidx/camera/core/CameraSelector;

    goto :goto_0

    :cond_0
    sget-object v0, Landroidx/camera/core/CameraSelector;->DEFAULT_BACK_CAMERA:Landroidx/camera/core/CameraSelector;

    :goto_0
    return-object v0
.end method

.method private setPanelHeight(I)V
    .locals 2

    .line 747
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 748
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v1, p1, :cond_0

    .line 749
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 750
    iget-object p1, p0, Lcom/cloverchat/app/AttachSheet;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method private shoot()V
    .locals 6

    const-string v0, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u0641\u062a\u062d \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    .line 958
    :try_start_0
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->capture:Landroidx/camera/core/ImageCapture;

    if-nez v1, :cond_0

    .line 959
    invoke-direct {p0, v0}, Lcom/cloverchat/app/AttachSheet;->camFail(Ljava/lang/String;)V

    return-void

    .line 962
    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "attach_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ".jpg"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 964
    new-instance v2, Landroidx/camera/core/ImageCapture$OutputFileOptions$Builder;

    invoke-direct {v2, v1}, Landroidx/camera/core/ImageCapture$OutputFileOptions$Builder;-><init>(Ljava/io/File;)V

    invoke-virtual {v2}, Landroidx/camera/core/ImageCapture$OutputFileOptions$Builder;->build()Landroidx/camera/core/ImageCapture$OutputFileOptions;

    move-result-object v2

    .line 965
    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet;->shutter:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const v4, 0x3f6147ae    # 0.88f

    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const-wide/16 v4, 0x5a

    invoke-virtual {v3, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    new-instance v4, Lcom/cloverchat/app/AttachSheet$17;

    invoke-direct {v4, p0}, Lcom/cloverchat/app/AttachSheet$17;-><init>(Lcom/cloverchat/app/AttachSheet;)V

    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 969
    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 970
    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet;->capture:Landroidx/camera/core/ImageCapture;

    iget-object v4, p0, Lcom/cloverchat/app/AttachSheet;->main:Ljava/util/concurrent/Executor;

    .line 971
    new-instance v5, Lcom/cloverchat/app/AttachSheet$18;

    invoke-direct {v5, p0, v1}, Lcom/cloverchat/app/AttachSheet$18;-><init>(Lcom/cloverchat/app/AttachSheet;Ljava/io/File;)V

    .line 970
    invoke-virtual {v3, v2, v4, v5}, Landroidx/camera/core/ImageCapture;->takePicture(Landroidx/camera/core/ImageCapture$OutputFileOptions;Ljava/util/concurrent/Executor;Landroidx/camera/core/ImageCapture$OnImageSavedCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 985
    :catchall_0
    invoke-direct {p0, v0}, Lcom/cloverchat/app/AttachSheet;->camFail(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static shoot(Landroid/app/Activity;I)V
    .locals 6

    const-string v0, "android.media.action.IMAGE_CAPTURE"

    .line 557
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 558
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_2

    .line 562
    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {v5, v1, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 563
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lez v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    move v2, v3

    goto :goto_2

    :catchall_0
    nop

    :cond_2
    :goto_2
    if-nez v2, :cond_3

    .line 568
    :try_start_2
    invoke-static {p0}, Lcom/cloverchat/app/AttachSheet;->classicPicker(Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 571
    :cond_3
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "capture_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ".jpg"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "com.cloverchat.app.fileprovider"

    .line 572
    invoke-static {p0, v2, v1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    .line 573
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "output"

    .line 574
    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v0, 0x3

    .line 575
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 576
    sput-object v1, Lcom/cloverchat/app/AttachSheet;->pendingCapture:Landroid/net/Uri;

    .line 577
    sput p1, Lcom/cloverchat/app/AttachSheet;->pendingReq:I

    .line 578
    invoke-static {p0}, Lcom/cloverchat/app/AttachSheet;->watchCapture(Landroid/app/Activity;)V

    .line 579
    invoke-virtual {p0, v2, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    const/4 p0, 0x0

    .line 581
    sput-object p0, Lcom/cloverchat/app/AttachSheet;->pendingCapture:Landroid/net/Uri;

    :goto_3
    return-void
.end method

.method private showCamera()V
    .locals 5

    .line 406
    :try_start_0
    invoke-static {}, Lcom/cloverchat/app/AttachSheet;->hasCameraApp()Z

    move-result v0

    if-nez v0, :cond_0

    .line 408
    invoke-virtual {p0}, Lcom/cloverchat/app/AttachSheet;->openPicker()V

    return-void

    .line 411
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    .line 412
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "capture_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ".jpg"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 413
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    const-string v2, "com.cloverchat.app.fileprovider"

    invoke-static {v0, v2, v1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 414
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "output"

    .line 415
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v2, 0x3

    .line 416
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 417
    sput-object v0, Lcom/cloverchat/app/AttachSheet;->pendingCapture:Landroid/net/Uri;

    .line 418
    iget v0, p0, Lcom/cloverchat/app/AttachSheet;->req:I

    sput v0, Lcom/cloverchat/app/AttachSheet;->pendingReq:I

    .line 419
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->watchCapture(Landroid/app/Activity;)V

    .line 420
    invoke-virtual {p0}, Lcom/cloverchat/app/AttachSheet;->dismiss()V

    .line 421
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    iget v2, p0, Lcom/cloverchat/app/AttachSheet;->req:I

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 423
    sput-object v0, Lcom/cloverchat/app/AttachSheet;->pendingCapture:Landroid/net/Uri;

    :goto_0
    return-void
.end method

.method private snap()V
    .locals 3

    .line 755
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget v1, p0, Lcom/cloverchat/app/AttachSheet;->collapsedH:I

    iget v2, p0, Lcom/cloverchat/app/AttachSheet;->fullH:I

    add-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    if-lt v0, v1, :cond_0

    .line 756
    invoke-virtual {p0}, Lcom/cloverchat/app/AttachSheet;->expand()V

    goto :goto_0

    .line 758
    :cond_0
    invoke-virtual {p0}, Lcom/cloverchat/app/AttachSheet;->collapse()V

    :goto_0
    return-void
.end method

.method private startCameraFlow()V
    .locals 2

    .line 856
    :try_start_0
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->hasCamera()Z

    move-result v0

    if-nez v0, :cond_0

    .line 857
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->askPermissions()V

    return-void

    .line 860
    :cond_0
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->bindCamera()V

    .line 861
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camNote:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 862
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->requestCamera()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string v0, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u0641\u062a\u062d \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    .line 864
    invoke-direct {p0, v0}, Lcom/cloverchat/app/AttachSheet;->camFail(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private startMediaFlow()V
    .locals 4

    .line 832
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    .line 833
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->loadStrip()V

    return-void

    .line 838
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->hasMedia()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    return-void

    .line 844
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cloverchat/app/AttachSheet$14;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/AttachSheet$14;-><init>(Lcom/cloverchat/app/AttachSheet;)V

    const-wide/16 v2, 0x2bc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :catchall_0
    return-void
.end method

.method private switchButton()Landroid/view/View;
    .locals 2

    .line 633
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "\u27f3"

    .line 634
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41c00000    # 24.0f

    .line 635
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, -0x1

    .line 636
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v1, 0x11

    .line 637
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 638
    new-instance v1, Lcom/cloverchat/app/AttachSheet$9;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/AttachSheet$9;-><init>(Lcom/cloverchat/app/AttachSheet;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private thumb(Landroid/net/Uri;Landroid/widget/ImageView;I)V
    .locals 2

    .line 1127
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cloverchat/app/AttachSheet$22;

    invoke-direct {v1, p0, p1, p3, p2}, Lcom/cloverchat/app/AttachSheet$22;-><init>(Lcom/cloverchat/app/AttachSheet;Landroid/net/Uri;ILandroid/widget/ImageView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1158
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private titleFor()Ljava/lang/CharSequence;
    .locals 5

    const-string v0, ""

    .line 682
    iget-boolean v1, p0, Lcom/cloverchat/app/AttachSheet;->avatar:Z

    if-eqz v1, :cond_0

    const-string v0, "\u0635\u0648\u0631\u0629 \u0627\u0644\u0628\u0631\u0648\u0641\u0627\u064a\u0644"

    return-object v0

    .line 687
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "peerName"

    const-string v3, "id"

    iget-object v4, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    .line 688
    :cond_1
    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-virtual {v2, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 689
    :goto_0
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_2

    .line 690
    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    .line 696
    :cond_2
    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_3

    const-string v0, "\u0625\u0644\u0649 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629"

    return-object v0

    .line 699
    :cond_3
    new-instance v1, Landroid/text/SpannableStringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0625\u0644\u0649 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 700
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    const v2, -0x5e4b4a

    invoke-direct {v0, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/4 v2, 0x4

    const/16 v3, 0x21

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4, v2, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    return-object v1
.end method

.method private toggleFlash()V
    .locals 6

    .line 599
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->provider:Landroidx/camera/lifecycle/ProcessCameraProvider;

    if-nez v0, :cond_0

    return-void

    .line 603
    :cond_0
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->selector()Landroidx/camera/core/CameraSelector;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Landroidx/camera/core/UseCase;

    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet;->preview:Landroidx/camera/core/Preview;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget-object v3, p0, Lcom/cloverchat/app/AttachSheet;->capture:Landroidx/camera/core/ImageCapture;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    .line 602
    invoke-virtual {v0, p0, v1, v2}, Landroidx/camera/lifecycle/ProcessCameraProvider;->bindToLifecycle(Landroidx/lifecycle/LifecycleOwner;Landroidx/camera/core/CameraSelector;[Landroidx/camera/core/UseCase;)Landroidx/camera/core/Camera;

    move-result-object v0

    .line 604
    iget-boolean v1, p0, Lcom/cloverchat/app/AttachSheet;->torch:Z

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x1

    :goto_0
    iput-boolean v4, p0, Lcom/cloverchat/app/AttachSheet;->torch:Z

    .line 605
    invoke-interface {v0}, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;

    move-result-object v0

    iget-boolean v1, p0, Lcom/cloverchat/app/AttachSheet;->torch:Z

    invoke-interface {v0, v1}, Landroidx/camera/core/CameraControl;->enableTorch(Z)Lcom/google/common/util/concurrent/ListenableFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private waitPermission()V
    .locals 4

    .line 901
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/cloverchat/app/AttachSheet$15;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/AttachSheet$15;-><init>(Lcom/cloverchat/app/AttachSheet;)V

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static watchCapture(Landroid/app/Activity;)V
    .locals 2

    .line 459
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    new-instance v1, Lcom/cloverchat/app/AttachSheet$7;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/AttachSheet$7;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public bandHeight()I
    .locals 1

    .line 1380
    iget v0, p0, Lcom/cloverchat/app/AttachSheet;->bandH:I

    return v0
.end method

.method public camStripView()Landroid/widget/LinearLayout;
    .locals 1

    .line 1344
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camStrip:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public cameraBandView()Landroid/view/View;
    .locals 1

    .line 1316
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->band:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public cameraSupported()Z
    .locals 1

    .line 1336
    iget-boolean v0, p0, Lcom/cloverchat/app/AttachSheet;->camOk:Z

    return v0
.end method

.method public cameraTileView()Landroid/view/View;
    .locals 1

    .line 1340
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->camTile:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public collapse()V
    .locals 1

    .line 768
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-direct {p0, v0}, Lcom/cloverchat/app/AttachSheet;->growTo(I)V

    const/4 v0, 0x0

    .line 769
    iput-boolean v0, p0, Lcom/cloverchat/app/AttachSheet;->expanded:Z

    return-void
.end method

.method public collapseNow()V
    .locals 0

    .line 1388
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->relayout()V

    return-void
.end method

.method public collapsedHeight()I
    .locals 1

    .line 1364
    iget v0, p0, Lcom/cloverchat/app/AttachSheet;->sheetH:I

    return v0
.end method

.method public compactHeight()I
    .locals 1

    .line 1376
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->compactH()I

    move-result v0

    return v0
.end method

.method public dismiss()V
    .locals 3

    .line 1278
    iget-boolean v0, p0, Lcom/cloverchat/app/AttachSheet;->finished:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 1281
    iput-boolean v0, p0, Lcom/cloverchat/app/AttachSheet;->finished:Z

    .line 1282
    sget-object v0, Lcom/cloverchat/app/AttachSheet;->live:Lcom/cloverchat/app/AttachSheet;

    const/4 v1, 0x0

    if-ne v0, p0, :cond_1

    .line 1283
    sput-object v1, Lcom/cloverchat/app/AttachSheet;->live:Lcom/cloverchat/app/AttachSheet;

    .line 1286
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->ui:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1290
    :catchall_0
    :try_start_1
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->life:Landroidx/lifecycle/LifecycleRegistry;

    sget-object v2, Landroidx/lifecycle/Lifecycle$State;->DESTROYED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v0, v2}, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1294
    :catchall_1
    :try_start_2
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->provider:Landroidx/camera/lifecycle/ProcessCameraProvider;

    if-eqz v0, :cond_2

    .line 1295
    invoke-virtual {v0}, Landroidx/camera/lifecycle/ProcessCameraProvider;->unbindAll()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1299
    :catchall_2
    :cond_2
    iput-object v1, p0, Lcom/cloverchat/app/AttachSheet;->provider:Landroidx/camera/lifecycle/ProcessCameraProvider;

    .line 1300
    iput-object v1, p0, Lcom/cloverchat/app/AttachSheet;->capture:Landroidx/camera/core/ImageCapture;

    .line 1301
    iput-object v1, p0, Lcom/cloverchat/app/AttachSheet;->preview:Landroidx/camera/core/Preview;

    .line 1303
    :try_start_3
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 1305
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    :cond_3
    return-void
.end method

.method public expand()V
    .locals 1

    .line 763
    iget v0, p0, Lcom/cloverchat/app/AttachSheet;->fullH:I

    invoke-direct {p0, v0}, Lcom/cloverchat/app/AttachSheet;->growTo(I)V

    const/4 v0, 0x1

    .line 764
    iput-boolean v0, p0, Lcom/cloverchat/app/AttachSheet;->expanded:Z

    return-void
.end method

.method public expandNow()V
    .locals 0

    .line 1384
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->relayout()V

    return-void
.end method

.method public expandedHeight()I
    .locals 1

    .line 1368
    iget v0, p0, Lcom/cloverchat/app/AttachSheet;->sheetH:I

    return v0
.end method

.method public getLifecycle()Landroidx/lifecycle/Lifecycle;
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->life:Landroidx/lifecycle/LifecycleRegistry;

    return-object v0
.end method

.method public gridKind()I
    .locals 1

    .line 1352
    iget v0, p0, Lcom/cloverchat/app/AttachSheet;->gridKind:I

    return v0
.end method

.method public gridView()Landroid/widget/FrameLayout;
    .locals 1

    .line 1348
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->grid:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public isExpanded()Z
    .locals 1

    .line 1356
    iget-boolean v0, p0, Lcom/cloverchat/app/AttachSheet;->expanded:Z

    return v0
.end method

.method public onComplete()V
    .locals 0

    .line 1230
    invoke-virtual {p0}, Lcom/cloverchat/app/AttachSheet;->dismiss()V

    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 1234
    iget-boolean p1, p0, Lcom/cloverchat/app/AttachSheet;->finished:Z

    if-nez p1, :cond_0

    iget p1, p0, Lcom/cloverchat/app/AttachSheet;->gridKind:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 1235
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->buildGrid()V

    :cond_0
    return-void
.end method

.method public onPicked(Landroid/net/Uri;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 1225
    invoke-direct {p0, p1}, Lcom/cloverchat/app/AttachSheet;->deliver(Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method public onReady()V
    .locals 1

    const/4 v0, 0x1

    .line 1220
    iput-boolean v0, p0, Lcom/cloverchat/app/AttachSheet;->embeddedReady:Z

    return-void
.end method

.method public openPicker()V
    .locals 3

    .line 1189
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/AttachSheet;->classicPicker(Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object v0

    .line 1190
    invoke-virtual {p0}, Lcom/cloverchat/app/AttachSheet;->dismiss()V

    .line 1192
    :try_start_0
    iget-object v1, p0, Lcom/cloverchat/app/AttachSheet;->act:Landroid/app/Activity;

    iget v2, p0, Lcom/cloverchat/app/AttachSheet;->req:I

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1194
    :catchall_0
    invoke-direct {p0}, Lcom/cloverchat/app/AttachSheet;->deliverNothing()V

    :goto_0
    return-void
.end method

.method public panelHeight()I
    .locals 1

    .line 1360
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    return v0
.end method

.method public previewView()Landroidx/camera/view/PreviewView;
    .locals 1

    .line 1320
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->previewView:Landroidx/camera/view/PreviewView;

    return-object v0
.end method

.method public rootView()Landroid/view/View;
    .locals 1

    .line 1312
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->root:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public sheetHeight()I
    .locals 1

    .line 1372
    iget v0, p0, Lcom/cloverchat/app/AttachSheet;->sheetH:I

    return v0
.end method

.method public shutterView()Landroid/view/View;
    .locals 1

    .line 1328
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->shutter:Landroid/view/View;

    return-object v0
.end method

.method public stripView()Landroid/widget/LinearLayout;
    .locals 1

    .line 1332
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->strip:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public titleView()Landroid/widget/TextView;
    .locals 1

    .line 1324
    iget-object v0, p0, Lcom/cloverchat/app/AttachSheet;->title:Landroid/widget/TextView;

    return-object v0
.end method

.method public toggle()V
    .locals 1

    .line 805
    iget-boolean v0, p0, Lcom/cloverchat/app/AttachSheet;->expanded:Z

    if-eqz v0, :cond_0

    .line 806
    invoke-virtual {p0}, Lcom/cloverchat/app/AttachSheet;->collapse()V

    goto :goto_0

    .line 808
    :cond_0
    invoke-virtual {p0}, Lcom/cloverchat/app/AttachSheet;->expand()V

    :goto_0
    return-void
.end method
