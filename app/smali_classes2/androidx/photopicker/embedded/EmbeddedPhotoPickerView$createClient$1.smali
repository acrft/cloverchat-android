.class public final Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1;
.super Ljava/lang/Object;
.source "EmbeddedPhotoPickerView.kt"

# interfaces
.implements Landroid/widget/photopicker/EmbeddedPhotoPickerClient;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->createClient()Landroid/widget/photopicker/EmbeddedPhotoPickerClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEmbeddedPhotoPickerView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EmbeddedPhotoPickerView.kt\nandroidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,373:1\n1869#2,2:374\n1869#2,2:376\n1869#2,2:378\n1869#2,2:380\n1869#2,2:382\n*S KotlinDebug\n*F\n+ 1 EmbeddedPhotoPickerView.kt\nandroidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1\n*L\n249#1:374,2\n253#1:376,2\n257#1:378,2\n261#1:380,2\n265#1:382,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000-\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0003\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J\u0016\u0010\t\u001a\u00020\u00032\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bH\u0016J\u0016\u0010\r\u001a\u00020\u00032\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bH\u0016J\u0008\u0010\u000e\u001a\u00020\u0003H\u0016\u00a8\u0006\u000f"
    }
    d2 = {
        "androidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1",
        "Landroid/widget/photopicker/EmbeddedPhotoPickerClient;",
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


# instance fields
.field final synthetic this$0:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;


# direct methods
.method constructor <init>(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;)V
    .locals 0

    iput-object p1, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1;->this$0:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;

    .line 239
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSelectionComplete()V
    .locals 2

    .line 265
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1;->this$0:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;

    invoke-static {v0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->access$getListeners$p(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 382
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;

    .line 265
    invoke-interface {v1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;->onSelectionComplete()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onSessionError(Ljava/lang/Throwable;)V
    .locals 2

    const-string v0, "throwable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 253
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1;->this$0:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;

    invoke-static {v0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->access$getListeners$p(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 376
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;

    .line 253
    invoke-interface {v1, p1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;->onSessionError(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onSessionOpened(Landroid/widget/photopicker/EmbeddedPhotoPickerSession;)V
    .locals 2

    const-string v0, "newSession"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 245
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1;->this$0:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;

    invoke-static {v0, p1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->access$setSession$p(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;Landroid/widget/photopicker/EmbeddedPhotoPickerSession;)V

    .line 246
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1;->this$0:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;

    invoke-static {v0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->access$getSurfaceView$p(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;)Landroid/view/SurfaceView;

    move-result-object v0

    invoke-interface {p1}, Landroid/widget/photopicker/EmbeddedPhotoPickerSession;->getSurfacePackage()Landroid/view/SurfaceControlViewHost$SurfacePackage;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setChildSurfacePackage(Landroid/view/SurfaceControlViewHost$SurfacePackage;)V

    .line 247
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1;->this$0:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;

    invoke-static {v0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->access$getSurfaceView$p(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;)Landroid/view/SurfaceView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setVisibility(I)V

    .line 249
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1;->this$0:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;

    invoke-static {v0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->access$getListeners$p(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 374
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;

    .line 249
    invoke-interface {v1, p1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;->onSessionOpened(Landroid/widget/photopicker/EmbeddedPhotoPickerSession;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onUriPermissionGranted(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    const-string v0, "uris"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 257
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1;->this$0:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;

    invoke-static {v0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->access$getListeners$p(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 378
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;

    .line 257
    invoke-interface {v1, p1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;->onUriPermissionGranted(Ljava/util/List;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onUriPermissionRevoked(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    const-string v0, "uris"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 261
    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$createClient$1;->this$0:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;

    invoke-static {v0}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->access$getListeners$p(Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 380
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;

    .line 261
    invoke-interface {v1, p1}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;->onUriPermissionRevoked(Ljava/util/List;)V

    goto :goto_0

    :cond_0
    return-void
.end method
