.class public final Lcom/alamchat/app/AuthLinkActivity;
.super Landroid/app/Activity;
.source "AuthLinkActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u001c\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\t0\u00082\u0006\u0010\n\u001a\u00020\u000bH\u0002\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/alamchat/app/AuthLinkActivity;",
        "Landroid/app/Activity;",
        "()V",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "paramsOf",
        "",
        "",
        "uri",
        "Landroid/net/Uri;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static synthetic $r8$lambda$Dw1RxlroaIV27yjvUQJdSQnqvms(Lcom/alamchat/app/AuthLinkActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/alamchat/app/AuthLinkActivity;->onCreate$lambda$2(Lcom/alamchat/app/AuthLinkActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$G3sMQko72FkmEod5kmM30D3CVwY(Lcom/alamchat/app/AuthLinkActivity;)V
    .locals 0

    invoke-static {p0}, Lcom/alamchat/app/AuthLinkActivity;->onCreate$lambda$2$lambda$0(Lcom/alamchat/app/AuthLinkActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$oWMn6samiAf5PFiNYVUsel4xjWY(Lcom/alamchat/app/AuthLinkActivity;Ljava/lang/Exception;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/alamchat/app/AuthLinkActivity;->onCreate$lambda$2$lambda$1(Lcom/alamchat/app/AuthLinkActivity;Ljava/lang/Exception;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private static final onCreate$lambda$2(Lcom/alamchat/app/AuthLinkActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$idToken"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$refreshToken"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    :try_start_0
    sget-object v0, Lcom/alamchat/app/Store;->Companion:Lcom/alamchat/app/Store$Companion;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/alamchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/alamchat/app/Store;

    move-result-object v0

    .line 35
    sget-object v1, Lcom/alamchat/app/Fb;->INSTANCE:Lcom/alamchat/app/Fb;

    invoke-virtual {v1, p1, p2}, Lcom/alamchat/app/Fb;->sessFromIdToken(Ljava/lang/String;Ljava/lang/String;)Lcom/alamchat/app/Fb$Sess;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/alamchat/app/Store;->save(Lcom/alamchat/app/Fb$Sess;)V

    .line 36
    sget-object p1, Lcom/alamchat/app/Fs;->INSTANCE:Lcom/alamchat/app/Fs;

    invoke-virtual {v0}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0}, Lcom/alamchat/app/Store;->token()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/alamchat/app/Fs;->profile(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 37
    new-instance p1, Lcom/alamchat/app/AuthLinkActivity$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/alamchat/app/AuthLinkActivity$$ExternalSyntheticLambda1;-><init>(Lcom/alamchat/app/AuthLinkActivity;)V

    invoke-virtual {p0, p1}, Lcom/alamchat/app/AuthLinkActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 48
    new-instance p2, Lcom/alamchat/app/AuthLinkActivity$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0, p1}, Lcom/alamchat/app/AuthLinkActivity$$ExternalSyntheticLambda2;-><init>(Lcom/alamchat/app/AuthLinkActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, p2}, Lcom/alamchat/app/AuthLinkActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method private static final onCreate$lambda$2$lambda$0(Lcom/alamchat/app/AuthLinkActivity;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    const-string v1, "\u062a\u0645 \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644"

    invoke-static {v0, v1}, Lcom/alamchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    const-class v0, Lcom/alamchat/app/ChatsActivity;

    .line 41
    new-instance v1, Landroid/content/Intent;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v0, 0x10008000

    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 40
    invoke-virtual {p0, v0}, Lcom/alamchat/app/AuthLinkActivity;->startActivity(Landroid/content/Intent;)V

    .line 45
    invoke-virtual {p0}, Lcom/alamchat/app/AuthLinkActivity;->finish()V

    return-void
.end method

.method private static final onCreate$lambda$2$lambda$1(Lcom/alamchat/app/AuthLinkActivity;Ljava/lang/Exception;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "\u062a\u0639\u0630\u0631 \u0625\u0643\u0645\u0627\u0644 \u0627\u0644\u062f\u062e\u0648\u0644"

    :cond_0
    invoke-static {p0, p1}, Lcom/alamchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 50
    sget-object p1, Lcom/alamchat/app/Flow;->INSTANCE:Lcom/alamchat/app/Flow;

    invoke-virtual {p1, p0}, Lcom/alamchat/app/Flow;->toLogin(Landroid/app/Activity;)V

    return-void
.end method

.method private final paramsOf(Landroid/net/Uri;)Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 57
    invoke-virtual {p1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    return-object p1

    .line 58
    :cond_0
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 59
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v0, "&"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 60
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const/16 v3, 0x3d

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x6

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v2

    if-lez v2, :cond_1

    const/4 v3, 0x0

    .line 62
    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string v4, "substring(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    .line 63
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    move-object v2, p1

    check-cast v2, Ljava/util/Map;

    :try_start_0
    const-string v4, "UTF-8"

    .line 65
    invoke-static {v1, v4}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    :catch_0
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 70
    :cond_2
    check-cast p1, Ljava/util/Map;

    return-object p1
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 16
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 17
    invoke-virtual {p0}, Lcom/alamchat/app/AuthLinkActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    .line 19
    sget-object p1, Lcom/alamchat/app/Flow;->INSTANCE:Lcom/alamchat/app/Flow;

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lcom/alamchat/app/Flow;->toLogin(Landroid/app/Activity;)V

    return-void

    .line 22
    :cond_1
    # بنقرا الـquery والـfragment مع بعض: رابط الـintent بيحط spec في الـfragment،
    # وقراءة الـfragment لوحده كانت بتضيّع n وترمي المستخدم على شاشة الدخول
    invoke-static {p1}, Lcom/alamchat/app/AuthParams;->of(Landroid/net/Uri;)Ljava/util/Map;

    move-result-object p1

    # a link that carries a one-time code gets it redeemed into a session; the old id_token link falls through
    const-string v0, "n"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_no_nonce

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    # الطول مش شرط من عندنا: السيرفر هو اللي بيقول الكود صالح ولا لأ
    if-lez v1, :cond_no_nonce

    move-object v1, p0

    check-cast v1, Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/alamchat/app/Handoff;->start(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :cond_no_nonce
    const-string v0, "id_token"

    .line 23
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_2

    move-object v0, v1

    :cond_2
    const-string v2, "refresh_token"

    .line 24
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_3

    move-object v2, v1

    :cond_3
    const-string v3, "error"

    .line 25
    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_4

    move-object p1, v1

    .line 26
    :cond_4
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_5

    const/4 v3, 0x1

    goto :goto_1

    :cond_5
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_8

    .line 27
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_6

    goto :goto_2

    :cond_6
    const/4 v4, 0x0

    :goto_2
    if-eqz v4, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 28
    :cond_7
    move-object p1, p0

    check-cast p1, Landroid/app/Activity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u0627\u0644\u0631\u0627\u0628\u0637 \u0631\u062c\u0639 \u0645\u0646 \u063a\u064a\u0631 \u0631\u0645\u0632 \u062f\u062e\u0648\u0644"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/alamchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 29
    sget-object v0, Lcom/alamchat/app/Flow;->INSTANCE:Lcom/alamchat/app/Flow;

    invoke-virtual {v0, p1}, Lcom/alamchat/app/Flow;->toLogin(Landroid/app/Activity;)V

    return-void

    .line 32
    :cond_8
    new-instance p1, Ljava/lang/Thread;

    .line 53
    new-instance v1, Lcom/alamchat/app/AuthLinkActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0, v2}, Lcom/alamchat/app/AuthLinkActivity$$ExternalSyntheticLambda0;-><init>(Lcom/alamchat/app/AuthLinkActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    invoke-direct {p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 53
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method
