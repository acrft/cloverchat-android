.class Lcom/cloverchat/app/ProviderRows$2;
.super Ljava/lang/Object;
.source "ProviderRows.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProviderRows;->row(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIZ)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$which:I


# direct methods
.method constructor <init>(ILandroid/app/Activity;)V
    .locals 0

    .line 152
    iput p1, p0, Lcom/cloverchat/app/ProviderRows$2;->val$which:I

    iput-object p2, p0, Lcom/cloverchat/app/ProviderRows$2;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 154
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "provrows: provider="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/cloverchat/app/ProviderRows$2;->val$which:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CloverChat"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    iget p1, p0, Lcom/cloverchat/app/ProviderRows$2;->val$which:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 156
    iget-object p1, p0, Lcom/cloverchat/app/ProviderRows$2;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/cloverchat/app/ProviderRows;->startGoogle(Landroid/app/Activity;)V

    goto :goto_1

    .line 158
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/ProviderRows$2;->val$a:Landroid/app/Activity;

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    const-string p1, "\u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0628\u062c\u064a\u062a \u0647\u0627\u0628 \u0645\u0634 \u0645\u062a\u0627\u062d \u0644\u0633\u0647"

    goto :goto_0

    :cond_1
    const-string p1, "\u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0628\u062a\u064a\u0644\u064a\u062c\u0631\u0627\u0645 \u0645\u0634 \u0645\u062a\u0627\u062d \u0644\u0633\u0647"

    :goto_0
    invoke-static {v0, p1}, Lcom/cloverchat/app/ProviderRows;->access$0(Landroid/app/Activity;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
