.class final Lcom/cloverchat/app/ChatsActivity$renderList$globalRow$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ChatsActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ChatsActivity;->renderList()V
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
.field final synthetic this$0:Lcom/cloverchat/app/ChatsActivity;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ChatsActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/cloverchat/app/ChatsActivity$renderList$globalRow$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 470
    invoke-virtual {p0}, Lcom/cloverchat/app/ChatsActivity$renderList$globalRow$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 5

    .line 471
    iget-object v0, p0, Lcom/cloverchat/app/ChatsActivity$renderList$globalRow$1;->this$0:Lcom/cloverchat/app/ChatsActivity;

    const-string v1, ""

    const-string v2, "global"

    const-string v3, "__global"

    const-string v4, "\u0627\u0644\u0634\u0627\u062a \u0627\u0644\u0639\u0627\u0645"

    invoke-static {v0, v3, v4, v1, v2}, Lcom/cloverchat/app/ChatsActivity;->access$openChat(Lcom/cloverchat/app/ChatsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
