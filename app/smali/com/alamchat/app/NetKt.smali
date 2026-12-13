.class public final Lcom/alamchat/app/NetKt;
.super Ljava/lang/Object;
.source "Net.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u0008\n\u0002\u0008\u0004\u001a\u0018\u0010\u0006\u001a\u00020\u00012\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0001H\u0002\u001a\u000e\u0010\n\u001a\u00020\u00012\u0006\u0010\u000b\u001a\u00020\u0001\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0001X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    d2 = {
        "DB_BASE",
        "",
        "FIREBASE_API_KEY",
        "GOOGLE_WEB_CLIENT_ID",
        "PUSH_BASE",
        "WORKER_BASE",
        "describeError",
        "status",
        "",
        "body",
        "enc",
        "value",
        "app_release"
    }
    k = 0x2
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final DB_BASE:Ljava/lang/String; = "https://alamchat1-default-rtdb.firebaseio.com"

.field public static final FIREBASE_API_KEY:Ljava/lang/String; = "AIzaSyABGafeXJFbW3ARrU6MJ7MNhsfj4ML-k-Y"

.field public static final GOOGLE_WEB_CLIENT_ID:Ljava/lang/String; = "165465387126-91h9f02vu1fmptvod37070efemic17e9.apps.googleusercontent.com"

.field public static final PUSH_BASE:Ljava/lang/String; = "https://cloverchat-push.eldinalam91.workers.dev"

.field public static final WORKER_BASE:Ljava/lang/String; = "https://still-frost-fc39.eldinalam91.workers.dev"


