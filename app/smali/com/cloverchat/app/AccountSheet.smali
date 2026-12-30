.class public final Lcom/cloverchat/app/AccountSheet;
.super Ljava/lang/Object;
.source "AccountSheet.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cloverchat/app/AccountSheet$Row;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAccountSheet.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AccountSheet.kt\ncom/cloverchat/app/AccountSheet\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,158:1\n1549#2:159\n1620#2,2:160\n1622#2:163\n1864#2,3:164\n1#3:162\n*S KotlinDebug\n*F\n+ 1 AccountSheet.kt\ncom/cloverchat/app/AccountSheet\n*L\n33#1:159\n33#1:160,2\n33#1:163\n57#1:164,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u001bB\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J \u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0002J(\u0010\u000b\u001a\u0012\u0012\u0006\u0012\u0004\u0018\u00010\r\u0012\u0006\u0012\u0004\u0018\u00010\r0\u000c2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\rH\u0002J\u0010\u0010\u0011\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\rH\u0002J\u001a\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0014\u001a\u00020\rH\u0002J\"\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00162\u0006\u0010\u000e\u001a\u00020\u000f2\u000c\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\r0\u0016J0\u0010\u0018\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u000c\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\n0\u00162\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u00040\u001a\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/cloverchat/app/AccountSheet;",
        "",
        "()V",
        "loadPhoto",
        "",
        "activity",
        "Landroid/app/Activity;",
        "view",
        "Landroid/widget/ImageView;",
        "row",
        "Lcom/cloverchat/app/AccountSheet$Row;",
        "lookup",
        "Lkotlin/Pair;",
        "",
        "context",
        "Landroid/content/Context;",
        "email",
        "prettify",
        "readPhoto",
        "Landroid/graphics/Bitmap;",
        "uri",
        "rows",
        "",
        "emails",
        "show",
        "onPick",
        "Lkotlin/Function1;",
        "Row",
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
.field public static final INSTANCE:Lcom/cloverchat/app/AccountSheet;


