.class final Lcom/cloverchat/app/ProfileActivity$renderNotifyState$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ProfileActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfileActivity;->renderNotifyState()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Boolean;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "ok",
        "",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/ProfileActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ProfileActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ProfileActivity$renderNotifyState$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 112
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/ProfileActivity$renderNotifyState$1$1;->invoke(Z)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Z)V
    .locals 3

    const/4 v0, 0x0

    const-string v1, "notifyState"

    if-eqz p1, :cond_2

    .line 114
    iget-object p1, p0, Lcom/cloverchat/app/ProfileActivity$renderNotifyState$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {p1}, Lcom/cloverchat/app/ProfileActivity;->access$getNotifyState$p(Lcom/cloverchat/app/ProfileActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_0
    const-string v2, "\u0627\u0644\u062c\u0647\u0627\u0632 \u0645\u062a\u0633\u062c\u0651\u0644 \u2014 \u0647\u062a\u0648\u0635\u0644\u0643 \u0625\u0634\u0639\u0627\u0631\u0627\u062a \u0627\u0644\u0631\u0633\u0627\u064a\u0644"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 115
    iget-object p1, p0, Lcom/cloverchat/app/ProfileActivity$renderNotifyState$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {p1}, Lcom/cloverchat/app/ProfileActivity;->access$getNotifyState$p(Lcom/cloverchat/app/ProfileActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-nez p1, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v0, p1

    :goto_0
    const-string p1, "#7BD88F"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 117
    :cond_2
    iget-object p1, p0, Lcom/cloverchat/app/ProfileActivity$renderNotifyState$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {p1}, Lcom/cloverchat/app/ProfileActivity;->access$getNotifyState$p(Lcom/cloverchat/app/ProfileActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-nez p1, :cond_3

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_3
    const-string v2, "\u062a\u0639\u0630\u0651\u0631 \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632 \u2014 \u0627\u062a\u0623\u0643\u062f \u0645\u0646 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0648\u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    iget-object p1, p0, Lcom/cloverchat/app/ProfileActivity$renderNotifyState$1$1;->this$0:Lcom/cloverchat/app/ProfileActivity;

    invoke-static {p1}, Lcom/cloverchat/app/ProfileActivity;->access$getNotifyState$p(Lcom/cloverchat/app/ProfileActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-nez p1, :cond_4

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object v0, p1

    :goto_1
    const-string p1, "#FF9999"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_2
    return-void
.end method
