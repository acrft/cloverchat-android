.class Lcom/alamchat/app/ProfilePhoto$2;
.super Ljava/lang/Object;
.source "ProfilePhoto.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alamchat/app/ProfilePhoto;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/alamchat/app/ProfilePhoto;


# direct methods
.method constructor <init>(Lcom/alamchat/app/ProfilePhoto;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/alamchat/app/ProfilePhoto$2;->this$0:Lcom/alamchat/app/ProfilePhoto;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 97
    :try_start_0
    iget-object p1, p0, Lcom/alamchat/app/ProfilePhoto$2;->this$0:Lcom/alamchat/app/ProfilePhoto;

    invoke-static {p1}, Lcom/alamchat/app/ProfilePhoto;->access$0(Lcom/alamchat/app/ProfilePhoto;)Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/alamchat/app/BadgeMenu;->open(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
