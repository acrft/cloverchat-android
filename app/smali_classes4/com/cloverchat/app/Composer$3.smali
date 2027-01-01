.class Lcom/cloverchat/app/Composer$3;
.super Ljava/lang/Object;
.source "Composer.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Composer;->attach(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$mic:Landroid/view/View;

.field private final synthetic val$send:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/cloverchat/app/Composer$3;->val$mic:Landroid/view/View;

    iput-object p2, p0, Lcom/cloverchat/app/Composer$3;->val$send:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2

    .line 65
    iget-object v0, p0, Lcom/cloverchat/app/Composer$3;->val$mic:Landroid/view/View;

    iget-object v1, p0, Lcom/cloverchat/app/Composer$3;->val$send:Landroid/view/View;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {v0, v1, p1}, Lcom/cloverchat/app/Composer;->access$0(Landroid/view/View;Landroid/view/View;Z)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
