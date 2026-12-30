.class public final Lcom/cloverchat/app/ServiceToggle;
.super Ljava/lang/Object;
.source "ServiceToggle.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)V
    .locals 0

    .line 39
    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/ServiceToggle;->paint(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)V

    return-void
.end method

.method public static bind(Landroid/app/Activity;)V
    .locals 5

    const-string v0, "id"

    .line 17
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "swBackground"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 16
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Switch;

    .line 19
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "svcState"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v0, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 18
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-nez v1, :cond_0

    return-void

    .line 23
    :cond_0
    new-instance v2, Lcom/cloverchat/app/ServiceToggle$1;

    invoke-direct {v2, p0, v1, v0}, Lcom/cloverchat/app/ServiceToggle$1;-><init>(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 32
    invoke-static {p0, v1, v0}, Lcom/cloverchat/app/ServiceToggle;->paint(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)V

    .line 33
    invoke-static {p0, v1, v0}, Lcom/cloverchat/app/ServiceToggle;->tick(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static listener(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)Landroid/widget/CompoundButton$OnCheckedChangeListener;
    .locals 1

    .line 59
    new-instance v0, Lcom/cloverchat/app/ServiceToggle$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/cloverchat/app/ServiceToggle$2;-><init>(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)V

    return-object v0
.end method

.method private static paint(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)V
    .locals 3

    .line 42
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/Background;->allowed(Landroid/content/Context;)Z

    move-result v0

    .line 43
    invoke-static {p0}, Lcom/cloverchat/app/Background;->running(Landroid/content/Context;)Z

    move-result v1

    .line 44
    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result v2

    if-eq v2, v0, :cond_0

    const/4 v2, 0x0

    .line 45
    invoke-virtual {p1, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 46
    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 47
    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/ServiceToggle;->listener(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :cond_0
    if-eqz p2, :cond_3

    if-nez v0, :cond_1

    const-string p0, "\u0645\u062a\u0648\u0642\u0641\u0629 \u2013 \u0645\u0634 \u0647\u062a\u0633\u062a\u0642\u0628\u0644 \u062d\u0627\u062c\u0629 \u0644\u062d\u062f \u0645\u0627 \u062a\u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    const-string p0, "\u0634\u063a\u0627\u0644\u0629 \u2013 \u0628\u062a\u0633\u062a\u0642\u0628\u0644 \u0627\u0644\u0631\u0633\u0627\u0626\u0644 \u0648\u0647\u064a \u0645\u0642\u0641\u0648\u0644\u0629"

    goto :goto_0

    :cond_2
    const-string p0, "\u0645\u0634 \u0634\u063a\u0627\u0644\u0629 \u2013 \u0627\u0642\u0641\u0644 \u0627\u0644\u0632\u0631\u0627\u0631 \u0648\u0627\u0641\u062a\u062d\u0647 \u0639\u0634\u0627\u0646 \u062a\u0634\u062a\u063a\u0644"

    .line 50
    :goto_0
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-void
.end method

.method private static tick(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)V
    .locals 3

    .line 73
    :try_start_0
    new-instance v0, Lcom/cloverchat/app/ServiceToggle$3;

    invoke-direct {v0, p0, p1, p2}, Lcom/cloverchat/app/ServiceToggle$3;-><init>(Landroid/app/Activity;Landroid/widget/Switch;Landroid/widget/TextView;)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p1, v0, v1, v2}, Landroid/widget/Switch;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
