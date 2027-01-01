.class Lcom/cloverchat/app/ProviderRows$5;
.super Ljava/lang/Object;
.source "ProviderRows.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProviderRows;->exchange(Landroid/app/Activity;Ljava/lang/String;)V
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

    .line 226
    iput-object p1, p0, Lcom/cloverchat/app/ProviderRows$5;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 227
    iget-object v0, p0, Lcom/cloverchat/app/ProviderRows$5;->val$a:Landroid/app/Activity;

    const-string v1, "\u062a\u0639\u0630\u0631 \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0628\u062c\u0648\u062c\u0644: \u0631\u062f \u063a\u064a\u0631 \u0645\u0643\u062a\u0645\u0644"

    invoke-static {v0, v1}, Lcom/cloverchat/app/ProviderRows;->access$0(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
