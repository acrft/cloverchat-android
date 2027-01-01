.class Lcom/cloverchat/app/LoginNative$2;
.super Ljava/lang/Object;
.source "LoginNative.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LoginNative;->providerButton(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/LoginNative;

.field private final synthetic val$provider:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/LoginNative;Ljava/lang/String;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/cloverchat/app/LoginNative$2;->this$0:Lcom/cloverchat/app/LoginNative;

    iput-object p2, p0, Lcom/cloverchat/app/LoginNative$2;->val$provider:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 128
    iget-object p1, p0, Lcom/cloverchat/app/LoginNative$2;->this$0:Lcom/cloverchat/app/LoginNative;

    iget-object v0, p0, Lcom/cloverchat/app/LoginNative$2;->val$provider:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/cloverchat/app/LoginNative;->access$0(Lcom/cloverchat/app/LoginNative;Ljava/lang/String;)V

    return-void
.end method
