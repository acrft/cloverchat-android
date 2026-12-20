.class Lcom/alamchat/app/AttachSheet$10;
.super Ljava/lang/Object;
.source "AttachSheet.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alamchat/app/AttachSheet;->galleryButton(I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/alamchat/app/AttachSheet;


# direct methods
.method constructor <init>(Lcom/alamchat/app/AttachSheet;)V
    .locals 0

    .line 654
    iput-object p1, p0, Lcom/alamchat/app/AttachSheet$10;->this$0:Lcom/alamchat/app/AttachSheet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 656
    iget-object p1, p0, Lcom/alamchat/app/AttachSheet$10;->this$0:Lcom/alamchat/app/AttachSheet;

    invoke-virtual {p1}, Lcom/alamchat/app/AttachSheet;->openPicker()V

    return-void
.end method
