.class final Landroidx/credentials/provider/PublicKeyCredentialEntry$Api28Impl;
.super Ljava/lang/Object;
.source "PublicKeyCredentialEntry.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/credentials/provider/PublicKeyCredentialEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Api28Impl"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPublicKeyCredentialEntry.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PublicKeyCredentialEntry.kt\nandroidx/credentials/provider/PublicKeyCredentialEntry$Api28Impl\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,601:1\n1855#2,2:602\n*S KotlinDebug\n*F\n+ 1 PublicKeyCredentialEntry.kt\nandroidx/credentials/provider/PublicKeyCredentialEntry$Api28Impl\n*L\n364#1:602,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0008\u00c3\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0003\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0007J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0004H\u0007J\u0010\u0010\n\u001a\u00020\u00062\u0006\u0010\t\u001a\u00020\u0004H\u0007\u00a8\u0006\u000b"
    }
    d2 = {
        "Landroidx/credentials/provider/PublicKeyCredentialEntry$Api28Impl;",
        "",
        "()V",
        "fromSlice",
        "Landroidx/credentials/provider/PublicKeyCredentialEntry;",
        "slice",
        "Landroid/app/slice/Slice;",
        "isDefaultIcon",
        "",
        "entry",
        "toSlice",
        "credentials_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Landroidx/credentials/provider/PublicKeyCredentialEntry$Api28Impl;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/credentials/provider/PublicKeyCredentialEntry$Api28Impl;

    invoke-direct {v0}, Landroidx/credentials/provider/PublicKeyCredentialEntry$Api28Impl;-><init>()V

    sput-object v0, Landroidx/credentials/provider/PublicKeyCredentialEntry$Api28Impl;->INSTANCE:Landroidx/credentials/provider/PublicKeyCredentialEntry$Api28Impl;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 231
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final fromSlice(Landroid/app/slice/Slice;)Landroidx/credentials/provider/PublicKeyCredentialEntry;
    .locals 33
    .param p0, "slice"    # Landroid/app/slice/Slice;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "slice"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 350
    const/4 v0, 0x0

    .line 351
    .local v0, "typeDisplayName":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 352
    .local v2, "title":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 353
    .local v3, "subtitle":Ljava/lang/Object;
    const/4 v4, 0x0

    .line 354
    .local v4, "icon":Ljava/lang/Object;
    const/4 v5, 0x0

    .line 355
    .local v5, "pendingIntent":Ljava/lang/Object;
    const/4 v6, 0x0

    .line 356
    .local v6, "lastUsedTime":Ljava/lang/Object;
    const/4 v7, 0x0

    .line 357
    .local v7, "autoSelectAllowed":Z
    const/4 v8, 0x0

    .line 358
    .local v8, "beginGetPublicKeyCredentialOptionId":Ljava/lang/Object;
    const/4 v9, 0x0

    .line 359
    .local v9, "autoSelectAllowedFromOption":Z
    const/4 v10, 0x0

    .line 360
    .local v10, "isDefaultIconPreferredAsSingleProvider":Z
    const/4 v11, 0x0

    .line 361
    .local v11, "isDefaultIcon":Z
    const/4 v12, 0x0

    .line 362
    .local v12, "entryGroupId":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 364
    .local v13, "affiliatedDomain":Ljava/lang/Object;
    invoke-virtual/range {p0 .. p0}, Landroid/app/slice/Slice;->getItems()Ljava/util/List;

    move-result-object v14

    const-string v15, "slice.items"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Ljava/lang/Iterable;

    .local v14, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 602
    .local v15, "$i$f$forEach":I
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    move-object/from16 v32, v13

    move-object v13, v12

    move v12, v11

    move v11, v10

    move v10, v9

    move-object v9, v8

    move v8, v7

    move-object v7, v6

    move-object v6, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, v0

    .end local v0    # "typeDisplayName":Ljava/lang/Object;
    .local v2, "typeDisplayName":Ljava/lang/Object;
    .local v3, "title":Ljava/lang/Object;
    .local v4, "subtitle":Ljava/lang/Object;
    .local v5, "icon":Ljava/lang/Object;
    .local v6, "pendingIntent":Ljava/lang/Object;
    .local v7, "lastUsedTime":Ljava/lang/Object;
    .local v8, "autoSelectAllowed":Z
    .local v9, "beginGetPublicKeyCredentialOptionId":Ljava/lang/Object;
    .local v10, "autoSelectAllowedFromOption":Z
    .local v11, "isDefaultIconPreferredAsSingleProvider":Z
    .local v12, "isDefaultIcon":Z
    .local v13, "entryGroupId":Ljava/lang/Object;
    .local v32, "affiliatedDomain":Ljava/lang/Object;
    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .local v0, "element$iv":Ljava/lang/Object;
    move-object v1, v0

    check-cast v1, Landroid/app/slice/SliceItem;

    .local v1, "it":Landroid/app/slice/SliceItem;
    const/16 v17, 0x0

    .line 365
    .local v17, "$i$a$-forEach-PublicKeyCredentialEntry$Api28Impl$fromSlice$1":I
    move-object/from16 v18, v0

    .end local v0    # "element$iv":Ljava/lang/Object;
    .local v18, "element$iv":Ljava/lang/Object;
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_TYPE_DISPLAY_NAME"

    invoke-virtual {v1, v0}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 366
    invoke-virtual {v1}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    move-object v2, v0

    move-object/from16 v19, v14

    .end local v2    # "typeDisplayName":Ljava/lang/Object;
    .local v0, "typeDisplayName":Ljava/lang/Object;
    goto/16 :goto_1

    .line 367
    .end local v0    # "typeDisplayName":Ljava/lang/Object;
    .restart local v2    # "typeDisplayName":Ljava/lang/Object;
    :cond_0
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_USER_NAME"

    invoke-virtual {v1, v0}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 368
    invoke-virtual {v1}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    move-object v3, v0

    move-object/from16 v19, v14

    .end local v3    # "title":Ljava/lang/Object;
    .local v0, "title":Ljava/lang/Object;
    goto/16 :goto_1

    .line 369
    .end local v0    # "title":Ljava/lang/Object;
    .restart local v3    # "title":Ljava/lang/Object;
    :cond_1
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_CREDENTIAL_TYPE_DISPLAY_NAME"

    invoke-virtual {v1, v0}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 370
    invoke-virtual {v1}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    move-object v4, v0

    move-object/from16 v19, v14

    .end local v4    # "subtitle":Ljava/lang/Object;
    .local v0, "subtitle":Ljava/lang/Object;
    goto/16 :goto_1

    .line 371
    .end local v0    # "subtitle":Ljava/lang/Object;
    .restart local v4    # "subtitle":Ljava/lang/Object;
    :cond_2
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_PROFILE_ICON"

    invoke-virtual {v1, v0}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 372
    invoke-virtual {v1}, Landroid/app/slice/SliceItem;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v0

    move-object v5, v0

    move-object/from16 v19, v14

    .end local v5    # "icon":Ljava/lang/Object;
    .local v0, "icon":Ljava/lang/Object;
    goto/16 :goto_1

    .line 373
    .end local v0    # "icon":Ljava/lang/Object;
    .restart local v5    # "icon":Ljava/lang/Object;
    :cond_3
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_PENDING_INTENT"

    invoke-virtual {v1, v0}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 374
    invoke-virtual {v1}, Landroid/app/slice/SliceItem;->getAction()Landroid/app/PendingIntent;

    move-result-object v0

    move-object v6, v0

    move-object/from16 v19, v14

    .end local v6    # "pendingIntent":Ljava/lang/Object;
    .local v0, "pendingIntent":Ljava/lang/Object;
    goto/16 :goto_1

    .line 375
    .end local v0    # "pendingIntent":Ljava/lang/Object;
    .restart local v6    # "pendingIntent":Ljava/lang/Object;
    :cond_4
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_OPTION_ID"

    invoke-virtual {v1, v0}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 376
    invoke-virtual {v1}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    move-object v9, v0

    move-object/from16 v19, v14

    .end local v9    # "beginGetPublicKeyCredentialOptionId":Ljava/lang/Object;
    .local v0, "beginGetPublicKeyCredentialOptionId":Ljava/lang/Object;
    goto/16 :goto_1

    .line 377
    .end local v0    # "beginGetPublicKeyCredentialOptionId":Ljava/lang/Object;
    .restart local v9    # "beginGetPublicKeyCredentialOptionId":Ljava/lang/Object;
    :cond_5
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_LAST_USED_TIME_MILLIS"

    invoke-virtual {v1, v0}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 378
    invoke-virtual {v1}, Landroid/app/slice/SliceItem;->getLong()J

    move-result-wide v19

    invoke-static/range {v19 .. v20}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v0

    move-object v7, v0

    move-object/from16 v19, v14

    .end local v7    # "lastUsedTime":Ljava/lang/Object;
    .local v0, "lastUsedTime":Ljava/lang/Object;
    goto/16 :goto_1

    .line 379
    .end local v0    # "lastUsedTime":Ljava/lang/Object;
    .restart local v7    # "lastUsedTime":Ljava/lang/Object;
    :cond_6
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_AUTO_ALLOWED"

    invoke-virtual {v1, v0}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v0

    move-object/from16 v19, v14

    .end local v14    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v19, "$this$forEach$iv":Ljava/lang/Iterable;
    const-string v14, "true"

    if-eqz v0, :cond_7

    .line 380
    invoke-virtual {v1}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 381
    .local v0, "autoSelectValue":Ljava/lang/CharSequence;
    invoke-static {v0, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_c

    .line 382
    const/4 v0, 0x1

    move v8, v0

    .end local v8    # "autoSelectAllowed":Z
    .local v0, "autoSelectAllowed":Z
    goto :goto_1

    .line 384
    .end local v0    # "autoSelectAllowed":Z
    .restart local v8    # "autoSelectAllowed":Z
    :cond_7
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_AUTO_SELECT_FROM_OPTION"

    invoke-virtual {v1, v0}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 385
    const/4 v0, 0x1

    move v10, v0

    .end local v10    # "autoSelectAllowedFromOption":Z
    .local v0, "autoSelectAllowedFromOption":Z
    goto :goto_1

    .line 386
    .end local v0    # "autoSelectAllowedFromOption":Z
    .restart local v10    # "autoSelectAllowedFromOption":Z
    :cond_8
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_IS_DEFAULT_ICON_PREFERRED"

    invoke-virtual {v1, v0}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 387
    invoke-virtual {v1}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 388
    .local v0, "defaultIconValue":Ljava/lang/CharSequence;
    invoke-static {v0, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_c

    .line 389
    const/4 v0, 0x1

    move v11, v0

    .end local v11    # "isDefaultIconPreferredAsSingleProvider":Z
    .local v0, "isDefaultIconPreferredAsSingleProvider":Z
    goto :goto_1

    .line 391
    .end local v0    # "isDefaultIconPreferredAsSingleProvider":Z
    .restart local v11    # "isDefaultIconPreferredAsSingleProvider":Z
    :cond_9
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_DEFAULT_ICON_RES_ID"

    invoke-virtual {v1, v0}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 392
    const/4 v0, 0x1

    move v12, v0

    .end local v12    # "isDefaultIcon":Z
    .local v0, "isDefaultIcon":Z
    goto :goto_1

    .line 393
    .end local v0    # "isDefaultIcon":Z
    .restart local v12    # "isDefaultIcon":Z
    :cond_a
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_DEDUPLICATION_ID"

    invoke-virtual {v1, v0}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 394
    invoke-virtual {v1}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    move-object v13, v0

    .end local v13    # "entryGroupId":Ljava/lang/Object;
    .local v0, "entryGroupId":Ljava/lang/Object;
    goto :goto_1

    .line 395
    .end local v0    # "entryGroupId":Ljava/lang/Object;
    .restart local v13    # "entryGroupId":Ljava/lang/Object;
    :cond_b
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_AFFILIATED_DOMAIN"

    invoke-virtual {v1, v0}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 396
    invoke-virtual {v1}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    move-object/from16 v32, v0

    .line 398
    :cond_c
    :goto_1
    nop

    .line 602
    .end local v1    # "it":Landroid/app/slice/SliceItem;
    .end local v17    # "$i$a$-forEach-PublicKeyCredentialEntry$Api28Impl$fromSlice$1":I
    move-object/from16 v1, p0

    move-object/from16 v14, v19

    .end local v18    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_0

    .line 603
    .end local v19    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v14    # "$this$forEach$iv":Ljava/lang/Iterable;
    :cond_d
    move-object/from16 v19, v14

    .line 400
    .end local v14    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$forEach":I
    nop

    .line 402
    :try_start_0
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 403
    nop

    .line 404
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 405
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 406
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 407
    nop

    .line 408
    nop

    .line 410
    sget-object v0, Landroidx/credentials/provider/BeginGetPublicKeyCredentialOption;->Companion:Landroidx/credentials/provider/BeginGetPublicKeyCredentialOption$Companion;

    .line 411
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 412
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    .line 410
    invoke-virtual {v0, v1, v14}, Landroidx/credentials/provider/BeginGetPublicKeyCredentialOption$Companion;->createFromEntrySlice$credentials_release(Landroid/os/Bundle;Ljava/lang/String;)Landroidx/credentials/provider/BeginGetPublicKeyCredentialOption;

    move-result-object v25

    .line 414
    nop

    .line 415
    nop

    .line 416
    nop

    .line 417
    nop

    .line 419
    nop

    .line 401
    new-instance v0, Landroidx/credentials/provider/PublicKeyCredentialEntry;

    .line 402
    nop

    .line 403
    nop

    .line 404
    nop

    .line 405
    nop

    .line 406
    nop

    .line 407
    nop

    .line 408
    nop

    .line 410
    nop

    .line 415
    nop

    .line 414
    nop

    .line 416
    nop

    .line 417
    nop

    .line 418
    const/16 v30, 0x1

    .line 419
    nop

    .line 401
    move-object/from16 v17, v0

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object/from16 v20, v2

    move-object/from16 v21, v6

    move-object/from16 v22, v5

    move-object/from16 v23, v7

    move/from16 v24, v8

    move/from16 v26, v11

    move-object/from16 v27, v13

    move-object/from16 v28, v32

    move/from16 v29, v10

    move/from16 v31, v12

    invoke-direct/range {v17 .. v31}, Landroidx/credentials/provider/PublicKeyCredentialEntry;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;Landroid/graphics/drawable/Icon;Ljava/time/Instant;ZLandroidx/credentials/provider/BeginGetPublicKeyCredentialOption;ZLjava/lang/CharSequence;Ljava/lang/CharSequence;ZZZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 421
    :catch_0
    move-exception v0

    .line 422
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "fromSlice failed with: "

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v14, "PublicKeyCredEntry"

    invoke-static {v14, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    const/4 v1, 0x0

    move-object v0, v1

    .line 400
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2
    return-object v0
.end method

.method public static final isDefaultIcon(Landroidx/credentials/provider/PublicKeyCredentialEntry;)Z
    .locals 2
    .param p0, "entry"    # Landroidx/credentials/provider/PublicKeyCredentialEntry;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "entry"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 236
    invoke-static {p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->access$isCreatedFromSlice$p(Landroidx/credentials/provider/PublicKeyCredentialEntry;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 237
    invoke-static {p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->access$isDefaultIconFromSlice$p(Landroidx/credentials/provider/PublicKeyCredentialEntry;)Z

    move-result v0

    return v0

    .line 239
    :cond_0
    invoke-virtual {p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Icon;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 240
    invoke-virtual {p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Icon;->getResId()I

    move-result v0

    sget v1, Landroidx/credentials/R$drawable;->ic_passkey:I

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 239
    :goto_0
    return v0
.end method

.method public static final toSlice(Landroidx/credentials/provider/PublicKeyCredentialEntry;)Landroid/app/slice/Slice;
    .locals 20
    .param p0, "entry"    # Landroidx/credentials/provider/PublicKeyCredentialEntry;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "entry"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 246
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->getType()Ljava/lang/String;

    move-result-object v2

    .line 247
    .local v2, "type":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->getUsername()Ljava/lang/CharSequence;

    move-result-object v3

    .line 248
    .local v3, "title":Ljava/lang/CharSequence;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v4

    .line 249
    .local v4, "subTitle":Ljava/lang/CharSequence;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v5

    .line 250
    .local v5, "pendingIntent":Landroid/app/PendingIntent;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->getTypeDisplayName()Ljava/lang/CharSequence;

    move-result-object v6

    .line 251
    .local v6, "typeDisplayName":Ljava/lang/CharSequence;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->getLastUsedTime()Ljava/time/Instant;

    move-result-object v7

    .line 252
    .local v7, "lastUsedTime":Ljava/time/Instant;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v8

    .line 253
    .local v8, "icon":Landroid/graphics/drawable/Icon;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->isAutoSelectAllowed()Z

    move-result v9

    .line 254
    .local v9, "isAutoSelectAllowed":Z
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->getBeginGetCredentialOption()Landroidx/credentials/provider/BeginGetCredentialOption;

    move-result-object v10

    .line 255
    .local v10, "beginGetPublicKeyCredentialOption":Landroidx/credentials/provider/BeginGetCredentialOption;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->getEntryGroupId()Ljava/lang/CharSequence;

    move-result-object v11

    .line 256
    .local v11, "entryGroupId":Ljava/lang/CharSequence;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->getAffiliatedDomain()Ljava/lang/CharSequence;

    move-result-object v12

    .line 258
    .local v12, "affiliatedDomain":Ljava/lang/CharSequence;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->isDefaultIconPreferredAsSingleProvider()Z

    move-result v0

    .line 257
    move v13, v0

    .line 261
    .local v13, "isDefaultIconPreferredAsSingleProvider":Z
    const-string v0, "true"

    const-string v14, "false"

    if-eqz v9, :cond_0

    .line 262
    move-object v15, v0

    goto :goto_0

    .line 264
    :cond_0
    move-object v15, v14

    .line 261
    :goto_0
    nop

    .line 260
    nop

    .line 267
    .local v15, "autoSelectAllowed":Ljava/lang/String;
    if-eqz v13, :cond_1

    .line 268
    goto :goto_1

    .line 270
    :cond_1
    move-object v0, v14

    .line 267
    :goto_1
    nop

    .line 266
    move-object v14, v0

    .line 273
    .local v14, "isUsingDefaultIcon":Ljava/lang/String;
    new-instance v0, Landroid/app/slice/Slice$Builder;

    sget-object v1, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    move/from16 v16, v9

    .end local v9    # "isAutoSelectAllowed":Z
    .local v16, "isAutoSelectAllowed":Z
    new-instance v9, Landroid/app/slice/SliceSpec;

    move/from16 v17, v13

    .end local v13    # "isDefaultIconPreferredAsSingleProvider":Z
    .local v17, "isDefaultIconPreferredAsSingleProvider":Z
    const/4 v13, 0x1

    invoke-direct {v9, v2, v13}, Landroid/app/slice/SliceSpec;-><init>(Ljava/lang/String;I)V

    invoke-direct {v0, v1, v9}, Landroid/app/slice/Slice$Builder;-><init>(Landroid/net/Uri;Landroid/app/slice/SliceSpec;)V

    .line 275
    nop

    .line 276
    nop

    .line 277
    const-string v1, "androidx.credentials.provider.credentialEntry.SLICE_HINT_TYPE_DISPLAY_NAME"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 274
    const/4 v9, 0x0

    invoke-virtual {v0, v6, v9, v1}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 279
    const-string v1, "androidx.credentials.provider.credentialEntry.SLICE_HINT_USER_NAME"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v3, v9, v1}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 280
    const-string v1, "androidx.credentials.provider.credentialEntry.SLICE_HINT_CREDENTIAL_TYPE_DISPLAY_NAME"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v4, v9, v1}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 282
    move-object v1, v15

    check-cast v1, Ljava/lang/CharSequence;

    .line 283
    nop

    .line 284
    const-string v18, "androidx.credentials.provider.credentialEntry.SLICE_HINT_AUTO_ALLOWED"

    invoke-static/range {v18 .. v18}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    .line 281
    invoke-virtual {v0, v1, v9, v13}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 287
    invoke-virtual {v10}, Landroidx/credentials/provider/BeginGetCredentialOption;->getId()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 288
    nop

    .line 289
    const-string v13, "androidx.credentials.provider.credentialEntry.SLICE_HINT_OPTION_ID"

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    .line 286
    invoke-virtual {v0, v1, v9, v13}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 291
    const-string v1, "androidx.credentials.provider.credentialEntry.SLICE_HINT_PROFILE_ICON"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v8, v9, v1}, Landroid/app/slice/Slice$Builder;->addIcon(Landroid/graphics/drawable/Icon;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 293
    nop

    .line 294
    nop

    .line 295
    const-string v1, "androidx.credentials.provider.credentialEntry.SLICE_HINT_DEDUPLICATION_ID"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 292
    invoke-virtual {v0, v11, v9, v1}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 298
    nop

    .line 299
    nop

    .line 300
    const-string v1, "androidx.credentials.provider.credentialEntry.SLICE_HINT_AFFILIATED_DOMAIN"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 297
    invoke-virtual {v0, v12, v9, v1}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 303
    move-object v1, v14

    check-cast v1, Ljava/lang/CharSequence;

    .line 304
    nop

    .line 305
    const-string v13, "androidx.credentials.provider.credentialEntry.SLICE_HINT_IS_DEFAULT_ICON_PREFERRED"

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    .line 302
    invoke-virtual {v0, v1, v9, v13}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 272
    move-object v1, v0

    .line 307
    .local v1, "sliceBuilder":Landroid/app/slice/Slice$Builder;
    nop

    .line 308
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->hasDefaultIcon()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 309
    nop

    .line 310
    nop

    .line 311
    nop

    .line 312
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_DEFAULT_ICON_RES_ID"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 309
    const/4 v13, 0x1

    invoke-virtual {v1, v13, v9, v0}, Landroid/app/slice/Slice$Builder;->addInt(ILjava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 315
    :catch_0
    move-exception v0

    .line 317
    :cond_2
    :goto_2
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/PublicKeyCredentialEntry;->isAutoSelectAllowedFromOption()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 318
    nop

    .line 319
    nop

    .line 320
    nop

    .line 321
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_AUTO_SELECT_FROM_OPTION"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 318
    const/4 v13, 0x1

    invoke-virtual {v1, v13, v9, v0}, Landroid/app/slice/Slice$Builder;->addInt(ILjava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    .line 324
    :cond_3
    if-eqz v7, :cond_4

    .line 325
    nop

    .line 326
    move-object v13, v10

    .end local v10    # "beginGetPublicKeyCredentialOption":Landroidx/credentials/provider/BeginGetCredentialOption;
    .local v13, "beginGetPublicKeyCredentialOption":Landroidx/credentials/provider/BeginGetCredentialOption;
    invoke-virtual {v7}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v9

    .line 327
    nop

    .line 328
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_LAST_USED_TIME_MILLIS"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 325
    move-object/from16 v19, v2

    const/4 v2, 0x0

    .end local v2    # "type":Ljava/lang/String;
    .local v19, "type":Ljava/lang/String;
    invoke-virtual {v1, v9, v10, v2, v0}, Landroid/app/slice/Slice$Builder;->addLong(JLjava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    goto :goto_3

    .line 324
    .end local v13    # "beginGetPublicKeyCredentialOption":Landroidx/credentials/provider/BeginGetCredentialOption;
    .end local v19    # "type":Ljava/lang/String;
    .restart local v2    # "type":Ljava/lang/String;
    .restart local v10    # "beginGetPublicKeyCredentialOption":Landroidx/credentials/provider/BeginGetCredentialOption;
    :cond_4
    move-object/from16 v19, v2

    move-object v13, v10

    .line 331
    .end local v2    # "type":Ljava/lang/String;
    .end local v10    # "beginGetPublicKeyCredentialOption":Landroidx/credentials/provider/BeginGetCredentialOption;
    .restart local v13    # "beginGetPublicKeyCredentialOption":Landroidx/credentials/provider/BeginGetCredentialOption;
    .restart local v19    # "type":Ljava/lang/String;
    :goto_3
    nop

    .line 332
    nop

    .line 333
    new-instance v0, Landroid/app/slice/Slice$Builder;

    invoke-direct {v0, v1}, Landroid/app/slice/Slice$Builder;-><init>(Landroid/app/slice/Slice$Builder;)V

    .line 334
    const-string v2, "androidx.credentials.provider.credentialEntry.SLICE_HINT_PENDING_INTENT"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/slice/Slice$Builder;->addHints(Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 335
    invoke-virtual {v0}, Landroid/app/slice/Slice$Builder;->build()Landroid/app/slice/Slice;

    move-result-object v0

    .line 336
    nop

    .line 331
    const/4 v2, 0x0

    invoke-virtual {v1, v5, v0, v2}, Landroid/app/slice/Slice$Builder;->addAction(Landroid/app/PendingIntent;Landroid/app/slice/Slice;Ljava/lang/String;)Landroid/app/slice/Slice$Builder;

    .line 338
    invoke-virtual {v1}, Landroid/app/slice/Slice$Builder;->build()Landroid/app/slice/Slice;

    move-result-object v0

    const-string v2, "sliceBuilder.build()"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method
