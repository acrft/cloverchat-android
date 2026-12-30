.class public final Lcom/cloverchat/app/EmbeddedGrid;
.super Ljava/lang/Object;
.source "EmbeddedGrid.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static make(Landroid/content/Context;Lcom/cloverchat/app/GridSink;)Landroid/view/View;
    .locals 2

    .line 23
    new-instance v0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;

    invoke-direct {v0, p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;-><init>(Landroid/content/Context;)V

    .line 24
    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    .line 25
    invoke-direct {p0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 24
    invoke-virtual {v0, p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 27
    new-instance p0, Lcom/cloverchat/app/EmbeddedGrid$1;

    invoke-direct {p0, p1}, Lcom/cloverchat/app/EmbeddedGrid$1;-><init>(Lcom/cloverchat/app/GridSink;)V

    .line 26
    invoke-virtual {v0, p0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->addEmbeddedPhotoPickerStateChangeListener(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;)V

    return-object v0
.end method
