.class Lcom/cloverchat/app/ServiceToggle$1;
.super Ljava/lang/Object;
.source "ServiceToggle.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ServiceToggle;->bind(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$state:Landroid/widget/TextView;

.field private final synthetic val$sw:Landroid/widget/Switch;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/cloverchat/app/ServiceToggle$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/ServiceToggle$1;->val$sw:Landroid/widget/Switch;

    iput-object p3, p0, Lcom/cloverchat/app/ServiceToggle$1;->val$state:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 26
    :try_start_0
    iget-object p1, p0, Lcom/cloverchat/app/ServiceToggle$1;->val$a:Landroid/app/Activity;

    invoke-static {p1, p2}, Lcom/cloverchat/app/Background;->set(Landroid/content/Context;Z)V

    .line 27
    iget-object p1, p0, Lcom/cloverchat/app/ServiceToggle$1;->val$a:Landroid/app/Activity;

    iget-object p2, p0, Lcom/cloverchat/app/ServiceToggle$1;->val$sw:Landroid/widget/Switch;

    iget-object v0, p0, Lcom/cloverchat/app/ServiceToggle$1;->val$state:Landroid/widget/TextView;

    invoke-static {p1, p2, v0}, Lcom/cloverchat/app/ServiceToggle;->access$0(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
