.class Lcom/cloverchat/app/AttachSheet$18;
.super Ljava/lang/Object;
.source "AttachSheet.java"

# interfaces
.implements Landroidx/camera/core/ImageCapture$OnImageSavedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AttachSheet;->shoot()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/AttachSheet;

.field private final synthetic val$f:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/AttachSheet;Ljava/io/File;)V
    .locals 0

    .line 971
    iput-object p1, p0, Lcom/cloverchat/app/AttachSheet$18;->this$0:Lcom/cloverchat/app/AttachSheet;

    iput-object p2, p0, Lcom/cloverchat/app/AttachSheet$18;->val$f:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroidx/camera/core/ImageCaptureException;)V
    .locals 1

    .line 981
    iget-object p1, p0, Lcom/cloverchat/app/AttachSheet$18;->this$0:Lcom/cloverchat/app/AttachSheet;

    const-string v0, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u0635\u0648\u0651\u0631"

    invoke-static {p1, v0}, Lcom/cloverchat/app/AttachSheet;->access$26(Lcom/cloverchat/app/AttachSheet;Ljava/lang/String;)V

    return-void
.end method

.method public onImageSaved(Landroidx/camera/core/ImageCapture$OutputFileResults;)V
    .locals 3

    .line 974
    :try_start_0
    iget-object p1, p0, Lcom/cloverchat/app/AttachSheet$18;->this$0:Lcom/cloverchat/app/AttachSheet;

    invoke-static {p1}, Lcom/cloverchat/app/AttachSheet;->access$36(Lcom/cloverchat/app/AttachSheet;)Landroid/app/Activity;

    move-result-object v0

    const-string v1, "com.cloverchat.app.fileprovider"

    iget-object v2, p0, Lcom/cloverchat/app/AttachSheet$18;->val$f:Ljava/io/File;

    invoke-static {v0, v1, v2}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/cloverchat/app/AttachSheet;->access$37(Lcom/cloverchat/app/AttachSheet;Landroid/net/Uri;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 976
    :catchall_0
    iget-object p1, p0, Lcom/cloverchat/app/AttachSheet$18;->this$0:Lcom/cloverchat/app/AttachSheet;

    const-string v0, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u062d\u0641\u0638 \u0627\u0644\u0635\u0648\u0631\u0629"

    invoke-static {p1, v0}, Lcom/cloverchat/app/AttachSheet;->access$26(Lcom/cloverchat/app/AttachSheet;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
