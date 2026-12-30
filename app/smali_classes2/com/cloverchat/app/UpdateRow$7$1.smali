.class Lcom/cloverchat/app/UpdateRow$7$1;
.super Ljava/lang/Object;
.source "UpdateRow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/UpdateRow$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cloverchat/app/UpdateRow$7;

.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$btn:Landroid/widget/TextView;

.field private final synthetic val$f:Lcom/cloverchat/app/UpdateRow$Result;

.field private final synthetic val$last:Landroid/widget/TextView;

.field private final synthetic val$status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/UpdateRow$7;Landroid/widget/TextView;Lcom/cloverchat/app/UpdateRow$Result;Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0

    .line 509
    iput-object p1, p0, Lcom/cloverchat/app/UpdateRow$7$1;->this$1:Lcom/cloverchat/app/UpdateRow$7;

    iput-object p2, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$btn:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iput-object p4, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$status:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$a:Landroid/app/Activity;

    iput-object p6, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$last:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 512
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$btn:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 513
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget v0, v0, Lcom/cloverchat/app/UpdateRow$Result;->state:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "\u0622\u062e\u0631 \u062a\u062d\u0642\u0642 \u0646\u0627\u062c\u062d: "

    const-string v3, "upd_new"

    const-string v4, "upd_ok_at"

    const-string v5, ")"

    const-string v6, "\u062a\u062d\u0642\u0642"

    const-string v7, ""

    const/4 v8, 0x0

    if-nez v0, :cond_1

    .line 514
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 515
    invoke-static {v8}, Lcom/cloverchat/app/UpdateRow;->access$5(Ljava/lang/String;)V

    .line 516
    invoke-static {v7}, Lcom/cloverchat/app/UpdateRow;->access$6(Ljava/lang/String;)V

    .line 517
    invoke-static {v7}, Lcom/cloverchat/app/UpdateRow;->access$7(Ljava/lang/String;)V

    .line 518
    invoke-static {v7}, Lcom/cloverchat/app/UpdateRow;->access$8(Ljava/lang/String;)V

    .line 519
    iget-object v7, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$status:Landroid/widget/TextView;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u0623\u0646\u062a \u0639\u0644\u0649 \u0623\u062d\u062f\u062b \u0625\u0635\u062f\u0627\u0631 ("

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$a:Landroid/app/Activity;

    invoke-static {v9}, Lcom/cloverchat/app/UpdateRow;->versionName(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 520
    iget-object v5, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$btn:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 521
    iget-object v5, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$a:Landroid/app/Activity;

    invoke-static {v5}, Lcom/cloverchat/app/UpdateRow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    .line 522
    invoke-interface {v5, v4, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const/4 v4, 0x0

    .line 523
    invoke-interface {v5, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 524
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 525
    iget-object v3, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$last:Landroid/widget/TextView;

    if-eqz v3, :cond_0

    .line 526
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/cloverchat/app/UpdateRow;->stamp(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 528
    :cond_0
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/Nav;->refresh(Landroid/app/Activity;)V

    goto/16 :goto_3

    .line 529
    :cond_1
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget v0, v0, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    if-ne v0, v1, :cond_8

    .line 530
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v0, v0, Lcom/cloverchat/app/UpdateRow$Result;->tag:Ljava/lang/String;

    invoke-static {v0}, Lcom/cloverchat/app/UpdateRow;->access$5(Ljava/lang/String;)V

    .line 531
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v0, v0, Lcom/cloverchat/app/UpdateRow$Result;->apk:Ljava/lang/String;

    invoke-static {v0}, Lcom/cloverchat/app/UpdateRow;->access$6(Ljava/lang/String;)V

    .line 532
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v0, v0, Lcom/cloverchat/app/UpdateRow$Result;->apkAlt:Ljava/lang/String;

    invoke-static {v0}, Lcom/cloverchat/app/UpdateRow;->access$9(Ljava/lang/String;)V

    .line 533
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v0, v0, Lcom/cloverchat/app/UpdateRow$Result;->md5:Ljava/lang/String;

    invoke-static {v0}, Lcom/cloverchat/app/UpdateRow;->access$7(Ljava/lang/String;)V

    .line 534
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-wide v8, v0, Lcom/cloverchat/app/UpdateRow$Result;->size:J

    invoke-static {v8, v9}, Lcom/cloverchat/app/UpdateRow;->access$10(J)V

    .line 536
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v0, v0, Lcom/cloverchat/app/UpdateRow$Result;->versionName:Ljava/lang/String;

    if-nez v0, :cond_2

    move-object v0, v7

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v0, v0, Lcom/cloverchat/app/UpdateRow$Result;->versionName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lcom/cloverchat/app/UpdateRow;->access$8(Ljava/lang/String;)V

    .line 537
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-wide v8, v0, Lcom/cloverchat/app/UpdateRow$Result;->size:J

    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-lez v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-wide v6, v6, Lcom/cloverchat/app/UpdateRow$Result;->size:J

    invoke-static {v6, v7}, Lcom/cloverchat/app/Install;->bytesText(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 538
    :cond_3
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$status:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/cloverchat/app/UpdateRow;->access$11()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_4

    .line 539
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u0625\u0635\u062f\u0627\u0631 \u062c\u062f\u064a\u062f ("

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v9, v9, Lcom/cloverchat/app/UpdateRow$Result;->tag:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    .line 540
    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u0625\u0635\u062f\u0627\u0631 \u062c\u062f\u064a\u062f: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/cloverchat/app/UpdateRow;->access$11()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v9, v9, Lcom/cloverchat/app/UpdateRow$Result;->tag:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_1
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 538
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 541
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v0, v0, Lcom/cloverchat/app/UpdateRow$Result;->md5:Ljava/lang/String;

    iget-object v5, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-wide v5, v5, Lcom/cloverchat/app/UpdateRow$Result;->size:J

    invoke-static {v0, v5, v6}, Lcom/cloverchat/app/Install;->setExpect(Ljava/lang/String;J)V

    .line 542
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$a:Landroid/app/Activity;

    iget-object v5, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v5, v5, Lcom/cloverchat/app/UpdateRow$Result;->md5:Ljava/lang/String;

    invoke-static {v0, v5}, Lcom/cloverchat/app/Install;->hasVerified(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 544
    iget-object v5, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$btn:Landroid/widget/TextView;

    const-string v6, "\u062a\u062b\u0628\u064a\u062a"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 546
    :cond_5
    iget-object v5, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$btn:Landroid/widget/TextView;

    const-string v6, "\u062a\u062d\u062f\u064a\u062b"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    if-nez v0, :cond_6

    .line 549
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$a:Landroid/app/Activity;

    iget-object v5, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v5, v5, Lcom/cloverchat/app/UpdateRow$Result;->apk:Ljava/lang/String;

    iget-object v6, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v6, v6, Lcom/cloverchat/app/UpdateRow$Result;->apkAlt:Ljava/lang/String;

    iget-object v7, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v7, v7, Lcom/cloverchat/app/UpdateRow$Result;->md5:Ljava/lang/String;

    invoke-static {v0, v5, v6, v7}, Lcom/cloverchat/app/Prefetch;->start(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 551
    :cond_6
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/UpdateRow;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 552
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-interface {v0, v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 553
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 554
    iget-object v1, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v3, v3, Lcom/cloverchat/app/UpdateRow$Result;->tag:Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/cloverchat/app/UpdateRow;->notifyNew(Landroid/content/Context;Ljava/lang/String;)V

    const-string v1, "upd_tag"

    .line 555
    iget-object v3, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v3, v3, Lcom/cloverchat/app/UpdateRow$Result;->tag:Ljava/lang/String;

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v1, "upd_body"

    .line 556
    iget-object v3, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v3, v3, Lcom/cloverchat/app/UpdateRow$Result;->note:Ljava/lang/String;

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 557
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 558
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$last:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 559
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/cloverchat/app/UpdateRow;->stamp(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 561
    :cond_7
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/cloverchat/app/Nav;->refresh(Landroid/app/Activity;)V

    goto :goto_3

    .line 562
    :cond_8
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget v0, v0, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_9

    .line 563
    invoke-static {v8}, Lcom/cloverchat/app/UpdateRow;->access$5(Ljava/lang/String;)V

    .line 564
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0641\u064a\u0647 \u0625\u0635\u062f\u0627\u0631 \u0623\u062d\u062f\u062b "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget-object v2, v2, Lcom/cloverchat/app/UpdateRow$Result;->tag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u0628\u0633 \u0645\u0641\u064a\u0647\u0648\u0634 \u0631\u0627\u0628\u0637 APK"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 565
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$btn:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 566
    :cond_9
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget v0, v0, Lcom/cloverchat/app/UpdateRow$Result;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_a

    .line 567
    invoke-static {v8}, Lcom/cloverchat/app/UpdateRow;->access$5(Ljava/lang/String;)V

    .line 568
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$status:Landroid/widget/TextView;

    const-string v1, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u062a\u0623\u0643\u062f \u0645\u0646 \u0627\u0644\u062a\u062d\u062f\u064a\u062b \u062f\u0644\u0648\u0642\u062a\u064a \u2014 \u0645\u0641\u064a\u0634 \u0646\u062a"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 569
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$btn:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 570
    :cond_a
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$f:Lcom/cloverchat/app/UpdateRow$Result;

    iget v0, v0, Lcom/cloverchat/app/UpdateRow$Result;->state:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, 0x3

    const-string v2, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u062a\u0623\u0643\u062f \u0645\u0646 \u0627\u0644\u062a\u062d\u062f\u064a\u062b \u062f\u0644\u0648\u0642\u062a\u064a\u060c \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    if-ne v0, v1, :cond_b

    .line 571
    :try_start_2
    invoke-static {v8}, Lcom/cloverchat/app/UpdateRow;->access$5(Ljava/lang/String;)V

    .line 572
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$status:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 573
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$btn:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 575
    :cond_b
    invoke-static {v8}, Lcom/cloverchat/app/UpdateRow;->access$5(Ljava/lang/String;)V

    .line 576
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$status:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 577
    iget-object v0, p0, Lcom/cloverchat/app/UpdateRow$7$1;->val$btn:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :goto_3
    return-void
.end method
