.class final Lcom/cloverchat/app/VoicePeaks;
.super Ljava/lang/Object;
.source "VoicePeaks.java"


# static fields
.field static final BARS:I = 0x2c

.field private static final FLOOR:I = 0x8

.field private static final TAG:Ljava/lang/String; = "CloverChat"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static compute(Ljava/io/File;)[I
    .locals 19

    const-string v1, "CloverChat"

    const/4 v2, 0x0

    if-eqz p0, :cond_17

    .line 31
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    goto/16 :goto_c

    .line 32
    :cond_0
    new-instance v3, Landroid/media/MediaExtractor;

    invoke-direct {v3}, Landroid/media/MediaExtractor;-><init>()V

    const/4 v4, 0x0

    .line 35
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 38
    :goto_0
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    const-string v6, "mime"

    if-lt v0, v5, :cond_1

    const/4 v0, -0x1

    move-object v5, v4

    goto :goto_1

    .line 39
    :cond_1
    :try_start_1
    invoke-virtual {v3, v0}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v5

    .line 40
    invoke-virtual {v5, v6}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_14

    const-string v8, "audio/"

    .line 41
    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_14

    :goto_1
    if-ltz v0, :cond_13

    if-nez v5, :cond_2

    goto/16 :goto_a

    .line 48
    :cond_2
    invoke-virtual {v3, v0}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 49
    invoke-virtual {v5, v6}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 50
    :try_start_2
    invoke-virtual {v13, v5, v4, v4, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 51
    invoke-virtual {v13}, Landroid/media/MediaCodec;->start()V

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 55
    new-instance v4, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v4}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 57
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x3a98

    add-long v14, v5, v7

    const/4 v5, 0x0

    const/4 v12, 0x0

    :goto_2
    if-nez v5, :cond_9

    .line 58
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    cmp-long v8, v6, v14

    if-ltz v8, :cond_3

    goto/16 :goto_7

    :cond_3
    const-wide/16 v10, 0x2710

    .line 59
    invoke-virtual {v13, v10, v11}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v7

    if-ltz v7, :cond_5

    .line 61
    invoke-virtual {v13, v7}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 62
    invoke-virtual {v3, v6, v2}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v9

    if-gez v9, :cond_4

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x4

    move-object v6, v13

    move-wide/from16 v10, v16

    move v2, v12

    move/from16 v12, v18

    .line 64
    invoke-virtual/range {v6 .. v12}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    :goto_3
    const-wide/16 v6, 0x2710

    goto :goto_4

    :cond_4
    move v2, v12

    const/4 v8, 0x0

    .line 66
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v10

    const/4 v12, 0x0

    move-object v6, v13

    invoke-virtual/range {v6 .. v12}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 67
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->advance()Z

    goto :goto_3

    :cond_5
    move v2, v12

    move-wide v6, v10

    .line 70
    :goto_4
    invoke-virtual {v13, v4, v6, v7}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v6

    if-ltz v6, :cond_7

    .line 72
    invoke-virtual {v13, v6}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    if-eqz v7, :cond_6

    .line 73
    iget v8, v4, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v8, :cond_6

    .line 74
    iget v8, v4, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v8

    check-cast v8, Ljava/nio/ByteBuffer;

    .line 75
    iget v8, v4, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v9, v4, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v8, v9

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    move-result-object v8

    check-cast v8, Ljava/nio/ByteBuffer;

    .line 76
    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v7

    .line 77
    invoke-virtual {v7}, Ljava/nio/ShortBuffer;->remaining()I

    move-result v8

    new-array v9, v8, [S

    .line 78
    invoke-virtual {v7, v9}, Ljava/nio/ShortBuffer;->get([S)Ljava/nio/ShortBuffer;

    if-lez v8, :cond_6

    .line 80
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int v12, v2, v8

    goto :goto_5

    :cond_6
    move v12, v2

    :goto_5
    const/4 v2, 0x0

    .line 84
    invoke-virtual {v13, v6, v2}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 85
    iget v2, v4, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_8

    const/4 v5, 0x1

    goto :goto_6

    :cond_7
    move v12, v2

    :cond_8
    :goto_6
    const/4 v2, 0x0

    goto/16 :goto_2

    :cond_9
    :goto_7
    move v2, v12

    if-nez v2, :cond_b

    const-string v0, "peak decode: no samples"

    .line 91
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    new-array v0, v2, [I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    if-eqz v13, :cond_a

    .line 119
    :try_start_3
    invoke-virtual {v13}, Landroid/media/MediaCodec;->stop()V

    invoke-virtual {v13}, Landroid/media/MediaCodec;->release()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 120
    :catchall_0
    :cond_a
    :try_start_4
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    return-object v0

    .line 94
    :cond_b
    :try_start_5
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "peak decode: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " samples"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v4, 0x2c

    new-array v5, v4, [I

    .line 97
    div-int/lit8 v12, v2, 0x2c

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 100
    :goto_8
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-lt v6, v10, :cond_e

    if-ge v7, v4, :cond_c

    .line 113
    aput v8, v5, v7

    .line 114
    :cond_c
    invoke-static {v5}, Lcom/cloverchat/app/VoicePeaks;->normalise([I)[I

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    if-eqz v13, :cond_d

    .line 119
    :try_start_6
    invoke-virtual {v13}, Landroid/media/MediaCodec;->stop()V

    invoke-virtual {v13}, Landroid/media/MediaCodec;->release()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 120
    :catchall_2
    :cond_d
    :try_start_7
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    return-object v0

    .line 101
    :cond_e
    :try_start_8
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [S

    const/4 v11, 0x0

    .line 102
    :goto_9
    array-length v14, v10

    if-lt v11, v14, :cond_f

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 103
    :cond_f
    aget-short v14, v10, v11

    if-gez v14, :cond_10

    neg-int v14, v14

    :cond_10
    if-le v14, v8, :cond_11

    move v8, v14

    :cond_11
    add-int/lit8 v9, v9, 0x1

    if-lt v9, v12, :cond_12

    const/16 v14, 0x2b

    if-ge v7, v14, :cond_12

    add-int/lit8 v12, v7, 0x1

    .line 107
    aput v8, v5, v7

    int-to-long v7, v2

    add-int/lit8 v14, v12, 0x1

    int-to-long v14, v14

    mul-long v7, v7, v14

    const-wide/16 v14, 0x2c

    .line 109
    div-long/2addr v7, v14
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    long-to-int v8, v7

    move v7, v12

    move v12, v8

    const/4 v8, 0x0

    :cond_12
    add-int/lit8 v11, v11, 0x1

    goto :goto_9

    :catchall_4
    move-exception v0

    move-object v4, v13

    goto :goto_b

    :cond_13
    :goto_a
    :try_start_9
    new-array v0, v2, [I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 120
    :try_start_a
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    :catchall_5
    return-object v0

    :cond_14
    add-int/lit8 v0, v0, 0x1

    const/4 v2, 0x0

    goto/16 :goto_0

    :catchall_6
    move-exception v0

    .line 116
    :goto_b
    :try_start_b
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "peak decode failed: "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    new-array v0, v1, [I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    if-eqz v4, :cond_15

    .line 119
    :try_start_c
    invoke-virtual {v4}, Landroid/media/MediaCodec;->stop()V

    invoke-virtual {v4}, Landroid/media/MediaCodec;->release()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    .line 120
    :catchall_7
    :cond_15
    :try_start_d
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    :catchall_8
    return-object v0

    :catchall_9
    move-exception v0

    if-eqz v4, :cond_16

    .line 119
    :try_start_e
    invoke-virtual {v4}, Landroid/media/MediaCodec;->stop()V

    invoke-virtual {v4}, Landroid/media/MediaCodec;->release()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_a

    .line 120
    :catchall_a
    :cond_16
    :try_start_f
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_b

    .line 121
    :catchall_b
    throw v0

    :cond_17
    :goto_c
    const/4 v1, 0x0

    new-array v0, v1, [I

    return-object v0
.end method

.method private static normalise([I)[I
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 126
    :goto_0
    array-length v3, p0

    if-lt v1, v3, :cond_3

    .line 127
    array-length v1, p0

    new-array v3, v1, [I

    const/16 v4, 0x8

    if-gtz v2, :cond_1

    :goto_1
    if-lt v0, v1, :cond_0

    return-object v3

    .line 129
    :cond_0
    aput v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 132
    :cond_1
    :goto_2
    array-length v1, p0

    if-lt v0, v1, :cond_2

    return-object v3

    .line 133
    :cond_2
    aget v1, p0, v0

    int-to-double v5, v1

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double v5, v5, v7

    int-to-double v7, v2

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v1, v5

    const/16 v5, 0x64

    .line 134
    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aput v1, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 126
    :cond_3
    aget v3, p0, v1

    if-le v3, v2, :cond_4

    move v2, v3

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method static toWave([I)Ljava/lang/String;
    .locals 3

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 141
    :goto_0
    array-length v2, p0

    if-lt v1, v2, :cond_0

    .line 145
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    if-lez v1, :cond_1

    const/16 v2, 0x2c

    .line 142
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 143
    :cond_1
    aget v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method
