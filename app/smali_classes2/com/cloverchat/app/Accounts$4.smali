.class Lcom/cloverchat/app/Accounts$4;
.super Ljava/lang/Object;
.source "Accounts.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/Accounts;->removeTokenAsync(Ljava/lang/String;Ljava/lang/String;Lcom/cloverchat/app/Accounts$TokenDone;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$cb:Lcom/cloverchat/app/Accounts$TokenDone;

.field private final synthetic val$idToken:Ljava/lang/String;

.field private final synthetic val$uid:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/cloverchat/app/Accounts$TokenDone;)V
    .locals 0

    .line 317
    iput-object p1, p0, Lcom/cloverchat/app/Accounts$4;->val$uid:Ljava/lang/String;

    iput-object p2, p0, Lcom/cloverchat/app/Accounts$4;->val$idToken:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/Accounts$4;->val$cb:Lcom/cloverchat/app/Accounts$TokenDone;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    .line 321
    :try_start_0
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-array v2, v2, [Ljava/lang/String;

    .line 323
    invoke-static {}, Lcom/google/firebase/messaging/FirebaseMessaging;->getInstance()Lcom/google/firebase/messaging/FirebaseMessaging;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/firebase/messaging/FirebaseMessaging;->getToken()Lcom/google/android/gms/tasks/Task;

    move-result-object v3

    .line 324
    new-instance v4, Lcom/cloverchat/app/Accounts$4$1;

    invoke-direct {v4, p0, v2, v1}, Lcom/cloverchat/app/Accounts$4$1;-><init>(Lcom/cloverchat/app/Accounts$4;[Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v3, v4}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    .line 335
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x8

    invoke-virtual {v1, v4, v5, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    aget-object v1, v2, v0

    if-eqz v1, :cond_0

    .line 337
    iget-object v2, p0, Lcom/cloverchat/app/Accounts$4;->val$uid:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/cloverchat/app/Accounts;->tokenPathFor(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 338
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 339
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://alamchat1-default-rtdb.firebaseio.com/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "null"

    iget-object v3, p0, Lcom/cloverchat/app/Accounts$4;->val$idToken:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/cloverchat/app/Accounts;->access$2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 345
    :catchall_0
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/cloverchat/app/Accounts$4;->val$cb:Lcom/cloverchat/app/Accounts$TokenDone;

    if-eqz v1, :cond_1

    .line 346
    invoke-interface {v1, v0}, Lcom/cloverchat/app/Accounts$TokenDone;->done(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_1
    return-void
.end method
