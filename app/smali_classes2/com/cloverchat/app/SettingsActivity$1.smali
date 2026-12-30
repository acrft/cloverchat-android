.class Lcom/cloverchat/app/SettingsActivity$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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

.field private final synthetic val$notifyState:Landroid/widget/TextView;

.field private final synthetic val$perm:Z


# direct methods
.method constructor <init>(Lcom/cloverchat/app/SettingsActivity;Landroid/widget/TextView;Z)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/cloverchat/app/SettingsActivity$1;->this$0:Lcom/cloverchat/app/SettingsActivity;

    iput-object p2, p0, Lcom/cloverchat/app/SettingsActivity$1;->val$notifyState:Landroid/widget/TextView;

    iput-boolean p3, p0, Lcom/cloverchat/app/SettingsActivity$1;->val$perm:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    if-eqz p2, :cond_0

    .line 183
    iget-object p1, p0, Lcom/cloverchat/app/SettingsActivity$1;->this$0:Lcom/cloverchat/app/SettingsActivity;

    invoke-static {p1}, Lcom/cloverchat/app/SettingsActivity;->access$0(Lcom/cloverchat/app/SettingsActivity;)Z

    move-result p1

    if-nez p1, :cond_0

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    if-lt p1, v0, :cond_0

    .line 184
    iget-object p1, p0, Lcom/cloverchat/app/SettingsActivity$1;->this$0:Lcom/cloverchat/app/SettingsActivity;

    invoke-static {p1}, Lcom/cloverchat/app/NotifRow;->granted(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 186
    :try_start_0
    iget-object p1, p0, Lcom/cloverchat/app/SettingsActivity$1;->this$0:Lcom/cloverchat/app/SettingsActivity;

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/String;

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    const/4 v1, 0x0

    aput-object v0, p2, v1

    const/16 v0, 0x1267

    invoke-virtual {p1, p2, v0}, Lcom/cloverchat/app/SettingsActivity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void

    .line 192
    :cond_0
    :try_start_1
    sget-object p1, Lcom/cloverchat/app/Notifier;->INSTANCE:Lcom/cloverchat/app/Notifier;

    iget-object v0, p0, Lcom/cloverchat/app/SettingsActivity$1;->this$0:Lcom/cloverchat/app/SettingsActivity;

    invoke-virtual {p1, v0, p2}, Lcom/cloverchat/app/Notifier;->setEnabled(Landroid/content/Context;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    nop

    .line 195
    :goto_0
    iget-object p1, p0, Lcom/cloverchat/app/SettingsActivity$1;->val$notifyState:Landroid/widget/TextView;

    if-nez p1, :cond_1

    return-void

    :cond_1
    if-eqz p2, :cond_2

    .line 198
    iget-boolean v0, p0, Lcom/cloverchat/app/SettingsActivity$1;->val$perm:Z

    if-nez v0, :cond_2

    const-string p2, "\u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a \u0645\u0642\u0641\u0648\u0644\u0629 \u0645\u0646 \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0646\u0638\u0627\u0645"

    .line 199
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    iget-object p1, p0, Lcom/cloverchat/app/SettingsActivity$1;->val$notifyState:Landroid/widget/TextView;

    const/16 p2, -0x4b5e

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    :cond_2
    if-eqz p2, :cond_3

    const-string p2, ""

    goto :goto_1

    :cond_3
    const-string p2, "\u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a \u0645\u0642\u0641\u0648\u0644\u0629"

    .line 202
    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 203
    iget-object p1, p0, Lcom/cloverchat/app/SettingsActivity$1;->val$notifyState:Landroid/widget/TextView;

    const p2, -0x5e4b4a

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 206
    :goto_2
    :try_start_2
    iget-object p1, p0, Lcom/cloverchat/app/SettingsActivity$1;->this$0:Lcom/cloverchat/app/SettingsActivity;

    invoke-static {p1}, Lcom/cloverchat/app/NotifRow;->refresh(Landroid/app/Activity;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    return-void
.end method
