.class Lcom/cloverchat/app/SearchFocus$1;
.super Ljava/lang/Object;
.source "SearchFocus.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/SearchFocus;->quiet(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/cloverchat/app/SearchFocus$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 25
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/SearchFocus$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/SearchFocus;->access$0(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
