.class public final Lcom/alamchat/app/Store;
.super Ljava/lang/Object;
.source "Store.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/alamchat/app/Store$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\u0018\u0000 ,2\u00020\u0001:\u0001,B\u000f\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0006\u0010\u001b\u001a\u00020\rJ\u0006\u0010\u001c\u001a\u00020\u001dJ\u0006\u0010\u001e\u001a\u00020\u001fJ\u0008\u0010 \u001a\u0004\u0018\u00010!J\u000e\u0010\"\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$J\u000e\u0010%\u001a\u00020\u001d2\u0006\u0010&\u001a\u00020\rJ\u000e\u0010\'\u001a\u00020\u001d2\u0006\u0010 \u001a\u00020!J\u000e\u0010(\u001a\u00020\u001d2\u0006\u0010)\u001a\u00020\u001fJ\u0006\u0010*\u001a\u00020\u001fJ\u0006\u0010+\u001a\u00020\rR\u000e\u0010\u0005\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R$\u0010\u0008\u001a\u00020\u00072\u0006\u0010\u0006\u001a\u00020\u00078B@BX\u0082\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR$\u0010\u000e\u001a\u00020\r2\u0006\u0010\u0006\u001a\u00020\r8F@BX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R$\u0010\u0015\u001a\u00020\r2\u0006\u0010\u0006\u001a\u00020\r8F@BX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0016\u0010\u0010\"\u0004\u0008\u0017\u0010\u0012R$\u0010\u0018\u001a\u00020\r2\u0006\u0010\u0006\u001a\u00020\r8F@BX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0019\u0010\u0010\"\u0004\u0008\u001a\u0010\u0012\u00a8\u0006-"
    }
    d2 = {
        "Lcom/alamchat/app/Store;",
        "",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "app",
        "value",
        "",
        "expiresAt",
        "getExpiresAt",
        "()J",
        "setExpiresAt",
        "(J)V",
        "",
        "idToken",
        "getIdToken",
        "()Ljava/lang/String;",
        "setIdToken",
        "(Ljava/lang/String;)V",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "refreshToken",
        "getRefreshToken",
        "setRefreshToken",
        "uid",
        "getUid",
        "setUid",
        "cachedPhone",
        "clear",
        "",
        "notifications",
        "",
        "profile",
        "Lorg/json/JSONObject;",
        "save",
        "session",
        "Lcom/alamchat/app/Fb$Sess;",
        "savePhone",
        "phone",
        "saveProfile",
        "setNotifications",
        "on",
        "signedIn",
        "token",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/alamchat/app/Store$Companion;

.field private static final KEY_EXP:Ljava/lang/String; = "expiresAt"

.field private static final KEY_ID:Ljava/lang/String; = "idToken"

.field private static final KEY_NOTIFY:Ljava/lang/String; = "notify"

.field private static final KEY_PHONE:Ljava/lang/String; = "phone"

.field private static final KEY_PROFILE:Ljava/lang/String; = "profile"

.field private static final KEY_REFRESH:Ljava/lang/String; = "refreshToken"

.field private static final KEY_UID:Ljava/lang/String; = "uid"

.field private static volatile instance:Lcom/alamchat/app/Store;


# instance fields
.field private final app:Landroid/content/Context;

.field private final prefs:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/alamchat/app/Store$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/alamchat/app/Store$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/alamchat/app/Store;->Companion:Lcom/alamchat/app/Store$Companion;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "getApplicationContext(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/alamchat/app/Store;->app:Landroid/content/Context;

    const-string v0, "cloverchat_session"

    const/4 v1, 0x0

    .line 13
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "getSharedPreferences(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/alamchat/app/Store;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lcom/alamchat/app/Store;
    .locals 1

    .line 8
    sget-object v0, Lcom/alamchat/app/Store;->instance:Lcom/alamchat/app/Store;

    return-object v0
.end method

.method public static final synthetic access$setInstance$cp(Lcom/alamchat/app/Store;)V
    .locals 0

    .line 8
    sput-object p0, Lcom/alamchat/app/Store;->instance:Lcom/alamchat/app/Store;

    return-void
.end method

.method private final getExpiresAt()J
    .locals 4

    .line 34
    iget-object v0, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "expiresAt"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method private final setExpiresAt(J)V
    .locals 3

    # تاريخ انتهاء صفر أو أقل معناه مفيش توكن جديد، فمبلطّش تاريخ صالح بتاع جلسة شغالة
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :exp_done

    .line 36
    iget-object v0, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "expiresAt"

    invoke-interface {v0, v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :exp_done
    return-void
.end method

.method private final setIdToken(Ljava/lang/String;)V
    .locals 2

    # جلسة محفوظة مبتتمسحش بقيمة فاضية: رد تحديث فاشل أو من غير نت ميمسحش التوكن
    if-eqz p1, :tok_done

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :tok_done


    .line 18
    iget-object v0, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "idToken"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :tok_done
    return-void
.end method

.method private final setRefreshToken(Ljava/lang/String;)V
    .locals 2

    # نفس القاعدة: refresh token فاضي ميمسحش اللي محفوظ
    if-eqz p1, :ref_done

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :ref_done


    .line 24
    iget-object v0, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "refreshToken"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :ref_done
    return-void
.end method

.method private final setUid(Ljava/lang/String;)V
    .locals 2

    # والـuid كمان: مفيش كتابة فاضية فوق حساب شغال
    if-eqz p1, :uid_done

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :uid_done


    .line 30
    iget-object v0, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "uid"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :uid_done
    return-void
.end method


# virtual methods
.method public final cachedPhone()Ljava/lang/String;
    .locals 3

    .line 88
    iget-object v0, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "phone"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    return-object v2
.end method

.method public final clear()V
    .locals 3

    .line 48
    invoke-virtual {p0}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v0

    .line 49
    iget-object v1, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 50
    sget-object v1, Lcom/alamchat/app/BackgroundSync;->INSTANCE:Lcom/alamchat/app/BackgroundSync;

    iget-object v2, p0, Lcom/alamchat/app/Store;->app:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/alamchat/app/BackgroundSync;->cancel(Landroid/content/Context;)V

    .line 51
    sget-object v1, Lcom/alamchat/app/Cache;->INSTANCE:Lcom/alamchat/app/Cache;

    iget-object v2, p0, Lcom/alamchat/app/Store;->app:Landroid/content/Context;

    invoke-virtual {v1, v2, v0}, Lcom/alamchat/app/Cache;->clearAccount(Landroid/content/Context;Ljava/lang/String;)V

    .line 52
    sget-object v0, Lcom/alamchat/app/Cache;->INSTANCE:Lcom/alamchat/app/Cache;

    iget-object v1, p0, Lcom/alamchat/app/Store;->app:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/alamchat/app/Cache;->clearAll(Landroid/content/Context;)V

    return-void
.end method

.method public final getIdToken()Ljava/lang/String;
    .locals 3

    .line 16
    iget-object v0, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "idToken"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    return-object v2
.end method

.method public final getRefreshToken()Ljava/lang/String;
    .locals 3

    .line 22
    iget-object v0, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "refreshToken"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    return-object v2
.end method

.method public final getUid()Ljava/lang/String;
    .locals 3

    .line 28
    iget-object v0, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "uid"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    return-object v2
.end method

.method public final notifications()Z
    .locals 3

    .line 82
    iget-object v0, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "notify"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public final profile()Lorg/json/JSONObject;
    .locals 3

    .line 69
    iget-object v0, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "profile"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, v0

    .line 70
    :goto_0
    move-object v0, v2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    return-object v1

    .line 72
    :cond_2
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    :catch_0
    return-object v1
.end method

.method public final save(Lcom/alamchat/app/Fb$Sess;)V
    .locals 2

    const-string v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    invoke-virtual {p1}, Lcom/alamchat/app/Fb$Sess;->getIdToken()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/alamchat/app/Store;->setIdToken(Ljava/lang/String;)V

    .line 41
    invoke-virtual {p1}, Lcom/alamchat/app/Fb$Sess;->getRefreshToken()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/alamchat/app/Store;->setRefreshToken(Ljava/lang/String;)V

    .line 42
    invoke-virtual {p1}, Lcom/alamchat/app/Fb$Sess;->getUid()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/alamchat/app/Store;->setUid(Ljava/lang/String;)V

    .line 43
    invoke-virtual {p1}, Lcom/alamchat/app/Fb$Sess;->getExpiresAt()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/alamchat/app/Store;->setExpiresAt(J)V

    return-void
.end method

# جلسة جديدة (رابط دخول أو تبديل حساب): بنكتب اللي معاها بالظبط حتى لو حقل فاضي.
# حماية القيم الفاضية في save() للـrefresh على جلسة شغالة بس.
.method public final saveFresh(Lcom/alamchat/app/Fb$Sess;)V
    .locals 4

    const-string v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "idToken"

    invoke-virtual {p1}, Lcom/alamchat/app/Fb$Sess;->getIdToken()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "refreshToken"

    invoke-virtual {p1}, Lcom/alamchat/app/Fb$Sess;->getRefreshToken()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "uid"

    invoke-virtual {p1}, Lcom/alamchat/app/Fb$Sess;->getUid()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "expiresAt"

    invoke-virtual {p1}, Lcom/alamchat/app/Fb$Sess;->getExpiresAt()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final savePhone(Ljava/lang/String;)V
    .locals 2

    const-string v0, "phone"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    iget-object v1, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final saveProfile(Lorg/json/JSONObject;)V
    .locals 2

    const-string v0, "profile"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    iget-object v1, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setNotifications(Z)V
    .locals 2

    .line 85
    iget-object v0, p0, Lcom/alamchat/app/Store;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "notify"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final signedIn()Z
    .locals 2

    # الجلسة المحفوظة = uid + توكن (حالي أو refresh)، مش لازم توكن صالح في اللحظة دي:
    # من غير نت التوكن بيبقى منتهي، وده مش سبب لشاشة دخول ولا لمسح الجلسة.
    invoke-virtual {p0}, Lcom/alamchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :not_signed

    invoke-virtual {p0}, Lcom/alamchat/app/Store;->getIdToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :signed

    invoke-virtual {p0}, Lcom/alamchat/app/Store;->getRefreshToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :signed

    :not_signed
    const/4 v0, 0x0

    return v0

    :signed
    const/4 v0, 0x1

    return v0
.end method

.method public final declared-synchronized token()Ljava/lang/String;
    .locals 9

    monitor-enter p0

    .line 60
    :try_start_0
    invoke-virtual {p0}, Lcom/alamchat/app/Store;->signedIn()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eqz v0, :cond_4

    .line 61
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-direct {p0}, Lcom/alamchat/app/Store;->getExpiresAt()J

    move-result-wide v6

    const/4 v0, 0x1

    cmp-long v8, v4, v6

    if-gez v8, :cond_1

    invoke-virtual {p0}, Lcom/alamchat/app/Store;->getIdToken()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_1

    invoke-virtual {p0}, Lcom/alamchat/app/Store;->getIdToken()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 62
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Lcom/alamchat/app/Store;->getRefreshToken()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    if-nez v0, :cond_3

    .line 63
    sget-object v0, Lcom/alamchat/app/Fb;->INSTANCE:Lcom/alamchat/app/Fb;

    invoke-virtual {p0}, Lcom/alamchat/app/Store;->getRefreshToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/alamchat/app/Fb;->refresh(Ljava/lang/String;)Lcom/alamchat/app/Fb$Sess;

    move-result-object v0

    .line 64
    invoke-virtual {p0, v0}, Lcom/alamchat/app/Store;->save(Lcom/alamchat/app/Fb$Sess;)V

    .line 65
    invoke-virtual {v0}, Lcom/alamchat/app/Fb$Sess;->getIdToken()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 62
    :cond_3
    :try_start_2
    new-instance v0, Lcom/alamchat/app/ApiError;

    const-string v4, "\u0627\u0646\u062a\u0647\u062a \u0627\u0644\u062c\u0644\u0633\u0629\u060c \u0633\u062c\u0651\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0645\u0646 \u062c\u062f\u064a\u062f"

    invoke-direct {v0, v4, v3, v2, v1}, Lcom/alamchat/app/ApiError;-><init>(Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0

    .line 60
    :cond_4
    new-instance v0, Lcom/alamchat/app/ApiError;

    const-string v4, "\u0633\u062c\u0651\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0627\u0644\u0623\u0648\u0644"

    invoke-direct {v0, v4, v3, v2, v1}, Lcom/alamchat/app/ApiError;-><init>(Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
