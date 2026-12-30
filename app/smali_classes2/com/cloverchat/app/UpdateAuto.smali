.class public final Lcom/cloverchat/app/UpdateAuto;
.super Ljava/lang/Object;
.source "UpdateAuto.java"


# static fields
.field private static final GAP_MS:J = 0x1b7740L

.field private static final KEY_AT:Ljava/lang/String; = "upd_checked_at"

.field private static final PREFS:Ljava/lang/String; = "cloverchat_ui"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static maybeCheck(Landroid/app/Activity;)V
    .locals 9

    const-string v0, "upd_checked_at"

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v1, "cloverchat_ui"

    const/4 v2, 0x0

    .line 27
    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 28
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    .line 29
    invoke-interface {v1, v0, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    cmp-long v8, v6, v4

    if-lez v8, :cond_1

    sub-long v4, v2, v6

    const-wide/32 v6, 0x1b7740

    cmp-long v8, v4, v6

    if-gez v8, :cond_1

    return-void

    .line 33
    :cond_1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 34
    invoke-static {p0}, Lcom/cloverchat/app/Updater;->check(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