# direct methods
.method public static final synthetic access$describeError(ILjava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/alamchat/app/NetKt;->describeError(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final describeError(ILjava/lang/String;)Ljava/lang/String;
    .locals 10

    # أثناء تبديل الحساب: الرفض أثر انتقالي، مش رسالة للمستخدم
    invoke-static {}, Lcom/alamchat/app/Switching;->take()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cc_no_switch

    return-object v0

    :cc_no_switch
    # بعد الرسالة الواحدة: أي خطأ أثناء نافذة التبديل بيترجع فاضي (الـtoast بيتجاهل الفاضي)
    invoke-static {}, Lcom/alamchat/app/Switching;->active()Z

    move-result v1

    if-eqz v1, :cc_real_error

    return-object v0

    :cc_real_error
    const-string v0, "error"

    .line 20
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 24
    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 25
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-string v6, "message"

    const-string v7, "optString(...)"

    if-eqz v5, :cond_1

    .line 26
    :try_start_1
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 27
    instance-of v8, v5, Lorg/json/JSONObject;

    if-eqz v8, :cond_0

    .line 28
    check-cast v5, Lorg/json/JSONObject;

    invoke-virtual {v5, v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v8, v5

    move-object v5, v1

    goto :goto_0

    .line 30
    :cond_0
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v8, v1

    goto :goto_0

    :cond_1
    move-object v5, v1

    move-object v8, v5

    .line 33
    :goto_0
    :try_start_2
    move-object v9, v5

    check-cast v9, Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-nez v9, :cond_2

    const/4 v9, 0x1

    goto :goto_1

    :cond_2
    const/4 v9, 0x0

    :goto_1
    if-eqz v9, :cond_3

    invoke-virtual {v4, v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v6

    .line 34
    :cond_3
    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-nez v6, :cond_4

    const/4 v6, 0x1

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    :goto_2
    if-eqz v6, :cond_5

    invoke-virtual {v4, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :catch_0
    nop

    move-object v1, v5

    goto :goto_3

    :catch_1
    nop

    move-object v8, v1

    :goto_3
    move-object v5, v1

    .line 37
    :cond_5
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "toUpperCase(...)"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    check-cast v1, Ljava/lang/CharSequence;

    const-string v4, "INVALID_CUSTOM_TOKEN"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v1, v4, v3, v6, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const-string v5, "\u0643\u0648\u062f \u0627\u0644\u062f\u062e\u0648\u0644 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d\u060c \u0627\u0628\u062f\u0623 \u0645\u0646 \u062c\u062f\u064a\u062f"

    goto/16 :goto_5

    :cond_6
    const-string v4, "INVALID_ID_TOKEN"

    .line 40
    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v1, v4, v3, v6, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    const-string v4, "TOKEN_EXPIRED"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v1, v4, v3, v6, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto/16 :goto_4

    :cond_7
    const-string v4, "USER_DISABLED"

    .line 41
    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v1, v4, v3, v6, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    const-string v5, "\u0627\u0644\u062d\u0633\u0627\u0628 \u0645\u0648\u0642\u0648\u0641"

    goto/16 :goto_5

    :cond_8
    const-string v4, "EMAIL_NOT_FOUND"

    .line 42
    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v1, v4, v3, v6, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v5, "\u0627\u0644\u062d\u0633\u0627\u0628 \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f"

    goto/16 :goto_5

    .line 43
    :cond_9
    check-cast p1, Ljava/lang/CharSequence;

    const-string v1, "Permission denied"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {p1, v1, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_a

    const-string v5, "\u0645\u0627\u0644\u0643\u0634 \u0635\u0644\u0627\u062d\u064a\u0629 \u0644\u0644\u0648\u0635\u0648\u0644 \u0644\u0644\u0628\u064a\u0627\u0646\u0627\u062a \u062f\u064a"

    goto :goto_5

    :cond_a
    const/16 p1, 0x191

    if-ne p0, p1, :cond_b

    const-string v5, "\u0645\u0634 \u0645\u0633\u0645\u0648\u062d \u0628\u0627\u0644\u062f\u062e\u0648\u0644\u060c \u062c\u0631\u0651\u0628 \u062a\u0633\u062c\u0651\u0644 \u0645\u0646 \u062c\u062f\u064a\u062f"

    goto :goto_5

    :cond_b
    const/16 p1, 0x193

    if-ne p0, p1, :cond_c

    const-string v5, "\u0645\u0634 \u0645\u0633\u0645\u0648\u062d \u0628\u0627\u0644\u0648\u0635\u0648\u0644 \u0644\u0644\u0628\u064a\u0627\u0646\u0627\u062a \u062f\u064a"

    goto :goto_5

    :cond_c
    const/16 p1, 0x194

    if-ne p0, p1, :cond_d

    const-string v5, "\u0645\u0641\u064a\u0634 \u062d\u0627\u062c\u0629 \u0639\u0644\u0649 \u0627\u0644\u0639\u0646\u0648\u0627\u0646 \u062f\u0647"

    goto :goto_5

    :cond_d
    const/16 p1, 0x19c

    if-ne p0, p1, :cond_e

    const-string v5, "\u062d\u0635\u0644 \u062a\u0639\u0627\u0631\u0636 \u0641\u064a \u0627\u0644\u062d\u0641\u0638\u060c \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    goto :goto_5

    :cond_e
    const/16 p1, 0x1ad

    if-ne p0, p1, :cond_f

    const-string v5, "\u0645\u062d\u0627\u0648\u0644\u0627\u062a \u0643\u062a\u064a\u0631\u060c \u0627\u0633\u062a\u0646\u0649 \u0634\u0648\u064a\u0629 \u0648\u062c\u0631\u0651\u0628"

    goto :goto_5

    :cond_f
    const/16 p1, 0x1f4

    if-lt p0, p1, :cond_10

    const-string v5, "\u0627\u0644\u0633\u064a\u0631\u0641\u0631 \u0645\u0634 \u0631\u0627\u062f\u0651 \u062f\u0644\u0648\u0642\u062a\u064a\u060c \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    goto :goto_5

    .line 50
    :cond_10
    move-object p1, v5

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_11

    const/4 v3, 0x1

    :cond_11
    if-eqz v3, :cond_12

    invoke-static {v5, v0, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_12

    goto :goto_5

    :cond_12
    const/16 p1, 0x190

    if-ne p0, p1, :cond_13

    const-string v5, "\u0627\u0644\u0637\u0644\u0628 \u0645\u0634 \u0645\u0638\u0628\u0648\u0637\u060c \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    goto :goto_5

    .line 52
    :cond_13
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u062d\u0635\u0644 \u062e\u0637\u0623 \u0641\u064a \u0627\u0644\u0627\u062a\u0635\u0627\u0644 ("

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_5

    :cond_14
    :goto_4
    const-string v5, "\u0627\u0646\u062a\u0647\u062a \u0627\u0644\u062c\u0644\u0633\u0629\u060c \u0633\u062c\u0651\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0645\u0646 \u062c\u062f\u064a\u062f"

    :goto_5
    return-object v5
.end method

.method public static final enc(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "value"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "UTF-8"

    .line 17
    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "encode(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
