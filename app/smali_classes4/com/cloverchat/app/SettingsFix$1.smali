.class Lcom/cloverchat/app/SettingsFix$1;
.super Ljava/lang/Object;
.source "SettingsFix.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/SettingsFix;->gate(Landroid/app/Activity;)V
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

    .line 107
    iput-object p1, p0, Lcom/cloverchat/app/SettingsFix$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onWindowFocusChanged(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const-string p1, "CloverChat"

    const-string v0, "settings gate: window focus, re-reading"

    .line 110
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    iget-object p1, p0, Lcom/cloverchat/app/SettingsFix$1;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/cloverchat/app/SettingsFix;->access$0(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method
