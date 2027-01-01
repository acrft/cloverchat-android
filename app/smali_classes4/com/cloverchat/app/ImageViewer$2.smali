.class Lcom/cloverchat/app/ImageViewer$2;
.super Ljava/lang/Object;
.source "ImageViewer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ImageViewer;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/ImageViewer;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ImageViewer;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/cloverchat/app/ImageViewer$2;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 94
    iget-object p1, p0, Lcom/cloverchat/app/ImageViewer$2;->this$0:Lcom/cloverchat/app/ImageViewer;

    invoke-virtual {p1}, Lcom/cloverchat/app/ImageViewer;->finish()V

    return-void
.end method
