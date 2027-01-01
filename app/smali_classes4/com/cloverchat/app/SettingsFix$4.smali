.class Lcom/cloverchat/app/SettingsFix$4;
.super Ljava/lang/Object;
.source "SettingsFix.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 127
    iput-object p1, p0, Lcom/cloverchat/app/SettingsFix$4;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    const-string v0, "CloverChat"

    const-string v1, "settings wire: click on notifications switch"

    .line 129
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    iget-object v0, p0, Lcom/cloverchat/app/SettingsFix$4;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/SettingsFix;->access$1(Landroid/app/Activity;)V

    .line 131
    new-instance v0, Lcom/cloverchat/app/SettingsFix$4$1;

    iget-object v1, p0, Lcom/cloverchat/app/SettingsFix$4;->val$a:Landroid/app/Activity;

    invoke-direct {v0, p0, p1, v1}, Lcom/cloverchat/app/SettingsFix$4$1;-><init>(Lcom/cloverchat/app/SettingsFix$4;Landroid/view/View;Landroid/app/Activity;)V

    const-wide/16 v1, 0x258

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
