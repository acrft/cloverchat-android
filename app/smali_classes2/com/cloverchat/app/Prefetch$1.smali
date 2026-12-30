.class Lcom/cloverchat/app/Prefetch$1;
.super Ljava/lang/Object;
.source "Prefetch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Prefetch;->start(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Landroid/app/Activity;

.field private final synthetic val$alt:Ljava/lang/String;

.field private final synthetic val$md5:Ljava/lang/String;

.field private final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/cloverchat/app/Prefetch$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/cloverchat/app/Prefetch$1;->val$md5:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/Prefetch$1;->val$url:Ljava/lang/String;

    iput-object p4, p0, Lcom/cloverchat/app/Prefetch$1;->val$alt:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 117
    sget-object v0, Lcom/cloverchat/app/Prefetch;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 118
    :try_start_0
    invoke-static {}, Lcom/cloverchat/app/Prefetch;->access$0()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 119
    invoke-static {v2}, Lcom/cloverchat/app/Prefetch;->access$1(Z)V

    .line 120
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    return-void

    :cond_0
    const/4 v1, -0x1

    .line 123
    :try_start_1
    iget-object v3, p0, Lcom/cloverchat/app/Prefetch$1;->val$a:Landroid/app/Activity;

    invoke-static {v3}, Lcom/cloverchat/app/Prefetch;->part(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v3

    .line 124
    iget-object v4, p0, Lcom/cloverchat/app/Prefetch$1;->val$a:Landroid/app/Activity;

    iget-object v5, p0, Lcom/cloverchat/app/Prefetch$1;->val$md5:Ljava/lang/String;

    invoke-static {v4, v5}, Lcom/cloverchat/app/Prefetch;->partMatches(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-nez v4, :cond_1

    .line 126
    :try_start_2
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 129
    :catchall_0
    :try_start_3
    iget-object v4, p0, Lcom/cloverchat/app/Prefetch$1;->val$a:Landroid/app/Activity;

    iget-object v5, p0, Lcom/cloverchat/app/Prefetch$1;->val$md5:Ljava/lang/String;

    invoke-static {v4, v5}, Lcom/cloverchat/app/Prefetch;->writeMeta(Landroid/app/Activity;Ljava/lang/String;)V

    .line 131
    :cond_1
    new-instance v4, Lcom/cloverchat/app/Prefetch$1$1;

    invoke-direct {v4, p0}, Lcom/cloverchat/app/Prefetch$1$1;-><init>(Lcom/cloverchat/app/Prefetch$1;)V

    .line 138
    iget-object v5, p0, Lcom/cloverchat/app/Prefetch$1;->val$url:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-static {v5, v3, v4, v6}, Lcom/cloverchat/app/Install;->download(Ljava/lang/String;Ljava/io/File;Lcom/cloverchat/app/Install$Progress;Landroid/app/Activity;)I

    move-result v5

    const/16 v7, 0x1f3

    if-ne v5, v7, :cond_2

    .line 141
    invoke-static {v3}, Lcom/cloverchat/app/Install;->wipe(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 188
    :try_start_4
    invoke-static {v2}, Lcom/cloverchat/app/Prefetch;->access$1(Z)V

    .line 189
    sput v1, Lcom/cloverchat/app/Prefetch;->pct:I

    .line 142
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    return-void

    :cond_2
    const/16 v8, 0xc8

    if-eq v5, v8, :cond_3

    .line 144
    :try_start_5
    iget-object v9, p0, Lcom/cloverchat/app/Prefetch$1;->val$alt:Ljava/lang/String;

    if-eqz v9, :cond_3

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_3

    iget-object v9, p0, Lcom/cloverchat/app/Prefetch$1;->val$alt:Ljava/lang/String;

    iget-object v10, p0, Lcom/cloverchat/app/Prefetch$1;->val$url:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    if-nez v9, :cond_3

    .line 146
    :try_start_6
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 149
    :catchall_1
    :try_start_7
    iget-object v5, p0, Lcom/cloverchat/app/Prefetch$1;->val$alt:Ljava/lang/String;

    invoke-static {v5, v3, v4, v6}, Lcom/cloverchat/app/Install;->download(Ljava/lang/String;Ljava/io/File;Lcom/cloverchat/app/Install$Progress;Landroid/app/Activity;)I

    move-result v5

    if-ne v5, v7, :cond_3

    .line 151
    invoke-static {v3}, Lcom/cloverchat/app/Install;->wipe(Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 188
    :try_start_8
    invoke-static {v2}, Lcom/cloverchat/app/Prefetch;->access$1(Z)V

    .line 189
    sput v1, Lcom/cloverchat/app/Prefetch;->pct:I

    .line 152
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    return-void

    .line 155
    :cond_3
    :try_start_9
    iget-object v4, p0, Lcom/cloverchat/app/Prefetch$1;->val$md5:Ljava/lang/String;

    invoke-static {v4}, Lcom/cloverchat/app/Install;->expectFor(Ljava/lang/String;)J

    move-result-wide v6

    if-ne v5, v8, :cond_4

    const-wide/16 v9, 0x0

    cmp-long v4, v6, v9

    if-lez v4, :cond_4

    .line 156
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v9

    cmp-long v4, v9, v6

    if-eqz v4, :cond_4

    .line 157
    invoke-static {v3}, Lcom/cloverchat/app/Install;->wipe(Ljava/io/File;)V

    const-string v4, "\u0627\u0644\u0645\u0644\u0641 \u0646\u0627\u0642\u0635"

    .line 158
    invoke-static {v4}, Lcom/cloverchat/app/Prefetch;->access$4(Ljava/lang/String;)V

    const/4 v5, -0x3

    :cond_4
    if-ne v5, v8, :cond_7

    .line 161
    iget-object v4, p0, Lcom/cloverchat/app/Prefetch$1;->val$md5:Ljava/lang/String;

    if-eqz v4, :cond_7

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_7

    .line 162
    invoke-static {v3}, Lcom/cloverchat/app/Install;->md5(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 163
    iget-object v5, p0, Lcom/cloverchat/app/Prefetch$1;->val$md5:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 164
    iget-object v4, p0, Lcom/cloverchat/app/Prefetch$1;->val$a:Landroid/app/Activity;

    invoke-static {v4}, Lcom/cloverchat/app/Prefetch;->ready(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 166
    :try_start_a
    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 169
    :catchall_2
    :try_start_b
    invoke-virtual {v3, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 170
    iget-object v3, p0, Lcom/cloverchat/app/Prefetch$1;->val$a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/cloverchat/app/Prefetch$1;->val$md5:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/cloverchat/app/Prefetch;->markDone(Landroid/app/Activity;Ljava/lang/String;)V

    const-string v3, "\u062c\u0627\u0647\u0632"

    .line 171
    invoke-static {v3}, Lcom/cloverchat/app/Prefetch;->access$4(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    const-string v3, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u062d\u0641\u0638 \u0627\u0644\u0645\u0644\u0641"

    .line 173
    invoke-static {v3}, Lcom/cloverchat/app/Prefetch;->access$4(Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_0

    .line 177
    :cond_6
    :try_start_c
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    :catchall_3
    :try_start_d
    const-string v3, "\u0627\u0644\u0628\u0635\u0645\u0629 \u0645\u0634 \u0645\u0637\u0627\u0628\u0642\u0629"

    .line 180
    invoke-static {v3}, Lcom/cloverchat/app/Prefetch;->access$4(Ljava/lang/String;)V

    goto :goto_0

    :cond_7
    if-eq v5, v8, :cond_8

    .line 183
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0648\u0642\u0641: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/cloverchat/app/Prefetch;->access$4(Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 188
    :cond_8
    :goto_0
    :try_start_e
    invoke-static {v2}, Lcom/cloverchat/app/Prefetch;->access$1(Z)V

    .line 189
    :goto_1
    sput v1, Lcom/cloverchat/app/Prefetch;->pct:I
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    goto :goto_2

    :catchall_4
    :try_start_f
    const-string v3, "\u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0648\u0642\u0641"

    .line 186
    invoke-static {v3}, Lcom/cloverchat/app/Prefetch;->access$4(Ljava/lang/String;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 188
    :try_start_10
    invoke-static {v2}, Lcom/cloverchat/app/Prefetch;->access$1(Z)V

    goto :goto_1

    .line 117
    :goto_2
    monitor-exit v0

    return-void

    :catchall_5
    move-exception v3

    .line 188
    invoke-static {v2}, Lcom/cloverchat/app/Prefetch;->access$1(Z)V

    .line 189
    sput v1, Lcom/cloverchat/app/Prefetch;->pct:I

    .line 190
    throw v3

    :catchall_6
    move-exception v1

    .line 117
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    throw v1
.end method
