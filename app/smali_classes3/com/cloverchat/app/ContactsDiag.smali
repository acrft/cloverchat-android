.class public final Lcom/cloverchat/app/ContactsDiag;
.super Ljava/lang/Object;
.source "ContactsDiag.java"


# static fields
.field private static final ID_STATUS:I = 0x7f05006f

.field private static final TAG:Ljava/lang/String; = "CloverChat"

.field private static activity:Landroid/app/Activity;

.field private static loggedRaw:I

.field private static matched:I

.field private static read:I

.field private static sent:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .locals 0

    .line 32
    sput-object p0, Lcom/cloverchat/app/ContactsDiag;->activity:Landroid/app/Activity;

    const/4 p0, 0x0

    .line 33
    sput p0, Lcom/cloverchat/app/ContactsDiag;->read:I

    sput p0, Lcom/cloverchat/app/ContactsDiag;->sent:I

    sput p0, Lcom/cloverchat/app/ContactsDiag;->matched:I

    sput p0, Lcom/cloverchat/app/ContactsDiag;->loggedRaw:I

    return-void
.end method

.method private static paint()V
    .locals 3

    .line 69
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/ContactsDiag;->activity:Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f05006f

    .line 70
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 71
    instance-of v1, v0, Landroid/widget/TextView;

    if-nez v1, :cond_1

    return-void

    .line 72
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0642\u0631\u064a\u062a "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/cloverchat/app/ContactsDiag;->read:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u0631\u0642\u0645 \u2022 \u0628\u0639\u062a "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/cloverchat/app/ContactsDiag;->sent:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u2022 \u0627\u062a\u0637\u0627\u0628\u0642 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/cloverchat/app/ContactsDiag;->matched:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 73
    sget v2, Lcom/cloverchat/app/ContactsDiag;->read:I

    if-nez v2, :cond_2

    const-string v1, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u0642\u0631\u0627 \u0623\u0631\u0642\u0627\u0645 \u0645\u0646 \u062f\u0641\u062a\u0631 \u0627\u0644\u062a\u0644\u064a\u0641\u0648\u0646"

    goto :goto_0

    .line 74
    :cond_2
    sget v2, Lcom/cloverchat/app/ContactsDiag;->matched:I

    if-nez v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " \u2022 \u0645\u0641\u064a\u0634 \u062d\u062f \u0645\u0646 \u0623\u0631\u0642\u0627\u0645 \u0627\u0644\u0645\u0648\u0628\u0627\u064a\u0644 \u0639\u0644\u0649 CloverChat"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 75
    :cond_3
    :goto_0
    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static read(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 37
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    :goto_0
    sput v1, Lcom/cloverchat/app/ContactsDiag;->read:I

    .line 38
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "contacts diag: read "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/cloverchat/app/ContactsDiag;->read:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " numbers from ContactsContract"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CloverChat"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_3

    .line 41
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v3, v0, 0x1

    const/4 v4, 0x3

    if-lt v0, v4, :cond_2

    goto :goto_2

    .line 43
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "contacts diag: sample raw="

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v3

    goto :goto_1

    .line 46
    :cond_3
    :goto_2
    invoke-static {}, Lcom/cloverchat/app/ContactsDiag;->paint()V

    return-void
.end method

.method public static response(Lorg/json/JSONObject;)V
    .locals 3

    const-string v0, "CloverChat"

    if-nez p0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string v1, "uids"

    .line 57
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    .line 58
    :cond_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    :goto_1
    sput v1, Lcom/cloverchat/app/ContactsDiag;->matched:I

    .line 59
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "contacts diag: response uids="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/cloverchat/app/ContactsDiag;->matched:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " body="

    .line 60
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p0, :cond_2

    const-string p0, "null"

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_2
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 59
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p0

    .line 62
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "contacts diag: response parse failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    :goto_3
    invoke-static {}, Lcom/cloverchat/app/ContactsDiag;->paint()V

    return-void
.end method

.method public static sent(I)V
    .locals 2

    .line 50
    sget v0, Lcom/cloverchat/app/ContactsDiag;->sent:I

    add-int/2addr v0, p0

    sput v0, Lcom/cloverchat/app/ContactsDiag;->sent:I

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "contacts diag: sent "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " (total "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p0, Lcom/cloverchat/app/ContactsDiag;->sent:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CloverChat"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    invoke-static {}, Lcom/cloverchat/app/ContactsDiag;->paint()V

    return-void
.end method
