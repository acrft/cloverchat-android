.class Lcom/cloverchat/app/SettingsFix$2;
.super Ljava/lang/Object;
.source "SettingsFix.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 117
    iput-object p1, p0, Lcom/cloverchat/app/SettingsFix$2;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/cloverchat/app/SettingsFix$2;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/SettingsFix;->access$0(Landroid/app/Activity;)V

    return-void
.end method
