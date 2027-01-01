.class public final Lcom/cloverchat/app/ContactsActivity;
.super Landroid/app/Activity;
.source "ContactsActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cloverchat/app/ContactsActivity$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nContactsActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ContactsActivity.kt\ncom/cloverchat/app/ContactsActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,249:1\n1#2:250\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0011\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000 #2\u00020\u0001:\u0001#B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\r\u001a\u00020\u000eH\u0002J\u0008\u0010\u000f\u001a\u00020\u000eH\u0002J\u0012\u0010\u0010\u001a\u00020\u000e2\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u0014J-\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u0014\u001a\u00020\u00152\u000e\u0010\u0016\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00180\u00172\u0006\u0010\u0019\u001a\u00020\u001aH\u0016\u00a2\u0006\u0002\u0010\u001bJ\u000e\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u001dH\u0002J\u0016\u0010\u001e\u001a\u00020\u000e2\u000c\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020 0\u001dH\u0002J\u000e\u0010!\u001a\u0008\u0012\u0004\u0012\u00020 0\u001dH\u0002J\u0008\u0010\"\u001a\u00020\u000eH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006$"
    }
    d2 = {
        "Lcom/cloverchat/app/ContactsActivity;",
        "Landroid/app/Activity;",
        "()V",
        "contactsList",
        "Landroid/widget/LinearLayout;",
        "progress",
        "Landroid/widget/ProgressBar;",
        "status",
        "Landroid/widget/TextView;",
        "store",
        "Lcom/cloverchat/app/Store;",
        "syncing",
        "",
        "ensurePermissionAndSync",
        "",
        "loadSaved",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onRequestPermissionsResult",
        "requestCode",
        "",
        "permissions",
        "",
        "",
        "grantResults",
        "",
        "(I[Ljava/lang/String;[I)V",
        "readPhones",
        "",
        "render",
        "profiles",
        "Lorg/json/JSONObject;",
        "savedList",
        "sync",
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
.field public static final Companion:Lcom/cloverchat/app/ContactsActivity$Companion;

.field private static final REQ_CONTACTS:I = 0x7d1


# instance fields
.field private contactsList:Landroid/widget/LinearLayout;

.field private progress:Landroid/widget/ProgressBar;

.field private status:Landroid/widget/TextView;

.field private store:Lcom/cloverchat/app/Store;

.field private syncing:Z


# direct methods
.method public static synthetic $r8$lambda$LPZoJJvik7gd4JK-byq6F0KCi0M(Lcom/cloverchat/app/ContactsActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/cloverchat/app/ContactsActivity;->onCreate$lambda$2(Lcom/cloverchat/app/ContactsActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NSlvHH5q3e8IYzqb7GxnWZ3cM4Q(Lcom/cloverchat/app/ContactsActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/cloverchat/app/ContactsActivity;->onCreate$lambda$3(Lcom/cloverchat/app/ContactsActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Nbja00Xr7mjcJaFrcYXo4uaABIk(Lcom/cloverchat/app/ContactsActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/cloverchat/app/ContactsActivity;->onCreate$lambda$1(Lcom/cloverchat/app/ContactsActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fq5oLFKFEe-2Ed3BVbtJm8BSeeE(Lcom/cloverchat/app/ContactsActivity;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/cloverchat/app/ContactsActivity;->render$lambda$6(Lcom/cloverchat/app/ContactsActivity;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uM99AjeXAcRwEfpXtLOHgPxxyI0(Lcom/cloverchat/app/ContactsActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/cloverchat/app/ContactsActivity;->onCreate$lambda$0(Lcom/cloverchat/app/ContactsActivity;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/cloverchat/app/ContactsActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/cloverchat/app/ContactsActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/cloverchat/app/ContactsActivity;->Companion:Lcom/cloverchat/app/ContactsActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static final synthetic access$getProgress$p(Lcom/cloverchat/app/ContactsActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/cloverchat/app/ContactsActivity;->progress:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method public static final synthetic access$getStatus$p(Lcom/cloverchat/app/ContactsActivity;)Landroid/widget/TextView;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/cloverchat/app/ContactsActivity;->status:Landroid/widget/TextView;

    return-object p0
.end method

.method public static final synthetic access$getStore$p(Lcom/cloverchat/app/ContactsActivity;)Lcom/cloverchat/app/Store;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/cloverchat/app/ContactsActivity;->store:Lcom/cloverchat/app/Store;

    return-object p0
.end method

.method public static final synthetic access$readPhones(Lcom/cloverchat/app/ContactsActivity;)Ljava/util/List;
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/cloverchat/app/ContactsActivity;->readPhones()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$render(Lcom/cloverchat/app/ContactsActivity;Ljava/util/List;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/cloverchat/app/ContactsActivity;->render(Ljava/util/List;)V

    return-void
.end method

.method public static final synthetic access$savedList(Lcom/cloverchat/app/ContactsActivity;)Ljava/util/List;
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/cloverchat/app/ContactsActivity;->savedList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$setSyncing$p(Lcom/cloverchat/app/ContactsActivity;Z)V
    .locals 0

    .line 18
    iput-boolean p1, p0, Lcom/cloverchat/app/ContactsActivity;->syncing:Z

    return-void
.end method

.method private final ensurePermissionAndSync()V
    .locals 2

    invoke-static {p0}, Lcom/cloverchat/app/ContactSync;->enabledFrom(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 88
    :cond_0
    iget-boolean v0, p0, Lcom/cloverchat/app/ContactsActivity;->syncing:Z

    if-eqz v0, :cond_1

    return-void

    .line 89
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_2

    const-string v0, "android.permission.READ_CONTACTS"

    .line 90
    invoke-static {p0, v0}, Lcom/cloverchat/app/Outbox$$ExternalSyntheticApiModelOutline0;->m(Lcom/cloverchat/app/ContactsActivity;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_2

    .line 92
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x7d1

    invoke-static {p0}, Lcom/cloverchat/app/PermGate;->ask(Landroid/content/Context;)V

    return-void

    .line 95
    :cond_2
    invoke-direct {p0}, Lcom/cloverchat/app/ContactsActivity;->sync()V

    return-void
.end method

.method private final loadSaved()V
    .locals 6

    const-string v0, "cloverchat_contacts"

    const/4 v1, 0x0

    .line 67
    invoke-virtual {p0, v0, v1}, Lcom/cloverchat/app/ContactsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 68
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "list_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/cloverchat/app/ContactsActivity;->store:Lcom/cloverchat/app/Store;

    const/4 v4, 0x0

    if-nez v3, :cond_0

    const-string v3, "store"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v4

    :cond_0
    invoke-virtual {v3}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 69
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 70
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_2

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v3, 0x1

    :goto_1
    if-nez v3, :cond_4

    .line 72
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 73
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v0

    :goto_2
    if-ge v1, v0, :cond_4

    .line 74
    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :catch_0
    nop

    .line 79
    :cond_4
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const-string v1, "status"

    if-eqz v0, :cond_6

    .line 80
    iget-object v0, p0, Lcom/cloverchat/app/ContactsActivity;->status:Landroid/widget/TextView;

    if-nez v0, :cond_5

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    move-object v4, v0

    :goto_3
    const-string v0, "\u0644\u0645 \u062a\u062a\u0645 \u0645\u0632\u0627\u0645\u0646\u0629 \u062c\u0647\u0627\u062a \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0639\u062f."

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 83
    :cond_6
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/cloverchat/app/ContactsActivity;->render(Ljava/util/List;)V

    .line 84
    iget-object v0, p0, Lcom/cloverchat/app/ContactsActivity;->status:Landroid/widget/TextView;

    if-nez v0, :cond_7

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_4

    :cond_7
    move-object v4, v0

    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u062c\u0647\u0627\u062a \u0627\u062a\u0635\u0627\u0644\u0643 \u0627\u0644\u0645\u062d\u0641\u0648\u0638\u0629: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u062d\u0633\u0627\u0628."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static final onCreate$lambda$0(Lcom/cloverchat/app/ContactsActivity;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    invoke-virtual {p0}, Lcom/cloverchat/app/ContactsActivity;->finish()V

    return-void
.end method

.method private static final onCreate$lambda$1(Lcom/cloverchat/app/ContactsActivity;Landroid/view/View;)V
    .locals 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    new-instance p1, Landroid/content/Intent;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-class v1, Lcom/cloverchat/app/ProfileActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/ContactsActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private static final onCreate$lambda$2(Lcom/cloverchat/app/ContactsActivity;Landroid/view/View;)V
    .locals 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    new-instance p1, Landroid/content/Intent;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-class v1, Lcom/cloverchat/app/ChatsActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x20000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/ContactsActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private static final onCreate$lambda$3(Lcom/cloverchat/app/ContactsActivity;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-direct {p0}, Lcom/cloverchat/app/ContactsActivity;->ensurePermissionAndSync()V

    return-void
.end method

.method private final readPhones()Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "data1"

    .line 203
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_0
    new-array v7, v2, [Ljava/lang/String;

    aput-object v0, v7, v4

    .line 206
    invoke-virtual {p0}, Lcom/cloverchat/app/ContactsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    .line 207
    sget-object v6, Landroid/provider/ContactsContract$CommonDataKinds$Phone;->CONTENT_URI:Landroid/net/Uri;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 206
    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 209
    check-cast v2, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v5, v2

    check-cast v5, Landroid/database/Cursor;

    .line 210
    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 211
    :cond_0
    :goto_0
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->size()I

    move-result v6

    const/16 v7, 0x2710

    if-ge v6, v7, :cond_1

    .line 212
    sget-object v6, Lcom/cloverchat/app/ContactsActivity;->Companion:Lcom/cloverchat/app/ContactsActivity$Companion;

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/cloverchat/app/ContactsActivity$Companion;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_0

    .line 213
    invoke-virtual {v1, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 215
    :cond_1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 209
    :try_start_2
    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 219
    :cond_2
    :goto_1
    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 217
    :catch_0
    new-instance v0, Lcom/cloverchat/app/ApiError;

    const-string v1, "\u0645\u0634 \u0642\u0627\u062f\u0631 \u0623\u0632\u0627\u0645\u0646 \u062c\u0647\u0627\u062a \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u062f\u0644\u0648\u0642\u062a\u064a\u060c \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/cloverchat/app/ApiError;-><init>(Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw v0
.end method

.method private final render(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 176
    iget-object v0, p0, Lcom/cloverchat/app/ContactsActivity;->contactsList:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    const-string v2, "contactsList"

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 177
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 178
    invoke-virtual {p0}, Lcom/cloverchat/app/ContactsActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v3

    sget v4, Lcom/cloverchat/app/R$layout;->row_contact:I

    iget-object v5, p0, Lcom/cloverchat/app/ContactsActivity;->contactsList:Landroid/widget/LinearLayout;

    if-nez v5, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v1

    :cond_1
    check-cast v5, Landroid/view/ViewGroup;

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v5, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    .line 179
    sget v4, Lcom/cloverchat/app/R$id;->name:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 180
    sget v5, Lcom/cloverchat/app/R$id;->user:I

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 181
    sget v6, Lcom/cloverchat/app/R$id;->av:I

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    .line 182
    sget-object v7, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    invoke-virtual {v7, v0}, Lcom/cloverchat/app/Users;->displayName(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "phone"

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {p0, v7, v0}, Lcom/cloverchat/app/NameFix;->rowFor(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    .line 183
    move-object v8, v7

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v4, "username"

    .line 184
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 185
    sget-object v8, Lcom/cloverchat/app/Users;->INSTANCE:Lcom/cloverchat/app/Users;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v8, v4}, Lcom/cloverchat/app/Users;->handle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, 0x3

    .line 186
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 187
    sget-object v4, Lcom/cloverchat/app/Avatars;->INSTANCE:Lcom/cloverchat/app/Avatars;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v5, "photo"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5, v7}, Lcom/cloverchat/app/AvatarFill;->apply(Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "uid"

    .line 188
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 189
    new-instance v5, Lcom/cloverchat/app/ContactsActivity$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0, v4, v7, v0}, Lcom/cloverchat/app/ContactsActivity$$ExternalSyntheticLambda2;-><init>(Lcom/cloverchat/app/ContactsActivity;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 197
    iget-object v0, p0, Lcom/cloverchat/app/ContactsActivity;->contactsList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_2
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_0

    .line 199
    :cond_3
    sget-object p1, Lcom/cloverchat/app/Fonts;->INSTANCE:Lcom/cloverchat/app/Fonts;

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lcom/cloverchat/app/Fonts;->apply(Landroid/app/Activity;)V

    return-void
.end method

.method private static final render$lambda$6(Lcom/cloverchat/app/ContactsActivity;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 2

    const-string p4, "this$0"

    invoke-static {p0, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "$name"

    invoke-static {p2, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "$profile"

    invoke-static {p3, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 190
    invoke-static {p0, p1, p2, p3}, Lcom/cloverchat/app/PeerOpen;->open(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method private final savedList()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    const-string v0, "cloverchat_contacts"

    const/4 v1, 0x0

    .line 53
    invoke-virtual {p0, v0, v1}, Lcom/cloverchat/app/ContactsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 54
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "list_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/cloverchat/app/ContactsActivity;->store:Lcom/cloverchat/app/Store;

    if-nez v3, :cond_0

    const-string v3, "store"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_0
    invoke-virtual {v3}, Lcom/cloverchat/app/Store;->getUid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 55
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 56
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_2

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v3, 0x1

    :goto_1
    if-eqz v3, :cond_3

    check-cast v2, Ljava/util/List;

    return-object v2

    .line 58
    :cond_3
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 59
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v0

    :goto_2
    if-ge v1, v0, :cond_5

    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 62
    :catch_0
    :cond_5
    check-cast v2, Ljava/util/List;

    return-object v2
.end method

.method private final sync()V
    .locals 4

    iget-object v0, p0, Lcom/cloverchat/app/ContactsActivity;->progress:Landroid/widget/ProgressBar;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 110
    iput-boolean v0, p0, Lcom/cloverchat/app/ContactsActivity;->syncing:Z

    .line 111
    iget-object v0, p0, Lcom/cloverchat/app/ContactsActivity;->progress:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const-string v0, "progress"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 112
    iget-object v0, p0, Lcom/cloverchat/app/ContactsActivity;->status:Landroid/widget/TextView;

    if-nez v0, :cond_2

    const-string v0, "status"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v1, v0

    :goto_0
    const-string v0, "\u062c\u0627\u0631\u064d \u0645\u0632\u0627\u0645\u0646\u0629 \u062c\u0647\u0627\u062a \u0627\u062a\u0635\u0627\u0644\u0643..."

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 113
    sget-object v0, Lcom/cloverchat/app/Flow;->INSTANCE:Lcom/cloverchat/app/Flow;

    move-object v1, p0

    check-cast v1, Landroid/app/Activity;

    new-instance v2, Lcom/cloverchat/app/ContactsActivity$sync$1;

    invoke-direct {v2, p0}, Lcom/cloverchat/app/ContactsActivity$sync$1;-><init>(Lcom/cloverchat/app/ContactsActivity;)V

    check-cast v2, Lkotlin/jvm/functions/Function0;

    new-instance v3, Lcom/cloverchat/app/ContactsActivity$sync$2;

    invoke-direct {v3, p0}, Lcom/cloverchat/app/ContactsActivity$sync$2;-><init>(Lcom/cloverchat/app/ContactsActivity;)V

    check-cast v3, Lkotlin/jvm/functions/Function0;

    invoke-virtual {v0, v1, v2, v3}, Lcom/cloverchat/app/Flow;->task(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 27
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 28
    sget p1, Lcom/cloverchat/app/R$layout;->activity_contacts:I

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/ContactsActivity;->setContentView(I)V

    invoke-static {p0}, Lcom/cloverchat/app/SettingsFix;->version(Landroid/app/Activity;)V

    .line 29
    sget-object p1, Lcom/cloverchat/app/Fonts;->INSTANCE:Lcom/cloverchat/app/Fonts;

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lcom/cloverchat/app/Fonts;->apply(Landroid/app/Activity;)V

    .line 30
    sget-object p1, Lcom/cloverchat/app/Store;->Companion:Lcom/cloverchat/app/Store$Companion;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {p1, v1}, Lcom/cloverchat/app/Store$Companion;->get(Landroid/content/Context;)Lcom/cloverchat/app/Store;

    move-result-object p1

    iput-object p1, p0, Lcom/cloverchat/app/ContactsActivity;->store:Lcom/cloverchat/app/Store;

    if-nez p1, :cond_0

    const-string p1, "store"

    .line 31
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p1}, Lcom/cloverchat/app/Store;->signedIn()Z

    move-result p1

    if-nez p1, :cond_1

    .line 32
    sget-object p1, Lcom/cloverchat/app/Flow;->INSTANCE:Lcom/cloverchat/app/Flow;

    invoke-virtual {p1, v0}, Lcom/cloverchat/app/Flow;->toLogin(Landroid/app/Activity;)V

    return-void

    .line 35
    :cond_1
    sget p1, Lcom/cloverchat/app/R$id;->contactsList:I

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/ContactsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/cloverchat/app/ContactsActivity;->contactsList:Landroid/widget/LinearLayout;

    .line 36
    sget p1, Lcom/cloverchat/app/R$id;->contactsStatus:I

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/ContactsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/cloverchat/app/ContactsActivity;->status:Landroid/widget/TextView;

    .line 37
    sget p1, Lcom/cloverchat/app/R$id;->progress:I

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/ContactsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/cloverchat/app/ContactsActivity;->progress:Landroid/widget/ProgressBar;

    .line 39
    sget p1, Lcom/cloverchat/app/R$id;->btnBack:I

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/ContactsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    new-instance v0, Lcom/cloverchat/app/ContactsActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/ContactsActivity$$ExternalSyntheticLambda3;-><init>(Lcom/cloverchat/app/ContactsActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 40
    .line 45
    :cond_2
    sget p1, Lcom/cloverchat/app/R$id;->tabChats:I

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/ContactsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance v0, Lcom/cloverchat/app/ContactsActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/ContactsActivity$$ExternalSyntheticLambda5;-><init>(Lcom/cloverchat/app/ContactsActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 48
    :cond_3
    invoke-static {p0}, Lcom/cloverchat/app/Nav;->install(Landroid/app/Activity;)V

    sget p1, Lcom/cloverchat/app/R$id;->btnSync:I

    invoke-virtual {p0, p1}, Lcom/cloverchat/app/ContactsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_4

    new-instance v0, Lcom/cloverchat/app/ContactsActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/cloverchat/app/ContactsActivity$$ExternalSyntheticLambda6;-><init>(Lcom/cloverchat/app/ContactsActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 49
    :cond_4
    invoke-direct {p0}, Lcom/cloverchat/app/ContactsActivity;->loadSaved()V

    invoke-static {p0}, Lcom/cloverchat/app/PermGate;->ask(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/cloverchat/app/LocalName;->attach(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/cloverchat/app/LocalName;->warm(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/cloverchat/app/LocalName;->banner(Landroid/app/Activity;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    const-string v0, "permissions"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "grantResults"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    :try_start_0
    invoke-static {p0}, Lcom/cloverchat/app/LocalName;->banner(Landroid/app/Activity;)V

    const/16 p2, 0x7d1

    if-eq p1, p2, :cond_0

    return-void

    .line 101
    :cond_0
    array-length p1, p3

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    xor-int/2addr p1, p2

    if-eqz p1, :cond_2

    aget p1, p3, v0

    if-nez p1, :cond_2

    .line 102
    invoke-direct {p0}, Lcom/cloverchat/app/ContactsActivity;->sync()V

    invoke-static {p0}, Lcom/cloverchat/app/ContactsActivity;->access$savedList(Lcom/cloverchat/app/ContactsActivity;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/cloverchat/app/ContactsActivity;->access$render(Lcom/cloverchat/app/ContactsActivity;Ljava/util/List;)V

    goto :goto_1

    .line 104
    :cond_2
    iget-object p1, p0, Lcom/cloverchat/app/ContactsActivity;->status:Landroid/widget/TextView;

    if-nez p1, :cond_3

    const-string p1, "status"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_3
    const-string p2, "\u0645\u0627 \u0627\u062a\u062f\u0651\u0627\u0634 \u0625\u0630\u0646 \u062c\u0647\u0627\u062a \u0627\u0644\u0627\u062a\u0635\u0627\u0644\u060c \u0641\u0645\u0627 \u0627\u062a\u0639\u0645\u0644\u062a\u0634 \u0645\u0632\u0627\u0645\u0646\u0629. \u0628\u0627\u0642\u064a \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0634\u063a\u0627\u0644 \u0639\u0627\u062f\u064a\u060c \u0648\u062a\u0642\u062f\u0631 \u062a\u062f\u0648\u0633 \u0645\u0632\u0627\u0645\u0646\u0629 \u062c\u0647\u0627\u062a \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u062a\u0627\u0646\u064a \u0648\u062a\u0633\u0645\u062d \u0628\u0627\u0644\u0625\u0630\u0646."

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 105
    move-object p1, p0

    check-cast p1, Landroid/app/Activity;

    const-string p2, "\u0645\u0627 \u0627\u062a\u062f\u0651\u0627\u0634 \u0625\u0630\u0646 \u062c\u0647\u0627\u062a \u0627\u0644\u0627\u062a\u0635\u0627\u0644"

    invoke-static {p1, p2}, Lcom/cloverchat/app/UiKt;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    :goto_1
    return-void
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    const-string v0, "CloverChat"

    const-string v0, "contacts permission result skipped: views not ready"

    return-void
.end method

.method protected onResume()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lcom/cloverchat/app/Nav;->install(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/cloverchat/app/LocalName;->banner(Landroid/app/Activity;)V

    :try_start_0
    invoke-direct {p0}, Lcom/cloverchat/app/ContactsActivity;->ensurePermissionAndSync()V

    invoke-static {p0}, Lcom/cloverchat/app/ContactsActivity;->access$savedList(Lcom/cloverchat/app/ContactsActivity;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/cloverchat/app/ContactsActivity;->access$render(Lcom/cloverchat/app/ContactsActivity;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    const-string v0, "CloverChat"

    const-string v1, "contacts resume skipped: views not ready (signed out)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
