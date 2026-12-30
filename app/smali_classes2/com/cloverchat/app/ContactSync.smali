.class public final Lcom/cloverchat/app/ContactSync;
.super Ljava/lang/Object;
.source "ContactSync.java"


# static fields
.field public static final AUTHORITY:Ljava/lang/String; = "com.android.contacts"

.field private static final KEY_LAST:Ljava/lang/String; = "lastAt"

.field private static final KEY_ON:Ljava/lang/String; = "enabled"

.field private static final PREFS:Ljava/lang/String; = "cloverchat_contacts_sync"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Landroid/content/Context;)Ljava/util/List;
    .locals 0

    .line 171
    invoke-static {p0}, Lcom/cloverchat/app/ContactSync;->readPhones(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static enabled(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x1

    .line 34
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/ContactSync;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "enabled"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v0
.end method

.method public static enabledFrom(Landroid/content/Context;)Z
    .locals 0

    .line 42
    invoke-static {p0}, Lcom/cloverchat/app/ContactSync;->enabled(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static lastAt(Landroid/content/Context;)J
    .locals 3

    const-wide/16 v0, 0x0

    .line 54
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/ContactSync;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "lastAt"

    invoke-interface {p0, v2, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-wide v0
.end method

.method public static lastLine(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    .line 212
    invoke-static {p0}, Lcom/cloverchat/app/ContactSync;->lastAt(Landroid/content/Context;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gtz p0, :cond_0

    const-string p0, "\u0644\u0633\u0647 \u0645\u0627 \u0627\u062a\u0639\u0645\u0644\u062a\u0634 \u0645\u0632\u0627\u0645\u0646\u0629"

    return-object p0

    .line 217
    :cond_0
    :try_start_0
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string v2, "d MMMM yyyy \'\u0641\u064a\' h:mm a"

    new-instance v3, Ljava/util/Locale;

    const-string v4, "ar"

    const-string v5, "EG"

    invoke-direct {v3, v4, v5}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 218
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0622\u062e\u0631 \u0645\u0632\u0627\u0645\u0646\u0629 \u0641\u064a "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const-string p0, "\u0622\u062e\u0631 \u0645\u0632\u0627\u0645\u0646\u0629 \u0627\u062a\u0633\u062c\u0644\u062a"

    return-object p0
.end method

.method public static markSynced(Landroid/content/Context;)V
    .locals 3

    .line 63
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/ContactSync;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "lastAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 204
    :try_start_0
    sget-object v0, Lcom/cloverchat/app/ContactsActivity;->Companion:Lcom/cloverchat/app/ContactsActivity$Companion;

    invoke-virtual {v0, p0}, Lcom/cloverchat/app/ContactsActivity$Companion;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    nop

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    .line 206
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static p(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 28
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "cloverchat_contacts_sync"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static perform(Landroid/content/Context;Landroid/accounts/Account;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    :try_start_0
    const-string v0, "com.android.contacts"

    .line 78
    invoke-static {p1, v0}, Landroid/content/ContentResolver;->getIsSyncable(Landroid/accounts/Account;Ljava/lang/String;)I

    move-result p1

    if-gtz p1, :cond_1

    return-void

    .line 83
    :cond_1
    invoke-static {p0}, Lcom/cloverchat/app/ContactSync;->enabled(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2

    return-void

    .line 86
    :cond_2
    invoke-static {p0}, Lcom/cloverchat/app/ContactSync;->runNow(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static readPhones(Landroid/content/Context;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "data1"

    .line 172
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    .line 175
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 176
    sget-object v4, Landroid/provider/ContactsContract$CommonDataKinds$Phone;->CONTENT_URI:Landroid/net/Uri;

    const/4 p0, 0x1

    new-array v5, p0, [Ljava/lang/String;

    const/4 p0, 0x0

    aput-object v0, v5, p0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 175
    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez p0, :cond_1

    if-eqz p0, :cond_0

    .line 194
    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    return-object v1

    .line 182
    :cond_1
    :try_start_2
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 183
    :cond_2
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v3, :cond_3

    if-eqz p0, :cond_5

    .line 194
    :try_start_3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_2

    :cond_3
    if-gez v0, :cond_4

    move-object v3, v2

    goto :goto_1

    .line 184
    :cond_4
    :try_start_4
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 185
    :goto_1
    invoke-static {v3}, Lcom/cloverchat/app/ContactSync;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 186
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_2

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 187
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-object v2, p0

    :catchall_2
    if-eqz v2, :cond_5

    .line 194
    :try_start_5
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    :cond_5
    :goto_2
    return-object v1
.end method

.method public static runNow(Landroid/content/Context;)V
    .locals 2

    if-eqz p0, :cond_1

    .line 97
    invoke-static {p0}, Lcom/cloverchat/app/ContactSync;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 100
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 101
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/cloverchat/app/ContactSync$1;

    invoke-direct {v1, p0}, Lcom/cloverchat/app/ContactSync$1;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    .line 166
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setPriority(I)V

    .line 167
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setEnabled(Landroid/content/Context;Z)V
    .locals 1

    .line 47
    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/ContactSync;->p(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "enabled"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
