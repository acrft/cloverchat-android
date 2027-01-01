.class Lcom/cloverchat/app/CrashWindow$1;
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

.field private final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/CrashWindow;Ljava/lang/String;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/cloverchat/app/CrashWindow$1;->this$0:Lcom/cloverchat/app/CrashWindow;

    iput-object p2, p0, Lcom/cloverchat/app/CrashWindow$1;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 70
    iget-object p1, p0, Lcom/cloverchat/app/CrashWindow$1;->this$0:Lcom/cloverchat/app/CrashWindow;

    iget-object p2, p0, Lcom/cloverchat/app/CrashWindow$1;->val$text:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/cloverchat/app/CrashWindow;->access$0(Lcom/cloverchat/app/CrashWindow;Ljava/lang/String;)V

    return-void
.end method
