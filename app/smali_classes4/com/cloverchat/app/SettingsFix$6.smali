.class Lcom/cloverchat/app/SettingsFix$6;
.super Ljava/lang/Object;
.source "SettingsFix.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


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

    .line 217
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    .line 219
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_2

    .line 220
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    check-cast p2, Landroid/app/Activity;

    .line 221
    invoke-static {p2}, Lcom/cloverchat/app/SettingsFix;->access$2(Landroid/content/Context;)Z

    move-result v1

    .line 222
    invoke-static {p2}, Lcom/cloverchat/app/SettingsFix;->access$3(Landroid/content/Context;)Z

    move-result v2

    .line 223
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "settings service: touch notifications="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " running="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CloverChat"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 225
    invoke-static {p2, v3, v3}, Lcom/cloverchat/app/SettingsFix;->access$4(Landroid/app/Activity;ZZ)V

    .line 226
    check-cast p1, Landroid/widget/CompoundButton;

    invoke-virtual {p1, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return v0

    :cond_0
    if-eqz v2, :cond_1

    .line 229
    invoke-static {p2}, Lcom/cloverchat/app/SettingsFix;->access$5(Landroid/content/Context;)V

    goto :goto_0

    :cond_1
    invoke-static {p2}, Lcom/cloverchat/app/SettingsFix;->access$6(Landroid/content/Context;)V

    .line 230
    :goto_0
    check-cast p1, Landroid/widget/CompoundButton;

    xor-int/lit8 v1, v2, 0x1

    .line 231
    invoke-virtual {p1, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    xor-int/lit8 v1, v2, 0x1

    .line 232
    invoke-static {p2, v1, v0}, Lcom/cloverchat/app/SettingsFix;->access$4(Landroid/app/Activity;ZZ)V

    .line 233
    invoke-static {p2, p1, v3}, Lcom/cloverchat/app/SettingsFix;->access$7(Landroid/app/Activity;Landroid/widget/CompoundButton;I)V

    :cond_2
    return v0
.end method
