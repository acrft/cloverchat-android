.class Lcom/cloverchat/app/AuthWeb$1;
.super Landroid/webkit/WebViewClient;
.source "AuthWeb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/AuthWeb;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/AuthWeb;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/AuthWeb;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/cloverchat/app/AuthWeb$1;->this$0:Lcom/cloverchat/app/AuthWeb;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 58
    iget-object p1, p0, Lcom/cloverchat/app/AuthWeb$1;->this$0:Lcom/cloverchat/app/AuthWeb;

    invoke-static {p1, p2}, Lcom/cloverchat/app/AuthWeb;->access$0(Lcom/cloverchat/app/AuthWeb;Ljava/lang/String;)Z

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    if-eqz p4, :cond_0

    const-string p1, "https://cloverchat.github.io"

    .line 63
    invoke-virtual {p4, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 64
    iget-object p1, p0, Lcom/cloverchat/app/AuthWeb$1;->this$0:Lcom/cloverchat/app/AuthWeb;

    invoke-static {p1}, Lcom/cloverchat/app/AuthWeb;->access$1(Lcom/cloverchat/app/AuthWeb;)V

    :cond_0
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 1

    .line 53
    iget-object p1, p0, Lcom/cloverchat/app/AuthWeb$1;->this$0:Lcom/cloverchat/app/AuthWeb;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-static {p1, p2}, Lcom/cloverchat/app/AuthWeb;->access$0(Lcom/cloverchat/app/AuthWeb;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 0

    .line 48
    iget-object p1, p0, Lcom/cloverchat/app/AuthWeb$1;->this$0:Lcom/cloverchat/app/AuthWeb;

    invoke-static {p1, p2}, Lcom/cloverchat/app/AuthWeb;->access$0(Lcom/cloverchat/app/AuthWeb;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
