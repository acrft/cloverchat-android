.class Lcom/cloverchat/app/Fail$1;
.super Ljava/lang/Object;
.source "Fail.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Fail;->soon(Landroid/app/Activity;)V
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

    .line 272
    iput-object p1, p0, Lcom/cloverchat/app/Fail$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 274
    iget-object v0, p0, Lcom/cloverchat/app/Fail$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/Fail;->drain(Landroid/app/Activity;)V

    return-void
.end method
