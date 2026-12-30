.class final Lcom/cloverchat/app/Updater$2;
.super Ljava/lang/Object;
.source "Updater.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final val$activity:Landroid/app/Activity;

.field final val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cloverchat/app/Updater$2;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/Updater$2;->val$tag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/cloverchat/app/Updater$2;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/Updater$2;->val$tag:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cloverchat/app/Updater;->install(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
