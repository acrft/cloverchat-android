.class Lcom/cloverchat/app/EmbeddedGrid$1;
.super Ljava/lang/Object;
.source "EmbeddedGrid.java"

# interfaces
.implements Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$EmbeddedPhotoPickerStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/EmbeddedGrid;->make(Landroid/content/Context;Lcom/cloverchat/app/GridSink;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$sink:Lcom/cloverchat/app/GridSink;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/GridSink;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/cloverchat/app/EmbeddedGrid$1;->val$sink:Lcom/cloverchat/app/GridSink;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSelectionComplete()V
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/cloverchat/app/EmbeddedGrid$1;->val$sink:Lcom/cloverchat/app/GridSink;

    invoke-interface {v0}, Lcom/cloverchat/app/GridSink;->onComplete()V

    return-void
.end method

.method public onSessionError(Ljava/lang/Throwable;)V
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/cloverchat/app/EmbeddedGrid$1;->val$sink:Lcom/cloverchat/app/GridSink;

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-interface {v0, p1}, Lcom/cloverchat/app/GridSink;->onError(Ljava/lang/String;)V

    return-void
.end method

.method public onSessionOpened(Landroid/widget/photopicker/EmbeddedPhotoPickerSession;)V
    .locals 0

    .line 29
    iget-object p1, p0, Lcom/cloverchat/app/EmbeddedGrid$1;->val$sink:Lcom/cloverchat/app/GridSink;

    invoke-interface {p1}, Lcom/cloverchat/app/GridSink;->onReady()V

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

    if-eqz p1, :cond_0

    .line 37
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 38
    iget-object v0, p0, Lcom/cloverchat/app/EmbeddedGrid$1;->val$sink:Lcom/cloverchat/app/GridSink;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    invoke-interface {v0, p1}, Lcom/cloverchat/app/GridSink;->onPicked(Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method public onUriPermissionRevoked(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    return-void
.end method
