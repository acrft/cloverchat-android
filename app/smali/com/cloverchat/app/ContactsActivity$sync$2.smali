.class final Lcom/cloverchat/app/ContactsActivity$sync$2;
.super Lkotlin/jvm/internal/Lambda;
.source "ContactsActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ContactsActivity;->sync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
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
.field final synthetic this$0:Lcom/cloverchat/app/ContactsActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ContactsActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ContactsActivity$sync$2;->this$0:Lcom/cloverchat/app/ContactsActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 113
    invoke-virtual {p0}, Lcom/cloverchat/app/ContactsActivity$sync$2;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 6

    .line 169
    iget-object v0, p0, Lcom/cloverchat/app/ContactsActivity$sync$2;->this$0:Lcom/cloverchat/app/ContactsActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cloverchat/app/ContactsActivity;->access$setSyncing$p(Lcom/cloverchat/app/ContactsActivity;Z)V

    .line 170
    iget-object v0, p0, Lcom/cloverchat/app/ContactsActivity$sync$2;->this$0:Lcom/cloverchat/app/ContactsActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ContactsActivity;->access$getProgress$p(Lcom/cloverchat/app/ContactsActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    const-string v0, "progress"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_0
    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 171
    iget-object v0, p0, Lcom/cloverchat/app/ContactsActivity$sync$2;->this$0:Lcom/cloverchat/app/ContactsActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ContactsActivity;->access$getStatus$p(Lcom/cloverchat/app/ContactsActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v3, "status"

    if-nez v0, :cond_1

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_1
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "\u062c\u0627\u0631\u064d"

    const/4 v5, 0x2

    invoke-static {v0, v4, v1, v5, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/cloverchat/app/ContactsActivity$sync$2;->this$0:Lcom/cloverchat/app/ContactsActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ContactsActivity;->access$getStatus$p(Lcom/cloverchat/app/ContactsActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v2, v0

    :goto_0
    const-string v0, "\u062a\u0639\u0630\u0631\u062a \u0627\u0644\u0645\u0632\u0627\u0645\u0646\u0629. \u064a\u0645\u0643\u0646\u0643 \u0627\u0633\u062a\u062e\u062f\u0627\u0645 \u0627\u0644\u0646\u062a\u0627\u0626\u062c \u0627\u0644\u0645\u062d\u0641\u0648\u0638\u0629."

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method
