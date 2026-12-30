.class final Lcom/cloverchat/app/ContactsActivity$sync$1$3;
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
.field final synthetic $added:Lkotlin/jvm/internal/Ref$IntRef;

.field final synthetic $merged:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/cloverchat/app/ContactsActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ContactsActivity;Ljava/util/ArrayList;Lkotlin/jvm/internal/Ref$IntRef;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cloverchat/app/ContactsActivity;",
            "Ljava/util/ArrayList<",
            "Lorg/json/JSONObject;",
            ">;",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/cloverchat/app/ContactsActivity$sync$1$3;->this$0:Lcom/cloverchat/app/ContactsActivity;

    iput-object p2, p0, Lcom/cloverchat/app/ContactsActivity$sync$1$3;->$merged:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/cloverchat/app/ContactsActivity$sync$1$3;->$added:Lkotlin/jvm/internal/Ref$IntRef;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 160
    invoke-virtual {p0}, Lcom/cloverchat/app/ContactsActivity$sync$1$3;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 4

    .line 161
    iget-object v0, p0, Lcom/cloverchat/app/ContactsActivity$sync$1$3;->this$0:Lcom/cloverchat/app/ContactsActivity;

    iget-object v1, p0, Lcom/cloverchat/app/ContactsActivity$sync$1$3;->$merged:Ljava/util/ArrayList;

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1}, Lcom/cloverchat/app/ContactsActivity;->access$render(Lcom/cloverchat/app/ContactsActivity;Ljava/util/List;)V

    .line 162
    iget-object v0, p0, Lcom/cloverchat/app/ContactsActivity$sync$1$3;->this$0:Lcom/cloverchat/app/ContactsActivity;

    invoke-static {v0}, Lcom/cloverchat/app/ContactsActivity;->access$getStatus$p(Lcom/cloverchat/app/ContactsActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "status"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    iget-object v1, p0, Lcom/cloverchat/app/ContactsActivity$sync$1$3;->$merged:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u062a\u0645\u062a \u0627\u0644\u0645\u0632\u0627\u0645\u0646\u0629. \u0645\u0641\u064a\u0634 \u062d\u0633\u0627\u0628\u0627\u062a CloverChat \u0645\u0631\u062a\u0628\u0637\u0629 \u0628\u0627\u0644\u0623\u0631\u0642\u0627\u0645 \u0627\u0644\u0644\u064a \u0641\u064a \u062c\u0647\u0627\u062a \u0627\u062a\u0635\u0627\u0644\u0643."

    .line 163
    check-cast v1, Ljava/lang/CharSequence;

    goto :goto_1

    .line 165
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u062a\u0645\u062a \u0627\u0644\u0645\u0632\u0627\u0645\u0646\u0629: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/cloverchat/app/ContactsActivity$sync$1$3;->$merged:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u062d\u0633\u0627\u0628 \u0645\u0637\u0627\u0628\u0642"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/cloverchat/app/ContactsActivity$sync$1$3;->$added:Lkotlin/jvm/internal/Ref$IntRef;

    iget v2, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-lez v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/cloverchat/app/ContactsActivity$sync$1$3;->$added:Lkotlin/jvm/internal/Ref$IntRef;

    iget v3, v3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u062c\u062f\u064a\u062f)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    const-string v2, ""

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x2e

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 162
    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
