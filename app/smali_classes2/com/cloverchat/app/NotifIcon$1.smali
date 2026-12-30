.class Lcom/cloverchat/app/NotifIcon$1;
.super Ljava/lang/Object;
.source "NotifIcon.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/NotifIcon;->warm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$c:Landroid/content/Context;

.field private final synthetic val$name:Ljava/lang/String;

.field private final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/cloverchat/app/NotifIcon$1;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lcom/cloverchat/app/NotifIcon$1;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/NotifIcon$1;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 75
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/Avatars;->INSTANCE:Lcom/cloverchat/app/Avatars;

    iget-object v1, p0, Lcom/cloverchat/app/NotifIcon$1;->val$c:Landroid/content/Context;

    iget-object v2, p0, Lcom/cloverchat/app/NotifIcon$1;->val$url:Ljava/lang/String;

    iget-object v3, p0, Lcom/cloverchat/app/NotifIcon$1;->val$name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/cloverchat/app/Avatars;->build(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
