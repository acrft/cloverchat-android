.class Lcom/cloverchat/app/SettingsFix$8;
.super Ljava/lang/Object;
.source "SettingsFix.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/SettingsFix;->assertServiceUi(Landroid/app/Activity;Landroid/widget/CompoundButton;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$b:Landroid/widget/CompoundButton;

.field private final synthetic val$pass:I


# direct methods
.method constructor <init>(Landroid/app/Activity;ILandroid/widget/CompoundButton;)V
    .locals 0

    .line 262
    iput-object p1, p0, Lcom/cloverchat/app/SettingsFix$8;->val$a:Landroid/app/Activity;

    iput p2, p0, Lcom/cloverchat/app/SettingsFix$8;->val$pass:I

    iput-object p3, p0, Lcom/cloverchat/app/SettingsFix$8;->val$b:Landroid/widget/CompoundButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 263
    iget-object v0, p0, Lcom/cloverchat/app/SettingsFix$8;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/SettingsFix;->access$3(Landroid/content/Context;)Z

    move-result v0

    .line 264
    iget-object v1, p0, Lcom/cloverchat/app/SettingsFix$8;->val$a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/cloverchat/app/SettingsFix;->access$2(Landroid/content/Context;)Z

    move-result v1

    .line 265
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "settings service: assert pass="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/cloverchat/app/SettingsFix$8;->val$pass:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " running="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CloverChat"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 267
    iget-object v3, p0, Lcom/cloverchat/app/SettingsFix$8;->val$b:Landroid/widget/CompoundButton;

    invoke-virtual {v3, v2}, Landroid/widget/CompoundButton;->setEnabled(Z)V

    .line 268
    iget-object v3, p0, Lcom/cloverchat/app/SettingsFix$8;->val$b:Landroid/widget/CompoundButton;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Landroid/widget/CompoundButton;->setAlpha(F)V

    .line 269
    iget-object v3, p0, Lcom/cloverchat/app/SettingsFix$8;->val$b:Landroid/widget/CompoundButton;

    invoke-virtual {v3, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 271
    :cond_0
    iget-object v3, p0, Lcom/cloverchat/app/SettingsFix$8;->val$a:Landroid/app/Activity;

    invoke-static {v3, v0, v1}, Lcom/cloverchat/app/SettingsFix;->access$4(Landroid/app/Activity;ZZ)V

    .line 272
    iget-object v0, p0, Lcom/cloverchat/app/SettingsFix$8;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/cloverchat/app/SettingsFix$8;->val$b:Landroid/widget/CompoundButton;

    iget v3, p0, Lcom/cloverchat/app/SettingsFix$8;->val$pass:I

    add-int/2addr v3, v2

    invoke-static {v0, v1, v3}, Lcom/cloverchat/app/SettingsFix;->access$7(Landroid/app/Activity;Landroid/widget/CompoundButton;I)V

    return-void
.end method
