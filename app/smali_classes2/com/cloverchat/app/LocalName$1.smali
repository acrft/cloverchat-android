.class Lcom/cloverchat/app/LocalName$1;
.super Ljava/lang/Object;
.source "LocalName.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LocalName;->banner(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/cloverchat/app/LocalName$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 111
    iget-object p1, p0, Lcom/cloverchat/app/LocalName$1;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/cloverchat/app/LocalName;->ask(Landroid/content/Context;)V

    return-void
.end method
