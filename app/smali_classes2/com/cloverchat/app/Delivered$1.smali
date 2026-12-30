.class Lcom/cloverchat/app/Delivered$1;
.super Ljava/lang/Object;
.source "Delivered.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Delivered;->mark(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$c:Landroid/content/Context;

.field private final synthetic val$chatId:Ljava/lang/String;

.field private final synthetic val$mid:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/cloverchat/app/Delivered$1;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lcom/cloverchat/app/Delivered$1;->val$chatId:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/Delivered$1;->val$mid:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 28
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/Delivered$1;->val$c:Landroid/content/Context;

    iget-object v1, p0, Lcom/cloverchat/app/Delivered$1;->val$chatId:Ljava/lang/String;

    iget-object v2, p0, Lcom/cloverchat/app/Delivered$1;->val$mid:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/cloverchat/app/Delivered;->access$0(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
