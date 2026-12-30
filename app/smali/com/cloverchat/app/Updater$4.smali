.class final Lcom/cloverchat/app/Updater$4;
.super Ljava/lang/Object;
.source "Updater.kt"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/cloverchat/app/Updater$4;->val$activity:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/cloverchat/app/Updater$4;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/Updater;->showBanner(Landroid/app/Activity;)V

    return-void
.end method
