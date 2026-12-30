.class Lcom/cloverchat/app/BioLine$1$1;
.super Ljava/lang/Object;
.source "BioLine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/BioLine$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/BioLine$1;

.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$fBio:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/BioLine$1;Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/cloverchat/app/BioLine$1$1;->this$1:Lcom/cloverchat/app/BioLine$1;

    iput-object p2, p0, Lcom/cloverchat/app/BioLine$1$1;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/cloverchat/app/BioLine$1$1;->val$fBio:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/cloverchat/app/BioLine$1$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/BioLine$1$1;->val$fBio:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/BioLine;->access$1(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
