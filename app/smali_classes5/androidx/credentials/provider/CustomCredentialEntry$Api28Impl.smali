.class final Landroidx/credentials/provider/CustomCredentialEntry$Api28Impl;
.super Ljava/lang/Object;
.source "CustomCredentialEntry.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/credentials/provider/CustomCredentialEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Api28Impl"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCustomCredentialEntry.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CustomCredentialEntry.kt\nandroidx/credentials/provider/CustomCredentialEntry$Api28Impl\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,645:1\n1855#2,2:646\n*S KotlinDebug\n*F\n+ 1 CustomCredentialEntry.kt\nandroidx/credentials/provider/CustomCredentialEntry$Api28Impl\n*L\n373#1:646,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0008\u00c3\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0003\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0007J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0004H\u0007J\u0010\u0010\n\u001a\u00020\u00062\u0006\u0010\t\u001a\u00020\u0004H\u0007\u00a8\u0006\u000b"
    }
    d2 = {
        "Landroidx/credentials/provider/CustomCredentialEntry$Api28Impl;",
        "",
        "()V",
        "fromSlice",
        "Landroidx/credentials/provider/CustomCredentialEntry;",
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
.field public static final INSTANCE:Landroidx/credentials/provider/CustomCredentialEntry$Api28Impl;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/credentials/provider/CustomCredentialEntry$Api28Impl;

    invoke-direct {v0}, Landroidx/credentials/provider/CustomCredentialEntry$Api28Impl;-><init>()V

    sput-object v0, Landroidx/credentials/provider/CustomCredentialEntry$Api28Impl;->INSTANCE:Landroidx/credentials/provider/CustomCredentialEntry$Api28Impl;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final fromSlice(Landroid/app/slice/Slice;)Landroidx/credentials/provider/CustomCredentialEntry;
    .locals 32
    .param p0, "slice"    # Landroid/app/slice/Slice;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "slice"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 358
    invoke-virtual/range {p0 .. p0}, Landroid/app/slice/Slice;->getSpec()Landroid/app/slice/SliceSpec;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/app/slice/SliceSpec;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v2, "slice.spec!!.type"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v0

    .line 359
    .local v2, "type":Ljava/lang/String;
    const/4 v0, 0x0

    .line 360
    .local v0, "typeDisplayName":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 361
    .local v3, "title":Ljava/lang/Object;
    const/4 v4, 0x0

    .line 362
    .local v4, "subtitle":Ljava/lang/Object;
    const/4 v5, 0x0

    .line 363
    .local v5, "icon":Ljava/lang/Object;
    const/4 v6, 0x0

    .line 364
    .local v6, "pendingIntent":Ljava/lang/Object;
    const/4 v7, 0x0

    .line 365
    .local v7, "lastUsedTime":Ljava/lang/Object;
    const/4 v8, 0x0

    .line 366
    .local v8, "autoSelectAllowed":Z
    const/4 v9, 0x0

    .line 367
    .local v9, "beginGetCredentialOptionId":Ljava/lang/Object;
    const/4 v10, 0x0

    .line 368
    .local v10, "entryGroupId":Ljava/lang/Object;
    const/4 v11, 0x0

    .line 369
    .local v11, "autoSelectAllowedFromOption":Z
    const/4 v12, 0x0

    .line 370
    .local v12, "isDefaultIconPreferredAsSingleProvider":Z
    const/4 v13, 0x0

    .line 371
    .local v13, "isDefaultIcon":Z
    const/4 v14, 0x0

    .line 373
    .local v14, "affiliatedDomain":Ljava/lang/Object;
    invoke-virtual/range {p0 .. p0}, Landroid/app/slice/Slice;->getItems()Ljava/util/List;

    move-result-object v15

    move-object/from16 v16, v0

    .end local v0    # "typeDisplayName":Ljava/lang/Object;
    .local v16, "typeDisplayName":Ljava/lang/Object;
    const-string v0, "slice.items"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, v15

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 646
    .local v15, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    move-object/from16 v20, v3

    move-object/from16 v21, v4

    move-object/from16 v22, v5

    move-object/from16 v23, v6

    move-object/from16 v24, v7

    move/from16 v25, v8

    move-object/from16 v26, v9

    move-object/from16 v27, v10

    move/from16 v28, v11

    move/from16 v29, v12

    move/from16 v30, v13

    move-object/from16 v31, v14

    move-object/from16 v19, v16

    .end local v3    # "title":Ljava/lang/Object;
    .end local v4    # "subtitle":Ljava/lang/Object;
    .end local v5    # "icon":Ljava/lang/Object;
    .end local v6    # "pendingIntent":Ljava/lang/Object;
    .end local v7    # "lastUsedTime":Ljava/lang/Object;
    .end local v8    # "autoSelectAllowed":Z
    .end local v9    # "beginGetCredentialOptionId":Ljava/lang/Object;
    .end local v10    # "entryGroupId":Ljava/lang/Object;
    .end local v11    # "autoSelectAllowedFromOption":Z
    .end local v12    # "isDefaultIconPreferredAsSingleProvider":Z
    .end local v13    # "isDefaultIcon":Z
    .end local v14    # "affiliatedDomain":Ljava/lang/Object;
    .end local v16    # "typeDisplayName":Ljava/lang/Object;
    .local v19, "typeDisplayName":Ljava/lang/Object;
    .local v20, "title":Ljava/lang/Object;
    .local v21, "subtitle":Ljava/lang/Object;
    .local v22, "icon":Ljava/lang/Object;
    .local v23, "pendingIntent":Ljava/lang/Object;
    .local v24, "lastUsedTime":Ljava/lang/Object;
    .local v25, "autoSelectAllowed":Z
    .local v26, "beginGetCredentialOptionId":Ljava/lang/Object;
    .local v27, "entryGroupId":Ljava/lang/Object;
    .local v28, "autoSelectAllowedFromOption":Z
    .local v29, "isDefaultIconPreferredAsSingleProvider":Z
    .local v30, "isDefaultIcon":Z
    .local v31, "affiliatedDomain":Ljava/lang/Object;
    :goto_0
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Landroid/app/slice/SliceItem;

    .local v4, "it":Landroid/app/slice/SliceItem;
    const/4 v5, 0x0

    .line 374
    .local v5, "$i$a$-forEach-CustomCredentialEntry$Api28Impl$fromSlice$1":I
    const-string v6, "androidx.credentials.provider.credentialEntry.SLICE_HINT_TYPE_DISPLAY_NAME"

    invoke-virtual {v4, v6}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 375
    invoke-virtual {v4}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    move-object/from16 v19, v6

    .end local v19    # "typeDisplayName":Ljava/lang/Object;
    .local v6, "typeDisplayName":Ljava/lang/Object;
    goto/16 :goto_1

    .line 376
    .end local v6    # "typeDisplayName":Ljava/lang/Object;
    .restart local v19    # "typeDisplayName":Ljava/lang/Object;
    :cond_0
    const-string v6, "androidx.credentials.provider.credentialEntry.SLICE_HINT_USER_NAME"

    invoke-virtual {v4, v6}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 377
    invoke-virtual {v4}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    move-object/from16 v20, v6

    .end local v20    # "title":Ljava/lang/Object;
    .local v6, "title":Ljava/lang/Object;
    goto/16 :goto_1

    .line 378
    .end local v6    # "title":Ljava/lang/Object;
    .restart local v20    # "title":Ljava/lang/Object;
    :cond_1
    const-string v6, "androidx.credentials.provider.credentialEntry.SLICE_HINT_CREDENTIAL_TYPE_DISPLAY_NAME"

    invoke-virtual {v4, v6}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 379
    invoke-virtual {v4}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    move-object/from16 v21, v6

    .end local v21    # "subtitle":Ljava/lang/Object;
    .local v6, "subtitle":Ljava/lang/Object;
    goto/16 :goto_1

    .line 380
    .end local v6    # "subtitle":Ljava/lang/Object;
    .restart local v21    # "subtitle":Ljava/lang/Object;
    :cond_2
    const-string v6, "androidx.credentials.provider.credentialEntry.SLICE_HINT_PROFILE_ICON"

    invoke-virtual {v4, v6}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 381
    invoke-virtual {v4}, Landroid/app/slice/SliceItem;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v6

    move-object/from16 v22, v6

    .end local v22    # "icon":Ljava/lang/Object;
    .local v6, "icon":Ljava/lang/Object;
    goto/16 :goto_1

    .line 382
    .end local v6    # "icon":Ljava/lang/Object;
    .restart local v22    # "icon":Ljava/lang/Object;
    :cond_3
    const-string v6, "androidx.credentials.provider.credentialEntry.SLICE_HINT_PENDING_INTENT"

    invoke-virtual {v4, v6}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 383
    invoke-virtual {v4}, Landroid/app/slice/SliceItem;->getAction()Landroid/app/PendingIntent;

    move-result-object v6

    move-object/from16 v23, v6

    .end local v23    # "pendingIntent":Ljava/lang/Object;
    .local v6, "pendingIntent":Ljava/lang/Object;
    goto/16 :goto_1

    .line 384
    .end local v6    # "pendingIntent":Ljava/lang/Object;
    .restart local v23    # "pendingIntent":Ljava/lang/Object;
    :cond_4
    const-string v6, "androidx.credentials.provider.credentialEntry.SLICE_HINT_OPTION_ID"

    invoke-virtual {v4, v6}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 385
    invoke-virtual {v4}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    move-object/from16 v26, v6

    .end local v26    # "beginGetCredentialOptionId":Ljava/lang/Object;
    .local v6, "beginGetCredentialOptionId":Ljava/lang/Object;
    goto/16 :goto_1

    .line 386
    .end local v6    # "beginGetCredentialOptionId":Ljava/lang/Object;
    .restart local v26    # "beginGetCredentialOptionId":Ljava/lang/Object;
    :cond_5
    const-string v6, "androidx.credentials.provider.credentialEntry.SLICE_HINT_LAST_USED_TIME_MILLIS"

    invoke-virtual {v4, v6}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 387
    invoke-virtual {v4}, Landroid/app/slice/SliceItem;->getLong()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v6

    move-object/from16 v24, v6

    .end local v24    # "lastUsedTime":Ljava/lang/Object;
    .local v6, "lastUsedTime":Ljava/lang/Object;
    goto :goto_1

    .line 388
    .end local v6    # "lastUsedTime":Ljava/lang/Object;
    .restart local v24    # "lastUsedTime":Ljava/lang/Object;
    :cond_6
    const-string v6, "androidx.credentials.provider.credentialEntry.SLICE_HINT_AUTO_ALLOWED"

    invoke-virtual {v4, v6}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v6

    const-string v7, "true"

    if-eqz v6, :cond_7

    .line 389
    invoke-virtual {v4}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    .line 390
    .local v6, "autoSelectValue":Ljava/lang/CharSequence;
    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 391
    const/4 v6, 0x1

    move/from16 v25, v6

    .end local v25    # "autoSelectAllowed":Z
    .local v6, "autoSelectAllowed":Z
    goto :goto_1

    .line 393
    .end local v6    # "autoSelectAllowed":Z
    .restart local v25    # "autoSelectAllowed":Z
    :cond_7
    const-string v6, "androidx.credentials.provider.credentialEntry.SLICE_HINT_DEDUPLICATION_ID"

    invoke-virtual {v4, v6}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 394
    invoke-virtual {v4}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    move-object/from16 v27, v6

    .end local v27    # "entryGroupId":Ljava/lang/Object;
    .local v6, "entryGroupId":Ljava/lang/Object;
    goto :goto_1

    .line 395
    .end local v6    # "entryGroupId":Ljava/lang/Object;
    .restart local v27    # "entryGroupId":Ljava/lang/Object;
    :cond_8
    const-string v6, "androidx.credentials.provider.credentialEntry.SLICE_HINT_AUTO_SELECT_FROM_OPTION"

    invoke-virtual {v4, v6}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 396
    const/4 v6, 0x1

    move/from16 v28, v6

    .end local v28    # "autoSelectAllowedFromOption":Z
    .local v6, "autoSelectAllowedFromOption":Z
    goto :goto_1

    .line 397
    .end local v6    # "autoSelectAllowedFromOption":Z
    .restart local v28    # "autoSelectAllowedFromOption":Z
    :cond_9
    const-string v6, "androidx.credentials.provider.credentialEntry.SLICE_HINT_IS_DEFAULT_ICON_PREFERRED"

    invoke-virtual {v4, v6}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 398
    invoke-virtual {v4}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    .line 399
    .local v6, "defaultIconValue":Ljava/lang/CharSequence;
    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 400
    const/4 v6, 0x1

    move/from16 v29, v6

    .end local v29    # "isDefaultIconPreferredAsSingleProvider":Z
    .local v6, "isDefaultIconPreferredAsSingleProvider":Z
    goto :goto_1

    .line 402
    .end local v6    # "isDefaultIconPreferredAsSingleProvider":Z
    .restart local v29    # "isDefaultIconPreferredAsSingleProvider":Z
    :cond_a
    const-string v6, "androidx.credentials.provider.credentialEntry.SLICE_HINT_DEFAULT_ICON_RES_ID"

    invoke-virtual {v4, v6}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b

    .line 403
    const/4 v6, 0x1

    move/from16 v30, v6

    .end local v30    # "isDefaultIcon":Z
    .local v6, "isDefaultIcon":Z
    goto :goto_1

    .line 404
    .end local v6    # "isDefaultIcon":Z
    .restart local v30    # "isDefaultIcon":Z
    :cond_b
    const-string v6, "androidx.credentials.provider.credentialEntry.SLICE_HINT_AFFILIATED_DOMAIN"

    invoke-virtual {v4, v6}, Landroid/app/slice/SliceItem;->hasHint(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 405
    invoke-virtual {v4}, Landroid/app/slice/SliceItem;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    move-object/from16 v31, v6

    .line 407
    :cond_c
    :goto_1
    nop

    .line 646
    .end local v4    # "it":Landroid/app/slice/SliceItem;
    .end local v5    # "$i$a$-forEach-CustomCredentialEntry$Api28Impl$fromSlice$1":I
    nop

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_0

    .line 647
    :cond_d
    nop

    .line 409
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$forEach":I
    nop

    .line 410
    :try_start_0
    new-instance v0, Landroidx/credentials/provider/CustomCredentialEntry;

    .line 411
    nop

    .line 412
    invoke-static/range {v20 .. v20}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 413
    invoke-static/range {v23 .. v23}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 414
    nop

    .line 415
    nop

    .line 416
    nop

    .line 417
    invoke-static/range {v22 .. v22}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 418
    nop

    .line 420
    new-instance v3, Landroidx/credentials/provider/BeginGetCustomCredentialOption;

    .line 421
    invoke-static/range {v26 .. v26}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 422
    nop

    .line 423
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 420
    invoke-direct {v3, v4, v2, v5}, Landroidx/credentials/provider/BeginGetCustomCredentialOption;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)V

    move-object v12, v3

    check-cast v12, Landroidx/credentials/provider/BeginGetCredentialOption;

    .line 425
    nop

    .line 426
    nop

    .line 427
    nop

    .line 428
    nop

    .line 429
    const/16 v17, 0x1

    .line 430
    nop

    .line 410
    move-object v3, v0

    move-object v4, v2

    move-object/from16 v5, v20

    move-object/from16 v6, v23

    move/from16 v7, v25

    move-object/from16 v8, v21

    move-object/from16 v9, v19

    move-object/from16 v10, v22

    move-object/from16 v11, v24

    move/from16 v13, v29

    move-object/from16 v14, v27

    move-object/from16 v15, v31

    move/from16 v16, v28

    move/from16 v18, v30

    invoke-direct/range {v3 .. v18}, Landroidx/credentials/provider/CustomCredentialEntry;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Landroid/app/PendingIntent;ZLjava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Icon;Ljava/time/Instant;Landroidx/credentials/provider/BeginGetCredentialOption;ZLjava/lang/CharSequence;Ljava/lang/CharSequence;ZZZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 432
    :catch_0
    move-exception v0

    .line 433
    .local v0, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fromSlice failed with: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CredentialEntry"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 434
    const/4 v3, 0x0

    move-object v0, v3

    .line 409
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2
    return-object v0
.end method

.method public static final isDefaultIcon(Landroidx/credentials/provider/CustomCredentialEntry;)Z
    .locals 2
    .param p0, "entry"    # Landroidx/credentials/provider/CustomCredentialEntry;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "entry"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 242
    invoke-static {p0}, Landroidx/credentials/provider/CustomCredentialEntry;->access$isCreatedFromSlice$p(Landroidx/credentials/provider/CustomCredentialEntry;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 243
    invoke-static {p0}, Landroidx/credentials/provider/CustomCredentialEntry;->access$isDefaultIconFromSlice$p(Landroidx/credentials/provider/CustomCredentialEntry;)Z

    move-result v0

    return v0

    .line 245
    :cond_0
    invoke-virtual {p0}, Landroidx/credentials/provider/CustomCredentialEntry;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Icon;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 246
    invoke-virtual {p0}, Landroidx/credentials/provider/CustomCredentialEntry;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Icon;->getResId()I

    move-result v0

    sget v1, Landroidx/credentials/R$drawable;->ic_other_sign_in:I

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 245
    :goto_0
    return v0
.end method

.method public static final toSlice(Landroidx/credentials/provider/CustomCredentialEntry;)Landroid/app/slice/Slice;
    .locals 20
    .param p0, "entry"    # Landroidx/credentials/provider/CustomCredentialEntry;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "entry"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 252
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/CustomCredentialEntry;->getType()Ljava/lang/String;

    move-result-object v2

    .line 253
    .local v2, "type":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/CustomCredentialEntry;->getTitle()Ljava/lang/CharSequence;

    move-result-object v3

    .line 254
    .local v3, "title":Ljava/lang/CharSequence;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/CustomCredentialEntry;->getSubtitle()Ljava/lang/CharSequence;

    move-result-object v4

    .line 255
    .local v4, "subtitle":Ljava/lang/CharSequence;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/CustomCredentialEntry;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v5

    .line 256
    .local v5, "pendingIntent":Landroid/app/PendingIntent;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/CustomCredentialEntry;->getTypeDisplayName()Ljava/lang/CharSequence;

    move-result-object v6

    .line 257
    .local v6, "typeDisplayName":Ljava/lang/CharSequence;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/CustomCredentialEntry;->getLastUsedTime()Ljava/time/Instant;

    move-result-object v7

    .line 258
    .local v7, "lastUsedTime":Ljava/time/Instant;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/CustomCredentialEntry;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v8

    .line 259
    .local v8, "icon":Landroid/graphics/drawable/Icon;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/CustomCredentialEntry;->isAutoSelectAllowed()Z

    move-result v9

    .line 260
    .local v9, "isAutoSelectAllowed":Z
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/CustomCredentialEntry;->getBeginGetCredentialOption()Landroidx/credentials/provider/BeginGetCredentialOption;

    move-result-object v10

    .line 261
    .local v10, "beginGetCredentialOption":Landroidx/credentials/provider/BeginGetCredentialOption;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/CustomCredentialEntry;->getEntryGroupId()Ljava/lang/CharSequence;

    move-result-object v11

    .line 262
    .local v11, "entryGroupId":Ljava/lang/CharSequence;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/CustomCredentialEntry;->getAffiliatedDomain()Ljava/lang/CharSequence;

    move-result-object v12

    .line 264
    .local v12, "affiliatedDomain":Ljava/lang/CharSequence;
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/CustomCredentialEntry;->isDefaultIconPreferredAsSingleProvider()Z

    move-result v0

    .line 263
    move v13, v0

    .line 267
    .local v13, "isDefaultIconPreferredAsSingleProvider":Z
    const-string v0, "true"

    const-string v14, "false"

    if-eqz v9, :cond_0

    .line 268
    move-object v15, v0

    goto :goto_0

    .line 270
    :cond_0
    move-object v15, v14

    .line 267
    :goto_0
    nop

    .line 266
    nop

    .line 274
    .local v15, "autoSelectAllowed":Ljava/lang/String;
    if-eqz v13, :cond_1

    .line 275
    goto :goto_1

    .line 277
    :cond_1
    move-object v0, v14

    .line 274
    :goto_1
    nop

    .line 273
    move-object v14, v0

    .line 280
    .local v14, "isUsingDefaultIconPreferred":Ljava/lang/String;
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

    .line 282
    nop

    .line 283
    nop

    .line 284
    const-string v1, "androidx.credentials.provider.credentialEntry.SLICE_HINT_TYPE_DISPLAY_NAME"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 281
    const/4 v9, 0x0

    invoke-virtual {v0, v6, v9, v1}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 286
    const-string v1, "androidx.credentials.provider.credentialEntry.SLICE_HINT_USER_NAME"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v3, v9, v1}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 287
    const-string v1, "androidx.credentials.provider.credentialEntry.SLICE_HINT_CREDENTIAL_TYPE_DISPLAY_NAME"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v4, v9, v1}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 289
    move-object v1, v15

    check-cast v1, Ljava/lang/CharSequence;

    .line 290
    nop

    .line 291
    const-string v18, "androidx.credentials.provider.credentialEntry.SLICE_HINT_AUTO_ALLOWED"

    invoke-static/range {v18 .. v18}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    .line 288
    invoke-virtual {v0, v1, v9, v13}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 294
    invoke-virtual {v10}, Landroidx/credentials/provider/BeginGetCredentialOption;->getId()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 295
    nop

    .line 296
    const-string v13, "androidx.credentials.provider.credentialEntry.SLICE_HINT_OPTION_ID"

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    .line 293
    invoke-virtual {v0, v1, v9, v13}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 299
    nop

    .line 300
    nop

    .line 301
    const-string v1, "androidx.credentials.provider.credentialEntry.SLICE_HINT_DEDUPLICATION_ID"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 298
    invoke-virtual {v0, v11, v9, v1}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 304
    nop

    .line 305
    nop

    .line 306
    const-string v1, "androidx.credentials.provider.credentialEntry.SLICE_HINT_AFFILIATED_DOMAIN"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 303
    invoke-virtual {v0, v12, v9, v1}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 308
    const-string v1, "androidx.credentials.provider.credentialEntry.SLICE_HINT_PROFILE_ICON"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v8, v9, v1}, Landroid/app/slice/Slice$Builder;->addIcon(Landroid/graphics/drawable/Icon;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 310
    move-object v1, v14

    check-cast v1, Ljava/lang/CharSequence;

    .line 311
    nop

    .line 312
    const-string v13, "androidx.credentials.provider.credentialEntry.SLICE_HINT_IS_DEFAULT_ICON_PREFERRED"

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    .line 309
    invoke-virtual {v0, v1, v9, v13}, Landroid/app/slice/Slice$Builder;->addText(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 279
    move-object v1, v0

    .line 315
    .local v1, "sliceBuilder":Landroid/app/slice/Slice$Builder;
    nop

    .line 316
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/CustomCredentialEntry;->hasDefaultIcon()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 317
    nop

    .line 318
    nop

    .line 319
    nop

    .line 320
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_DEFAULT_ICON_RES_ID"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 317
    const/4 v13, 0x1

    invoke-virtual {v1, v13, v9, v0}, Landroid/app/slice/Slice$Builder;->addInt(ILjava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 323
    :catch_0
    move-exception v0

    .line 325
    :cond_2
    :goto_2
    invoke-virtual/range {p0 .. p0}, Landroidx/credentials/provider/CustomCredentialEntry;->isAutoSelectAllowedFromOption()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 326
    nop

    .line 327
    nop

    .line 328
    nop

    .line 329
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_AUTO_SELECT_FROM_OPTION"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 326
    const/4 v13, 0x1

    invoke-virtual {v1, v13, v9, v0}, Landroid/app/slice/Slice$Builder;->addInt(ILjava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    .line 332
    :cond_3
    if-eqz v7, :cond_4

    .line 333
    nop

    .line 334
    move-object v13, v10

    .end local v10    # "beginGetCredentialOption":Landroidx/credentials/provider/BeginGetCredentialOption;
    .local v13, "beginGetCredentialOption":Landroidx/credentials/provider/BeginGetCredentialOption;
    invoke-virtual {v7}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v9

    .line 335
    nop

    .line 336
    const-string v0, "androidx.credentials.provider.credentialEntry.SLICE_HINT_LAST_USED_TIME_MILLIS"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 333
    move-object/from16 v19, v2

    const/4 v2, 0x0

    .end local v2    # "type":Ljava/lang/String;
    .local v19, "type":Ljava/lang/String;
    invoke-virtual {v1, v9, v10, v2, v0}, Landroid/app/slice/Slice$Builder;->addLong(JLjava/lang/String;Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    goto :goto_3

    .line 332
    .end local v13    # "beginGetCredentialOption":Landroidx/credentials/provider/BeginGetCredentialOption;
    .end local v19    # "type":Ljava/lang/String;
    .restart local v2    # "type":Ljava/lang/String;
    .restart local v10    # "beginGetCredentialOption":Landroidx/credentials/provider/BeginGetCredentialOption;
    :cond_4
    move-object/from16 v19, v2

    move-object v13, v10

    .line 339
    .end local v2    # "type":Ljava/lang/String;
    .end local v10    # "beginGetCredentialOption":Landroidx/credentials/provider/BeginGetCredentialOption;
    .restart local v13    # "beginGetCredentialOption":Landroidx/credentials/provider/BeginGetCredentialOption;
    .restart local v19    # "type":Ljava/lang/String;
    :goto_3
    nop

    .line 340
    nop

    .line 341
    new-instance v0, Landroid/app/slice/Slice$Builder;

    invoke-direct {v0, v1}, Landroid/app/slice/Slice$Builder;-><init>(Landroid/app/slice/Slice$Builder;)V

    .line 342
    const-string v2, "androidx.credentials.provider.credentialEntry.SLICE_HINT_PENDING_INTENT"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/slice/Slice$Builder;->addHints(Ljava/util/List;)Landroid/app/slice/Slice$Builder;

    move-result-object v0

    .line 343
    invoke-virtual {v0}, Landroid/app/slice/Slice$Builder;->build()Landroid/app/slice/Slice;

    move-result-object v0

    .line 344
    nop

    .line 339
    const/4 v2, 0x0

    invoke-virtual {v1, v5, v0, v2}, Landroid/app/slice/Slice$Builder;->addAction(Landroid/app/PendingIntent;Landroid/app/slice/Slice;Ljava/lang/String;)Landroid/app/slice/Slice$Builder;

    .line 346
    invoke-virtual {v1}, Landroid/app/slice/Slice$Builder;->build()Landroid/app/slice/Slice;

    move-result-object v0

    const-string v2, "sliceBuilder.build()"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method
