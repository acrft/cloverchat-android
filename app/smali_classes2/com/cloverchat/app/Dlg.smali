.class public final Lcom/cloverchat/app/Dlg;
.super Ljava/lang/Object;
.source "Dlg.java"


# static fields
.field private static alertTitle:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fix(Landroid/app/Dialog;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 28
    :try_start_0
    sget v1, Lcom/cloverchat/app/Dlg;->alertTitle:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    .line 29
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "alertTitle"

    const-string v3, "id"

    const-string v4, "android"

    .line 30
    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 29
    sput v1, Lcom/cloverchat/app/Dlg;->alertTitle:I

    if-gez v1, :cond_1

    .line 32
    sput v0, Lcom/cloverchat/app/Dlg;->alertTitle:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 36
    :catchall_0
    sput v0, Lcom/cloverchat/app/Dlg;->alertTitle:I

    .line 39
    :cond_1
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    .line 42
    :cond_2
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/cloverchat/app/Dlg;->walk(Landroid/view/View;Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method public static fixView(Landroid/view/View;Landroid/content/Context;)V
    .locals 0

    .line 55
    invoke-static {p0, p1}, Lcom/cloverchat/app/Dlg;->walk(Landroid/view/View;Landroid/content/Context;)V

    return-void
.end method

.method public static show(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    .locals 0

    .line 49
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    .line 50
    invoke-static {p0}, Lcom/cloverchat/app/Dlg;->fix(Landroid/app/Dialog;)V

    return-object p0
.end method

.method private static walk(Landroid/view/View;Landroid/content/Context;)V
    .locals 4

    if-eqz p0, :cond_8

    if-nez p1, :cond_0

    goto :goto_3

    .line 62
    :cond_0
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 63
    check-cast p0, Landroid/widget/TextView;

    .line 65
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getId()I

    move-result v0

    const v2, 0x1020016

    const/4 v3, 0x1

    if-eq v0, v2, :cond_2

    const v2, 0x1020019

    if-eq v0, v2, :cond_2

    const v2, 0x102001a

    if-eq v0, v2, :cond_2

    const v2, 0x102001b

    if-eq v0, v2, :cond_2

    .line 70
    sget v2, Lcom/cloverchat/app/Dlg;->alertTitle:I

    if-eqz v2, :cond_1

    if-eq v0, v2, :cond_2

    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    :goto_0
    if-nez v0, :cond_4

    .line 73
    invoke-virtual {p0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 74
    invoke-virtual {v0}, Landroid/graphics/Typeface;->getStyle()I

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_1
    move v0, v3

    .line 76
    :cond_4
    invoke-static {p1, v0}, Lcom/cloverchat/app/Faces;->face(Landroid/content/Context;Z)Landroid/graphics/Typeface;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 78
    invoke-virtual {p0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_5
    return-void

    .line 84
    :cond_6
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_8

    .line 85
    check-cast p0, Landroid/view/ViewGroup;

    .line 86
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    :goto_2
    if-lt v1, v0, :cond_7

    goto :goto_3

    .line 88
    :cond_7
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/cloverchat/app/Dlg;->walk(Landroid/view/View;Landroid/content/Context;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_8
    :goto_3
    return-void
.end method
