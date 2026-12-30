.class Lcom/cloverchat/app/SettingsActivity$2;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/SettingsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/SettingsActivity;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lcom/cloverchat/app/SettingsActivity$2;->this$0:Lcom/cloverchat/app/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 248
    :try_start_0
    iget-object p1, p0, Lcom/cloverchat/app/SettingsActivity$2;->this$0:Lcom/cloverchat/app/SettingsActivity;

    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Lcom/cloverchat/app/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 247
    check-cast p1, Landroid/content/ClipboardManager;

    const-string v0, "CloverChat"

    .line 249
    sget-object v1, Lcom/cloverchat/app/Fail;->lastRaw:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 250
    iget-object p1, p0, Lcom/cloverchat/app/SettingsActivity$2;->this$0:Lcom/cloverchat/app/SettingsActivity;

    const-string v0, "\u0627\u062a\u0646\u0633\u062e"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 p1, 0x1

    return p1
.end method
