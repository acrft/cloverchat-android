.class public final Lcom/cloverchat/app/CrashGuard;
.super Ljava/lang/Object;
.source "CrashGuard.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CloverChat"

.field private static installed:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static install(Landroid/content/Context;)V
    .locals 2

    .line 22
    sget-boolean v0, Lcom/cloverchat/app/CrashGuard;->installed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 23
    sput-boolean v0, Lcom/cloverchat/app/CrashGuard;->installed:Z

    .line 24
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 25
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 26
    new-instance v1, Lcom/cloverchat/app/CrashGuard$1;

    invoke-direct {v1, p0, v0}, Lcom/cloverchat/app/CrashGuard$1;-><init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    const-string p0, "CloverChat"

    const-string v0, "crash guard installed"

    .line 45
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
