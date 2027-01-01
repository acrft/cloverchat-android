.class Lcom/cloverchat/app/CrashWindow$2;
.super Ljava/lang/Object;
.source "CrashWindow.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/CrashWindow;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/CrashWindow;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/CrashWindow;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/cloverchat/app/CrashWindow$2;->this$0:Lcom/cloverchat/app/CrashWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 75
    iget-object p1, p0, Lcom/cloverchat/app/CrashWindow$2;->this$0:Lcom/cloverchat/app/CrashWindow;

    invoke-virtual {p1}, Lcom/cloverchat/app/CrashWindow;->finish()V

    return-void
.end method
