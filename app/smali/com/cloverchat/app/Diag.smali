.class public final Lcom/cloverchat/app/Diag;
.super Ljava/lang/Object;
.source "Diag.java"


# static fields
.field public static final LOG:Z = true

.field private static final TAG:Ljava/lang/String; = "CCPROFILE"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static head(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "(null)"

    if-nez p0, :ret_null

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x12c

    if-le v1, v2, :ok

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :ok
    return-object v0

    :ret_null
    return-object v0
.end method

.method public static http(Ljava/lang/String;)V
    .locals 2

    sget-boolean v0, Lcom/cloverchat/app/Diag;->LOG:Z

    if-nez v0, :done

    const-string v0, "CCPROFILE"

    invoke-static {p0}, Lcom/cloverchat/app/Diag;->head(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :done
    return-void
.end method

.method public static profileMiss(Ljava/lang/String;)V
    .locals 3

    sget-boolean v0, Lcom/cloverchat/app/Diag;->LOG:Z

    if-nez v0, :done

    const-string v0, "CCPROFILE"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "profile missing for uid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :done
    return-void
.end method
