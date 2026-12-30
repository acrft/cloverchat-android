.class final Lcom/cloverchat/app/UpdateRow$Result;
.super Ljava/lang/Object;
.source "UpdateRow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cloverchat/app/UpdateRow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Result"
.end annotation


# instance fields
.field apk:Ljava/lang/String;

.field apkAlt:Ljava/lang/String;

.field code:I

.field detail:Ljava/lang/String;

.field md5:Ljava/lang/String;

.field note:Ljava/lang/String;

.field size:J

.field state:I

.field tag:Ljava/lang/String;

.field version:I

.field versionName:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 3

    .line 587
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 591
    iput-object v0, p0, Lcom/cloverchat/app/UpdateRow$Result;->versionName:Ljava/lang/String;

    .line 592
    iput-object v0, p0, Lcom/cloverchat/app/UpdateRow$Result;->tag:Ljava/lang/String;

    .line 593
    iput-object v0, p0, Lcom/cloverchat/app/UpdateRow$Result;->apk:Ljava/lang/String;

    .line 594
    iput-object v0, p0, Lcom/cloverchat/app/UpdateRow$Result;->apkAlt:Ljava/lang/String;

    .line 595
    iput-object v0, p0, Lcom/cloverchat/app/UpdateRow$Result;->note:Ljava/lang/String;

    .line 596
    iput-object v0, p0, Lcom/cloverchat/app/UpdateRow$Result;->md5:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 597
    iput-wide v1, p0, Lcom/cloverchat/app/UpdateRow$Result;->size:J

    .line 598
    iput-object v0, p0, Lcom/cloverchat/app/UpdateRow$Result;->detail:Ljava/lang/String;

    return-void
.end method