# direct methods
.method public static synthetic $r8$lambda$1a1PAHFqMj7rcQ8Y0mWob-GWDa4(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/cloverchat/app/AccountSheet;->show$lambda$2(Landroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6YHLajqjNxtFwLKSodS5liRhtcA(Landroid/app/Dialog;Lkotlin/jvm/functions/Function1;Lcom/cloverchat/app/AccountSheet$Row;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/cloverchat/app/AccountSheet;->show$lambda$4$lambda$3(Landroid/app/Dialog;Lkotlin/jvm/functions/Function1;Lcom/cloverchat/app/AccountSheet$Row;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$AFazeoug3u5GN_f2B788KdSC93s(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/cloverchat/app/AccountSheet;->loadPhoto$lambda$7(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/ImageView;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$klVNkWIA6_Ckmgs76gpjtGAyAYs(Landroid/view/View;ILandroid/widget/ScrollView;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/AccountSheet;->show$lambda$5(Landroid/view/View;ILandroid/widget/ScrollView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qo9LquGPRk7zrmpTgrCOH4Oqhb4(Landroid/widget/ImageView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/cloverchat/app/AccountSheet;->loadPhoto$lambda$7$lambda$6(Landroid/widget/ImageView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/cloverchat/app/AccountSheet;

    invoke-direct {v0}, Lcom/cloverchat/app/AccountSheet;-><init>()V

    sput-object v0, Lcom/cloverchat/app/AccountSheet;->INSTANCE:Lcom/cloverchat/app/AccountSheet;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final loadPhoto(Landroid/app/Activity;Landroid/widget/ImageView;Lcom/cloverchat/app/AccountSheet$Row;)V
    .locals 3

    .line 95
    invoke-virtual {p3}, Lcom/cloverchat/app/AccountSheet$Row;->getPhotoUri()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 96
    :cond_0
    invoke-virtual {p3}, Lcom/cloverchat/app/AccountSheet$Row;->getEmail()Ljava/lang/String;

    move-result-object p3

    .line 97
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 98
    new-instance v1, Ljava/lang/Thread;

    .line 106
    new-instance v2, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda4;

    invoke-direct {v2, p1, v0, p2, p3}, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 98
    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 106
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static final loadPhoto$lambda$7(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 1

    const-string v0, "$activity"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$uri"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$view"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$tag"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    sget-object v0, Lcom/cloverchat/app/AccountSheet;->INSTANCE:Lcom/cloverchat/app/AccountSheet;

    check-cast p0, Landroid/content/Context;

    invoke-direct {v0, p0, p1}, Lcom/cloverchat/app/AccountSheet;->readPhoto(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 101
    sget-object p1, Lcom/cloverchat/app/Avatars;->INSTANCE:Lcom/cloverchat/app/Avatars;

    invoke-virtual {p1, p0}, Lcom/cloverchat/app/Avatars;->circle(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 102
    new-instance p1, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda0;

    invoke-direct {p1, p2, p3, p0}, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda0;-><init>(Landroid/widget/ImageView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private static final loadPhoto$lambda$7$lambda$6(Landroid/widget/ImageView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 1

    const-string v0, "$view"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$tag"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$round"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    invoke-virtual {p0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method

.method private final lookup(Landroid/content/Context;Ljava/lang/String;)Lkotlin/Pair;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 120
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    .line 123
    sget-object v2, Landroid/provider/ContactsContract$CommonDataKinds$Email;->CONTENT_URI:Landroid/net/Uri;

    const/4 v7, 0x1

    new-array v3, v7, [Ljava/lang/String;

    const-string v1, "contact_id"

    const/4 v8, 0x0

    aput-object v1, v3, v8

    const-string v4, "data1=? COLLATE NOCASE"

    .line 126
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    move-object v1, p1

    .line 122
    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2

    const-wide/16 v1, -0x1

    if-eqz p2, :cond_1

    check-cast p2, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 128
    :try_start_1
    move-object v3, p2

    check-cast v3, Landroid/database/Cursor;

    .line 129
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    .line 130
    :cond_0
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 128
    :try_start_2
    invoke-static {p2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-static {p2, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :cond_1
    :goto_0
    const-wide/16 v3, 0x0

    cmp-long p2, v1, v3

    if-gtz p2, :cond_2

    .line 131
    invoke-static {v0, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1

    .line 135
    :cond_2
    sget-object p2, Landroid/provider/ContactsContract$Contacts;->CONTENT_URI:Landroid/net/Uri;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "display_name"

    aput-object v4, v3, v8

    const-string v4, "photo_thumb_uri"

    aput-object v4, v3, v7

    const-string v4, "_id=?"

    new-array v5, v7, [Ljava/lang/String;

    .line 138
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v8

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p2

    .line 134
    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_6

    check-cast p1, Ljava/io/Closeable;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 140
    :try_start_5
    move-object p2, p1

    check-cast p2, Landroid/database/Cursor;

    .line 141
    invoke-interface {p2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 142
    invoke-interface {p2, v8}, Landroid/database/Cursor;->isNull(I)Z

    move-result v1

    if-eqz v1, :cond_3

    move-object v1, v0

    goto :goto_1

    :cond_3
    invoke-interface {p2, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 143
    :goto_1
    invoke-interface {p2, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_4

    move-object p2, v0

    goto :goto_2

    :cond_4
    invoke-interface {p2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_5
    move-object p2, v0

    move-object v1, p2

    .line 145
    :goto_2
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 140
    :try_start_6
    invoke-static {p1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_3

    :catchall_2
    move-exception p2

    :try_start_7
    throw p2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception v1

    :try_start_8
    invoke-static {p1, p2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :cond_6
    move-object p2, v0

    move-object v1, p2

    .line 146
    :goto_3
    invoke-static {v1, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    goto :goto_4

    .line 148
    :catch_0
    invoke-static {v0, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    :goto_4
    return-object p1
.end method

.method private final prettify(Ljava/lang/String;)Ljava/lang/String;
    .locals 16

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/16 v2, 0x40

    move-object/from16 v3, p1

    .line 154
    invoke-static {v3, v2, v0, v1, v0}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x2e

    const/16 v6, 0x20

    const/4 v7, 0x0

    const/4 v8, 0x4

    const/4 v9, 0x0

    .line 155
    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0x5f

    const/16 v12, 0x20

    const/4 v13, 0x0

    const/4 v14, 0x4

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x2d

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    move-object v0, v3

    :cond_1
    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final readPhoto(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2

    const/4 v0, 0x0

    .line 111
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_0

    check-cast p1, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object p2, p1

    check-cast p2, Ljava/io/InputStream;

    invoke-static {p2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {p1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object v0, p2

    goto :goto_0

    :catchall_0
    move-exception p2

    :try_start_3
    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-static {p1, p2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_0
    :goto_0
    return-object v0
.end method

.method private static final show$lambda$2(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    const-string p1, "$dialog"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method private static final show$lambda$4$lambda$3(Landroid/app/Dialog;Lkotlin/jvm/functions/Function1;Lcom/cloverchat/app/AccountSheet$Row;Landroid/view/View;)V
    .locals 0

    const-string p3, "$dialog"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$onPick"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$row"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 65
    invoke-virtual {p2}, Lcom/cloverchat/app/AccountSheet$Row;->getEmail()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final show$lambda$5(Landroid/view/View;ILandroid/widget/ScrollView;)V
    .locals 1

    .line 85
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    sub-int/2addr p0, p1

    if-lez p0, :cond_0

    .line 86
    invoke-virtual {p2}, Landroid/widget/ScrollView;->getHeight()I

    move-result p1

    if-le p1, p0, :cond_0

    .line 87
    invoke-virtual {p2}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 88
    invoke-virtual {p2}, Landroid/widget/ScrollView;->getHeight()I

    move-result v0

    sub-int/2addr v0, p0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 89
    invoke-virtual {p2, p1}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final rows(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/cloverchat/app/AccountSheet$Row;",
            ">;"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "emails"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    check-cast p2, Ljava/lang/Iterable;

    .line 159
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p2, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 160
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 161
    check-cast v1, Ljava/lang/String;

    .line 34
    sget-object v2, Lcom/cloverchat/app/AccountSheet;->INSTANCE:Lcom/cloverchat/app/AccountSheet;

    invoke-direct {v2, p1, v1}, Lcom/cloverchat/app/AccountSheet;->lookup(Landroid/content/Context;Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v3

    .line 35
    invoke-virtual {v3}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_0

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    :goto_1
    if-nez v4, :cond_1

    const-string v4, ""

    :cond_1
    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    :goto_2
    if-eqz v5, :cond_3

    invoke-direct {v2, v1}, Lcom/cloverchat/app/AccountSheet;->prettify(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_3
    check-cast v4, Ljava/lang/String;

    .line 36
    new-instance v2, Lcom/cloverchat/app/AccountSheet$Row;

    invoke-virtual {v3}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {v2, v1, v4, v3}, Lcom/cloverchat/app/AccountSheet$Row;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 163
    :cond_4
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final show(Landroid/app/Activity;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lcom/cloverchat/app/AccountSheet$Row;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const-string v3, "activity"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "rows"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "onPick"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    new-instance v3, Landroid/app/Dialog;

    move-object v4, v0

    check-cast v4, Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 42
    invoke-virtual {v3, v5}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 43
    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v6

    sget v7, Lcom/cloverchat/app/R$layout;->sheet_accounts:I

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v6

    .line 44
    invoke-virtual {v3, v6}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 45
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v7

    if-nez v7, :cond_0

    return-void

    .line 46
    :cond_0
    new-instance v9, Landroid/graphics/drawable/ColorDrawable;

    const/4 v10, 0x0

    invoke-direct {v9, v10}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    check-cast v9, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7, v9}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v9, 0x2

    .line 47
    invoke-virtual {v7, v9}, Landroid/view/Window;->addFlags(I)V

    .line 48
    invoke-virtual {v7}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v9

    const v11, 0x3f2e147b    # 0.68f

    .line 49
    iput v11, v9, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 50
    invoke-virtual {v7, v9}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const/16 v9, 0x50

    .line 51
    invoke-virtual {v7, v9}, Landroid/view/Window;->setGravity(I)V

    const/4 v9, -0x2

    const/4 v11, -0x1

    .line 52
    invoke-virtual {v7, v11, v9}, Landroid/view/Window;->setLayout(II)V

    .line 54
    sget v7, Lcom/cloverchat/app/R$id;->sheetClose:I

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    new-instance v9, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda1;

    invoke-direct {v9, v3}, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda1;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v7, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    sget v7, Lcom/cloverchat/app/R$id;->sheetRows:I

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/LinearLayout;

    .line 57
    move-object v9, v1

    check-cast v9, Ljava/lang/Iterable;

    .line 165
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const/4 v12, 0x0

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v14, v12, 0x1

    if-gez v12, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    check-cast v13, Lcom/cloverchat/app/AccountSheet$Row;

    .line 58
    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v15

    sget v11, Lcom/cloverchat/app/R$layout;->item_account:I

    move-object v5, v7

    check-cast v5, Landroid/view/ViewGroup;

    invoke-virtual {v15, v11, v5, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v5

    .line 59
    sget v11, Lcom/cloverchat/app/R$id;->name:I

    invoke-virtual {v5, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    invoke-virtual {v13}, Lcom/cloverchat/app/AccountSheet$Row;->getName()Ljava/lang/String;

    move-result-object v15

    check-cast v15, Ljava/lang/CharSequence;

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 60
    sget v11, Lcom/cloverchat/app/R$id;->email:I

    invoke-virtual {v5, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    invoke-virtual {v13}, Lcom/cloverchat/app/AccountSheet$Row;->getEmail()Ljava/lang/String;

    move-result-object v15

    check-cast v15, Ljava/lang/CharSequence;

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 61
    sget v11, Lcom/cloverchat/app/R$id;->av:I

    invoke-virtual {v5, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/ImageView;

    .line 62
    sget-object v15, Lcom/cloverchat/app/Avatars;->INSTANCE:Lcom/cloverchat/app/Avatars;

    invoke-virtual {v13}, Lcom/cloverchat/app/AccountSheet$Row;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v15, v8, v10}, Lcom/cloverchat/app/Avatars;->build(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 63
    new-instance v10, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda2;

    invoke-direct {v10, v3, v2, v13}, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda2;-><init>(Landroid/app/Dialog;Lkotlin/jvm/functions/Function1;Lcom/cloverchat/app/AccountSheet$Row;)V

    invoke-virtual {v5, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 67
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 68
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v5

    const/4 v10, 0x1

    sub-int/2addr v5, v10

    if-ge v12, v5, :cond_2

    .line 69
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 70
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-static {v4, v15}, Lcom/cloverchat/app/UiKt;->dp(Landroid/content/Context;Ljava/lang/Number;)I

    move-result v15

    const/4 v8, -0x1

    invoke-direct {v12, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v15, 0x16

    .line 71
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    move-object/from16 v8, v16

    check-cast v8, Ljava/lang/Number;

    invoke-static {v4, v8}, Lcom/cloverchat/app/UiKt;->dp(Landroid/content/Context;Ljava/lang/Number;)I

    move-result v8

    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 72
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-static {v4, v8}, Lcom/cloverchat/app/UiKt;->dp(Landroid/content/Context;Ljava/lang/Number;)I

    move-result v8

    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 73
    check-cast v12, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v5, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v8, "#1CCDE8E2"

    .line 74
    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 75
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 77
    :cond_2
    sget-object v5, Lcom/cloverchat/app/AccountSheet;->INSTANCE:Lcom/cloverchat/app/AccountSheet;

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v5, v0, v11, v13}, Lcom/cloverchat/app/AccountSheet;->loadPhoto(Landroid/app/Activity;Landroid/widget/ImageView;Lcom/cloverchat/app/AccountSheet$Row;)V

    move v12, v14

    const/4 v5, 0x1

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, -0x1

    goto/16 :goto_0

    .line 80
    :cond_3
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    invoke-static {v3}, Lcom/cloverchat/app/Dlg;->fix(Landroid/app/Dialog;)V

    .line 82
    sget v1, Lcom/cloverchat/app/R$id;->sheetScroll:I

    invoke-virtual {v6, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    .line 83
    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v0, v0

    const v2, 0x3f5c28f6    # 0.86f

    mul-float v0, v0, v2

    float-to-int v0, v0

    .line 84
    new-instance v2, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda3;

    invoke-direct {v2, v6, v0, v1}, Lcom/cloverchat/app/AccountSheet$$ExternalSyntheticLambda3;-><init>(Landroid/view/View;ILandroid/widget/ScrollView;)V

    invoke-virtual {v6, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
