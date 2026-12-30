.class final Lcom/cloverchat/app/ContactsActivity$sync$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ContactsActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ContactsActivity$sync$1;->invoke()V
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

    iput-object p1, p0, Lcom/cloverchat/app/ContactsActivity$sync$1$1;->this$0:Lcom/cloverchat/app/ContactsActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 116
    invoke-virtual {p0}, Lcom/cloverchat/app/ContactsActivity$sync$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 2

    .line 116
    iget-object v0, p0, Lcom/cloverchat/app/ContactsActivity$sync$1$1;->this$0:Lcom/cloverchat/app/ContactsActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ContactsActivity;->access$getStatus$p(Lcom/cloverchat/app/ContactsActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "status"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    const-string v1, "\u0645\u0627 \u0644\u0642\u064a\u0646\u0627\u0634 \u0623\u0631\u0642\u0627\u0645 \u0647\u0648\u0627\u062a\u0641 \u0641\u064a \u062c\u0647\u0627\u062a \u0627\u062a\u0635\u0627\u0644\u0643\u060c \u0641\u0645\u0627 \u0627\u062a\u0639\u0645\u0644\u062a\u0634 \u0645\u0632\u0627\u0645\u0646\u0629."

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
