.class Lcom/cloverchat/app/SettingsFix$5$1;
.super Ljava/lang/Object;
.source "SettingsFix.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/SettingsFix$5;->onCheckedChanged(Landroid/widget/CompoundButton;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/SettingsFix$5;

.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$b:Landroid/widget/CompoundButton;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/SettingsFix$5;Landroid/widget/CompoundButton;Landroid/app/Activity;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lcom/cloverchat/app/SettingsFix$5$1;->this$1:Lcom/cloverchat/app/SettingsFix$5;

    iput-object p2, p0, Lcom/cloverchat/app/SettingsFix$5$1;->val$b:Landroid/widget/CompoundButton;

    iput-object p3, p0, Lcom/cloverchat/app/SettingsFix$5$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 143
    iget-object v0, p0, Lcom/cloverchat/app/SettingsFix$5$1;->val$b:Landroid/widget/CompoundButton;

    iget-object v1, p0, Lcom/cloverchat/app/SettingsFix$5$1;->val$a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/cloverchat/app/SettingsFix;->access$2(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return-void
.end method
