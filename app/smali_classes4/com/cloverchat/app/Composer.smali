.class public final Lcom/cloverchat/app/Composer;
.super Ljava/lang/Object;
.source "Composer.java"


# static fields
.field private static final ID_MIC:I = 0x7f0500ad

.field private static final ID_ROW:I = 0x7f0500be

.field private static final TAG:Ljava/lang/String; = "CloverChat"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Landroid/view/View;Landroid/view/View;Z)V
    .locals 0

    .line 72
    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/Composer;->paint(Landroid/view/View;Landroid/view/View;Z)V

    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .locals 9

    const-string v0, "CloverChat"

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f0500ad

    .line 26
    :try_start_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0500be

    .line 27
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-string v3, "btnSend"

    .line 28
    invoke-static {p0, v3}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const-string v4, "inputMessage"

    .line 29
    invoke-static {p0, v4}, Lcom/cloverchat/app/Voice;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 30
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "composer attach: mic="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v1, :cond_1

    const/4 v8, 0x1

    goto :goto_0

    :cond_1
    const/4 v8, 0x0

    :goto_0
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, " send="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_2

    const/4 v8, 0x1

    goto :goto_1

    :cond_2
    const/4 v8, 0x0

    :goto_1
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, " field="

    .line 31
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_3

    const/4 v8, 0x1

    goto :goto_2

    :cond_3
    const/4 v8, 0x0

    :goto_2
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, " row="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_4

    const/4 v2, 0x1

    goto :goto_3

    :cond_4
    const/4 v2, 0x0

    :goto_3
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 30
    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v1, :cond_7

    if-eqz v3, :cond_7

    .line 32
    instance-of v2, v4, Landroid/widget/EditText;

    if-nez v2, :cond_5

    goto :goto_5

    .line 33
    :cond_5
    new-instance v2, Lcom/cloverchat/app/Composer$1;

    invoke-direct {v2}, Lcom/cloverchat/app/Composer$1;-><init>()V

    invoke-virtual {v3, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 42
    check-cast v4, Landroid/widget/EditText;

    .line 45
    new-instance v2, Lcom/cloverchat/app/Composer$2;

    invoke-direct {v2, v4, p0}, Lcom/cloverchat/app/Composer$2;-><init>(Landroid/widget/EditText;Landroid/app/Activity;)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 58
    invoke-static {p0}, Lcom/cloverchat/app/Skeleton;->showFirstPage(Landroid/app/Activity;)V

    .line 59
    invoke-static {p0}, Lcom/cloverchat/app/OlderPage;->attach(Landroid/app/Activity;)V

    .line 60
    invoke-static {p0}, Lcom/cloverchat/app/MsgHeader;->attach(Landroid/app/Activity;)V

    .line 61
    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-interface {p0}, Landroid/text/Editable;->length()I

    move-result p0

    if-lez p0, :cond_6

    goto :goto_4

    :cond_6
    const/4 v6, 0x0

    :goto_4
    invoke-static {v1, v3, v6}, Lcom/cloverchat/app/Composer;->paint(Landroid/view/View;Landroid/view/View;Z)V

    .line 62
    new-instance p0, Lcom/cloverchat/app/Composer$3;

    invoke-direct {p0, v1, v3}, Lcom/cloverchat/app/Composer$3;-><init>(Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v4, p0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_6

    :cond_7
    :goto_5
    return-void

    :catchall_0
    move-exception p0

    .line 68
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "composer attach failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6
    return-void
.end method

.method private static paint(Landroid/view/View;Landroid/view/View;Z)V
    .locals 3

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    const/16 v2, 0x8

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 73
    :goto_0
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    if-eqz p2, :cond_1

    const/4 v0, 0x0

    .line 74
    :cond_1
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
