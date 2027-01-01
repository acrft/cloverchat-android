.class Lcom/cloverchat/app/SettingsFix$7$1;
.super Ljava/lang/Object;
.source "SettingsFix.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/SettingsFix$7;->onCheckedChanged(Landroid/widget/CompoundButton;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/SettingsFix$7;

.field private final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/SettingsFix$7;Landroid/app/Activity;)V
    .locals 0

    .line 251
    iput-object p1, p0, Lcom/cloverchat/app/SettingsFix$7$1;->this$1:Lcom/cloverchat/app/SettingsFix$7;

    iput-object p2, p0, Lcom/cloverchat/app/SettingsFix$7$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 252
    iget-object v0, p0, Lcom/cloverchat/app/SettingsFix$7$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/SettingsFix;->access$3(Landroid/content/Context;)Z

    move-result v1

    iget-object v2, p0, Lcom/cloverchat/app/SettingsFix$7$1;->val$a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/cloverchat/app/SettingsFix;->access$2(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/cloverchat/app/SettingsFix;->access$4(Landroid/app/Activity;ZZ)V

    return-void
.end method
