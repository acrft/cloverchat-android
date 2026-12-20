.class public interface abstract Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;
.super Ljava/lang/Object;
.source "EmbeddedPhotoPickerView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "EmbeddedPhotoPickerStateChangeListener"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0003\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008f\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H&J\u0016\u0010\t\u001a\u00020\u00032\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bH&J\u0016\u0010\r\u001a\u00020\u00032\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bH&J\u0008\u0010\u000e\u001a\u00020\u0003H&\u00f8\u0001\u0000\u0082\u0002\u0006\n\u0004\u0008!0\u0001\u00a8\u0006\u000f\u00c0\u0006\u0001"
    }
    d2 = {
        "Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;",
        "",
        "onSessionOpened",
        "",
        "newSession",
        "Landroid/widget/photopicker/EmbeddedPhotoPickerSession;",
        "onSessionError",
        "throwable",
        "",
        "onUriPermissionGranted",
        "uris",
        "",
        "Landroid/net/Uri;",
        "onUriPermissionRevoked",
        "onSelectionComplete",
        "photopicker-embedded"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# virtual methods
.method public abstract onSelectionComplete()V
.end method

.method public abstract onSessionError(Ljava/lang/Throwable;)V
.end method

.method public abstract onSessionOpened(Landroid/widget/photopicker/EmbeddedPhotoPickerSession;)V
.end method

.method public abstract onUriPermissionGranted(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onUriPermissionRevoked(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation
.end method
