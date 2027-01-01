.class Lcom/cloverchat/app/SettingsFix$5;
.super Ljava/lang/Object;
.source "SettingsFix.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/SettingsFix;->wire(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/cloverchat/app/SettingsFix$5;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    .line 138
    iget-object v0, p0, Lcom/cloverchat/app/SettingsFix$5;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/SettingsFix;->access$2(Landroid/content/Context;)Z

    move-result v0

    .line 139
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "settings wire: tap toggle="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, " real="

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "CloverChat"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    iget-object p2, p0, Lcom/cloverchat/app/SettingsFix$5;->val$a:Landroid/app/Activity;

    invoke-static {p2}, Lcom/cloverchat/app/SettingsFix;->access$1(Landroid/app/Activity;)V

    .line 142
    new-instance p2, Lcom/cloverchat/app/SettingsFix$5$1;

    iget-object v0, p0, Lcom/cloverchat/app/SettingsFix$5;->val$a:Landroid/app/Activity;

    invoke-direct {p2, p0, p1, v0}, Lcom/cloverchat/app/SettingsFix$5$1;-><init>(Lcom/cloverchat/app/SettingsFix$5;Landroid/widget/CompoundButton;Landroid/app/Activity;)V

    const-wide/16 v0, 0x258

    invoke-virtual {p1, p2, v0, v1}, Landroid/widget/CompoundButton;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
