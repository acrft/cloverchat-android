.class Lcom/cloverchat/app/ProfilePhoto$1;
.super Ljava/lang/Object;
.source "ProfilePhoto.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfilePhoto;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/ProfilePhoto;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ProfilePhoto;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/cloverchat/app/ProfilePhoto$1;->this$0:Lcom/cloverchat/app/ProfilePhoto;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 76
    iget-object p1, p0, Lcom/cloverchat/app/ProfilePhoto$1;->this$0:Lcom/cloverchat/app/ProfilePhoto;

    invoke-virtual {p1}, Lcom/cloverchat/app/ProfilePhoto;->close()V

    return-void
.end method
