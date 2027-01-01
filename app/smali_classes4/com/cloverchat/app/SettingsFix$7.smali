.class Lcom/cloverchat/app/SettingsFix$7;
.super Ljava/lang/Object;
.source "SettingsFix.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/SettingsFix;->watchService(Landroid/widget/CompoundButton;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 238
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 4

    .line 240
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 241
    invoke-static {v0}, Lcom/cloverchat/app/SettingsFix;->access$2(Landroid/content/Context;)Z

    move-result v1

    .line 242
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "settings service: switch="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " notifications="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CloverChat"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v1, :cond_0

    const/4 p2, 0x0

    .line 244
    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 245
    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setEnabled(Z)V

    const v1, 0x3ecccccd    # 0.4f

    .line 246
    invoke-virtual {p1, v1}, Landroid/widget/CompoundButton;->setAlpha(F)V

    .line 247
    invoke-static {v0, p2, p2}, Lcom/cloverchat/app/SettingsFix;->access$4(Landroid/app/Activity;ZZ)V

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 250
    invoke-static {v0}, Lcom/cloverchat/app/SettingsFix;->access$6(Landroid/content/Context;)V

    goto :goto_0

    :cond_1
    invoke-static {v0}, Lcom/cloverchat/app/SettingsFix;->access$5(Landroid/content/Context;)V

    .line 251
    :goto_0
    new-instance p2, Lcom/cloverchat/app/SettingsFix$7$1;

    invoke-direct {p2, p0, v0}, Lcom/cloverchat/app/SettingsFix$7$1;-><init>(Lcom/cloverchat/app/SettingsFix$7;Landroid/app/Activity;)V

    const-wide/16 v0, 0x384

    invoke-virtual {p1, p2, v0, v1}, Landroid/widget/CompoundButton;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
