.class public final Lcn/mhook/analyze/StaticNisUnpacker;
.super Ljava/lang/Object;
.source "StaticNisUnpacker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/analyze/StaticNisUnpacker$Result;,
        Lcn/mhook/analyze/StaticNisUnpacker$UnsupportedException;
    }
.end annotation


# static fields
.field private static final ALIGN4:[I

.field private static final HDR:I = 0x70

.field private static final KNOWN:[I

.field private static final MAX_STRING_UNITS:I = 0x400000

.field private static final PAGE:I = 0x1000


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x12

    .line 48
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcn/mhook/analyze/StaticNisUnpacker;->KNOWN:[I

    const/16 v0, 0xd

    .line 55
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcn/mhook/analyze/StaticNisUnpacker;->ALIGN4:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x1000
        0x1001
        0x1002
        0x1003
        0x2000
        0x2001
        0x2002
        0x2003
        0x2004
        0x2005
        0x2006
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x1000
        0x1001
        0x1002
        0x1003
        0x2001
        0x2006
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static align4(I)I
    .locals 0

    add-int/lit8 p0, p0, 0x3

    and-int/lit8 p0, p0, -0x4

    return p0
.end method

.method private static align4Required(I)Z
    .locals 5

    .line 498
    sget-object v0, Lcn/mhook/analyze/StaticNisUnpacker;->ALIGN4:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    if-ne v4, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private static buildDex([BIII)[B
    .locals 20

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x0

    if-ltz v1, :cond_c

    const/16 v4, 0x1000

    if-le v2, v4, :cond_c

    int-to-long v5, v1

    int-to-long v7, v2

    add-long/2addr v5, v7

    .line 222
    :try_start_0
    array-length v7, v0

    int-to-long v7, v7

    cmp-long v5, v5, v7

    if-lez v5, :cond_0

    goto/16 :goto_6

    :cond_0
    sub-int v5, p3, v1

    const/16 v6, 0x70

    if-lt v5, v6, :cond_b

    add-int/lit8 v7, v5, 0x4

    if-lt v7, v2, :cond_1

    goto/16 :goto_5

    .line 226
    :cond_1
    new-array v8, v2, [B

    const/4 v9, 0x0

    .line 227
    invoke-static {v0, v1, v8, v9, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 229
    invoke-static {v8, v5}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_a

    const/16 v5, 0x40

    if-le v0, v5, :cond_2

    goto/16 :goto_4

    .line 231
    :cond_2
    new-array v11, v0, [I

    .line 232
    new-array v12, v0, [I

    .line 233
    new-array v13, v0, [I

    move v5, v9

    :goto_0
    if-ge v5, v0, :cond_3

    mul-int/lit8 v10, v5, 0xc

    add-int/2addr v10, v7

    .line 236
    invoke-static {v8, v10}, Lcn/mhook/analyze/StaticNisUnpacker;->u16([BI)I

    move-result v14

    aput v14, v11, v5

    add-int/lit8 v14, v10, 0x4

    .line 237
    invoke-static {v8, v14}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result v14

    aput v14, v12, v5

    add-int/lit8 v10, v10, 0x8

    .line 238
    invoke-static {v8, v10}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result v10

    aput v10, v13, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    .line 241
    invoke-static {v11, v12, v0}, Lcn/mhook/analyze/StaticNisUnpacker;->secSize([I[II)I

    move-result v5

    invoke-static {v11, v13, v0}, Lcn/mhook/analyze/StaticNisUnpacker;->secOff([I[II)I

    move-result v7

    const/16 v10, 0x2002

    .line 242
    invoke-static {v11, v12, v10}, Lcn/mhook/analyze/StaticNisUnpacker;->secSize([I[II)I

    move-result v14

    invoke-static {v11, v13, v10}, Lcn/mhook/analyze/StaticNisUnpacker;->secOff([I[II)I

    move-result v10

    const/4 v15, 0x6

    .line 243
    invoke-static {v11, v12, v15}, Lcn/mhook/analyze/StaticNisUnpacker;->secSize([I[II)I

    move-result v17

    invoke-static {v11, v13, v15}, Lcn/mhook/analyze/StaticNisUnpacker;->secOff([I[II)I

    move-result v18

    if-lez v5, :cond_9

    if-lez v10, :cond_9

    if-gtz v14, :cond_4

    goto/16 :goto_3

    :cond_4
    move/from16 p0, v0

    rsub-int v0, v7, 0x1000

    .line 247
    div-int/2addr v0, v1

    invoke-static {v9, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-lez v0, :cond_6

    .line 249
    invoke-static {v8, v2, v10, v14}, Lcn/mhook/analyze/StaticNisUnpacker;->sortedStringOffsets([BIII)[I

    move-result-object v10

    if-nez v10, :cond_5

    return-object v3

    :cond_5
    move/from16 p1, v1

    move v14, v9

    .line 251
    :goto_1
    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ge v14, v1, :cond_7

    mul-int/lit8 v1, v14, 0x4

    add-int/2addr v1, v7

    move-object/from16 v19, v3

    .line 252
    :try_start_1
    aget v3, v10, v14

    invoke-static {v8, v1, v3}, Lcn/mhook/analyze/StaticNisUnpacker;->putU32([BII)V

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v3, v19

    goto :goto_1

    :cond_6
    move/from16 p1, v1

    :cond_7
    move-object/from16 v19, v3

    .line 257
    new-array v10, v6, [B

    const/16 v0, 0x64

    .line 258
    aput-byte v0, v10, v9

    const/16 v0, 0x65

    .line 259
    aput-byte v0, v10, p0

    const/4 v0, 0x2

    const/16 v1, 0x78

    .line 260
    aput-byte v1, v10, v0

    const/4 v0, 0x3

    const/16 v1, 0xa

    .line 261
    aput-byte v1, v10, v0

    const/16 v0, 0x30

    .line 262
    aput-byte v0, v10, p1

    const/4 v0, 0x5

    const/16 v1, 0x33

    .line 263
    aput-byte v1, v10, v0

    const/16 v0, 0x37

    .line 264
    aput-byte v0, v10, v15

    const/4 v0, 0x7

    .line 265
    aput-byte v9, v10, v0

    const/16 v0, 0x20

    .line 266
    invoke-static {v10, v0, v2}, Lcn/mhook/analyze/StaticNisUnpacker;->putU32([BII)V

    const/16 v1, 0x24

    .line 267
    invoke-static {v10, v1, v6}, Lcn/mhook/analyze/StaticNisUnpacker;->putU32([BII)V

    const/16 v1, 0x28

    const v3, 0x12345678

    .line 268
    invoke-static {v10, v1, v3}, Lcn/mhook/analyze/StaticNisUnpacker;->putU32([BII)V

    .line 269
    invoke-static {v11, v13, v4}, Lcn/mhook/analyze/StaticNisUnpacker;->secOff([I[II)I

    move-result v1

    const/16 v3, 0x34

    invoke-static {v10, v3, v1}, Lcn/mhook/analyze/StaticNisUnpacker;->putU32([BII)V

    const/16 v15, 0x38

    const/16 v16, 0x3c

    const/4 v14, 0x1

    .line 270
    invoke-static/range {v10 .. v16}, Lcn/mhook/analyze/StaticNisUnpacker;->putSection([B[I[I[IIII)V

    const/16 v15, 0x40

    const/16 v16, 0x44

    const/4 v14, 0x2

    .line 271
    invoke-static/range {v10 .. v16}, Lcn/mhook/analyze/StaticNisUnpacker;->putSection([B[I[I[IIII)V

    const/16 v15, 0x48

    const/16 v16, 0x4c

    const/4 v14, 0x3

    .line 272
    invoke-static/range {v10 .. v16}, Lcn/mhook/analyze/StaticNisUnpacker;->putSection([B[I[I[IIII)V

    const/16 v15, 0x50

    const/16 v16, 0x54

    const/4 v14, 0x4

    .line 273
    invoke-static/range {v10 .. v16}, Lcn/mhook/analyze/StaticNisUnpacker;->putSection([B[I[I[IIII)V

    const/16 v15, 0x58

    const/16 v16, 0x5c

    const/4 v14, 0x5

    .line 274
    invoke-static/range {v10 .. v16}, Lcn/mhook/analyze/StaticNisUnpacker;->putSection([B[I[I[IIII)V

    const/16 v15, 0x60

    const/16 v16, 0x64

    const/4 v14, 0x6

    .line 275
    invoke-static/range {v10 .. v16}, Lcn/mhook/analyze/StaticNisUnpacker;->putSection([B[I[I[IIII)V

    if-lez v18, :cond_8

    mul-int/lit8 v17, v17, 0x20

    add-int v18, v18, v17

    .line 276
    invoke-static/range {v18 .. v18}, Lcn/mhook/analyze/StaticNisUnpacker;->align4(I)I

    move-result v1

    goto :goto_2

    :cond_8
    move v1, v6

    :goto_2
    const/16 v3, 0x6c

    .line 277
    invoke-static {v10, v3, v1}, Lcn/mhook/analyze/StaticNisUnpacker;->putU32([BII)V

    const/16 v3, 0x68

    sub-int v1, v2, v1

    .line 278
    invoke-static {v10, v3, v1}, Lcn/mhook/analyze/StaticNisUnpacker;->putU32([BII)V

    .line 279
    invoke-static {v10, v9, v8, v9, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 282
    const-string v1, "SHA-1"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    add-int/lit8 v3, v2, -0x20

    invoke-static {v8, v0, v3}, Lcn/mhook/analyze/StaticNisUnpacker;->slice([BII)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    const/16 v1, 0x14

    const/16 v3, 0xc

    .line 283
    invoke-static {v0, v9, v8, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 284
    new-instance v0, Ljava/util/zip/Adler32;

    invoke-direct {v0}, Ljava/util/zip/Adler32;-><init>()V

    add-int/lit8 v1, v2, -0xc

    .line 285
    invoke-virtual {v0, v8, v3, v1}, Ljava/util/zip/Adler32;->update([BII)V

    .line 286
    invoke-virtual {v0}, Ljava/util/zip/Adler32;->getValue()J

    move-result-wide v0

    long-to-int v0, v0

    const/16 v1, 0x8

    invoke-static {v8, v1, v0}, Lcn/mhook/analyze/StaticNisUnpacker;->putU32([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v8

    :cond_9
    :goto_3
    move-object/from16 v19, v3

    return-object v19

    :cond_a
    :goto_4
    move-object/from16 v19, v3

    return-object v19

    :cond_b
    :goto_5
    move-object/from16 v19, v3

    return-object v19

    :catchall_0
    move-object/from16 v19, v3

    :catchall_1
    return-object v19

    :cond_c
    :goto_6
    move-object/from16 v19, v3

    return-object v19
.end method

.method public static buildSandboxZip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/io/File;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 94
    const-string v0, "UTF-8"

    const-string v1, ""

    invoke-static {p1}, Lcn/mhook/analyze/StaticNisUnpacker;->readPayload(Ljava/lang/String;)[B

    move-result-object p1

    if-eqz p3, :cond_0

    .line 95
    const-string v2, "[\u9759\u6001] NIS \u8f7d\u8377 "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u5b57\u8282\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    :cond_0
    invoke-static {p1}, Lcn/mhook/analyze/StaticNisUnpacker;->candidates([B)Ljava/util/List;

    move-result-object v2

    if-eqz p3, :cond_1

    .line 98
    const-string v3, "[\u9759\u6001] \u5019\u9009 dex \u8d77\u70b9 "

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u4e2a\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    :cond_1
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "snis_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 101
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 102
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 103
    new-instance v5, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "sandbox_dump_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 104
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".zip"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 107
    :try_start_0
    new-instance p0, Ljava/util/zip/ZipOutputStream;

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v6}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 108
    :try_start_1
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v6, 0x0

    move v7, v6

    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    .line 109
    aget v9, v8, v6

    const/4 v10, 0x1

    aget v10, v8, v10

    const/4 v11, 0x2

    aget v8, v8, v11

    invoke-static {p1, v9, v10, v8}, Lcn/mhook/analyze/StaticNisUnpacker;->buildDex([BIII)[B

    move-result-object v8

    if-eqz v8, :cond_2

    .line 110
    invoke-static {v8}, Lcn/mhook/analyze/StaticNisUnpacker;->sane([B)Z

    move-result v9

    if-nez v9, :cond_3

    goto :goto_0

    .line 111
    :cond_3
    invoke-static {v7}, Lcn/mhook/analyze/StaticNisUnpacker;->dexName(I)Ljava/lang/String;

    move-result-object v9

    .line 112
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v3, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 113
    new-instance v11, Ljava/io/FileOutputStream;

    invoke-direct {v11, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 114
    :try_start_2
    invoke-virtual {v11, v8}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 115
    :try_start_3
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V

    .line 116
    invoke-interface {v4, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    new-instance v10, Ljava/util/zip/ZipEntry;

    invoke-direct {v10, v9}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v10}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 118
    invoke-virtual {p0, v8}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 119
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    if-eqz p3, :cond_4

    .line 121
    const-string v10, "[\u6c99\u7bb1] dump "

    invoke-virtual {p3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " ("

    .line 122
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    array-length v8, v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ") NIS \u9759\u6001\u91cd\u5efa\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 113
    :try_start_4
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_5
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :cond_5
    if-eqz v7, :cond_c

    const/16 p1, 0xa

    .line 132
    :try_start_6
    invoke-static {v4}, Lcn/mhook/npatch/DexScanner;->findApplicationHierarchy(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    if-eqz p3, :cond_6

    .line 133
    const-string v4, "[\u6c99\u7bb1] Application \u5019\u9009: "

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 135
    :cond_6
    invoke-static {v2, p2}, Lcn/mhook/analyze/StaticNisUnpacker;->pickByPackage(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    if-eqz v4, :cond_7

    .line 136
    :try_start_7
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_8

    :cond_7
    const/4 v6, 0x0

    .line 137
    invoke-static {v2, v6, p2}, Lcn/mhook/npatch/DexScanner;->pickRealApplication(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p2

    goto :goto_2

    :catchall_3
    move-exception p2

    move-object v4, v1

    :goto_2
    if-eqz p3, :cond_8

    .line 140
    :try_start_8
    const-string v2, "[\u6c99\u7bb1] real_app \u89e3\u6790\u5931\u8d25: "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_8
    :goto_3
    if-nez v4, :cond_9

    goto :goto_4

    :cond_9
    move-object v1, v4

    :goto_4
    if-eqz p3, :cond_a

    .line 143
    const-string p2, "[\u6c99\u7bb1] real_app = "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 145
    :cond_a
    new-instance p1, Ljava/util/zip/ZipEntry;

    const-string p2, "real_app.txt"

    invoke-direct {p1, p2}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 146
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 147
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    if-eqz p3, :cond_b

    .line 149
    new-instance p1, Ljava/util/zip/ZipEntry;

    const-string p2, "dump_log.txt"

    invoke-direct {p1, p2}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 150
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 151
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 153
    :cond_b
    :try_start_9
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 155
    invoke-static {v3}, Lcn/mhook/analyze/StaticNisUnpacker;->deleteRecursive(Ljava/io/File;)V

    return-object v5

    .line 127
    :cond_c
    :try_start_a
    new-instance p1, Lcn/mhook/analyze/StaticNisUnpacker$UnsupportedException;

    const-string p2, "NIS \u9759\u6001\u8fd8\u539f\u672a\u4ea7\u51fa\u4efb\u4f55 dex\uff08\u53ef\u80fd\u4e0d\u662f\u6574\u9875\u52a0\u5bc6\u53d8\u4f53\uff09"

    invoke-direct {p1, p2}, Lcn/mhook/analyze/StaticNisUnpacker$UnsupportedException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :catchall_4
    move-exception p1

    .line 107
    :try_start_b
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception p0

    :try_start_c
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    :catchall_6
    move-exception p0

    .line 155
    invoke-static {v3}, Lcn/mhook/analyze/StaticNisUnpacker;->deleteRecursive(Ljava/io/File;)V

    .line 156
    throw p0
.end method

.method private static candidates([B)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation

    .line 166
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 167
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    add-int/lit8 v4, v3, 0x10

    const/16 v5, 0x1000

    const/4 v6, -0x1

    if-ge v4, v1, :cond_9

    .line 169
    invoke-static {p0, v3}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result v4

    const/4 v7, 0x4

    if-lt v4, v7, :cond_8

    const/16 v7, 0x40

    if-le v4, v7, :cond_0

    goto :goto_2

    :cond_0
    int-to-long v7, v3

    const-wide/16 v9, 0x4

    add-long/2addr v7, v9

    int-to-long v9, v4

    const-wide/16 v11, 0xc

    mul-long/2addr v9, v11

    add-long/2addr v7, v9

    int-to-long v9, v1

    cmp-long v7, v7, v9

    if-lez v7, :cond_1

    goto :goto_2

    :cond_1
    move v8, v2

    move v7, v6

    :goto_1
    if-ge v8, v4, :cond_6

    add-int/lit8 v9, v3, 0x4

    mul-int/lit8 v10, v8, 0xc

    add-int/2addr v9, v10

    .line 179
    invoke-static {p0, v9}, Lcn/mhook/analyze/StaticNisUnpacker;->u16([BI)I

    move-result v10

    add-int/lit8 v11, v9, 0x2

    .line 180
    invoke-static {p0, v11}, Lcn/mhook/analyze/StaticNisUnpacker;->u16([BI)I

    move-result v11

    add-int/lit8 v9, v9, 0x8

    .line 181
    invoke-static {p0, v9}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result v9

    if-nez v11, :cond_8

    .line 182
    invoke-static {v10}, Lcn/mhook/analyze/StaticNisUnpacker;->known(I)Z

    move-result v11

    if-nez v11, :cond_2

    goto :goto_2

    :cond_2
    if-nez v8, :cond_3

    if-eqz v10, :cond_3

    goto :goto_2

    :cond_3
    if-ltz v6, :cond_4

    if-ge v9, v6, :cond_4

    goto :goto_2

    :cond_4
    if-ne v10, v5, :cond_5

    move v7, v9

    :cond_5
    add-int/lit8 v8, v8, 0x1

    move v6, v9

    goto :goto_1

    :cond_6
    if-ltz v7, :cond_8

    if-lt v7, v3, :cond_7

    goto :goto_2

    :cond_7
    sub-int v4, v3, v7

    .line 198
    filled-new-array {v4, v3}, [I

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    :goto_2
    add-int/lit8 v3, v3, 0x4

    goto :goto_0

    .line 200
    :cond_9
    new-instance v1, Lcn/mhook/analyze/StaticNisUnpacker$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcn/mhook/analyze/StaticNisUnpacker$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 202
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move v3, v2

    .line 204
    :goto_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_d

    .line 205
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    aget v4, v4, v2

    if-ne v4, v6, :cond_a

    goto :goto_6

    :cond_a
    add-int/lit8 v6, v3, 0x1

    .line 208
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_b

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [I

    aget v6, v6, v2

    goto :goto_4

    :cond_b
    array-length v6, p0

    :goto_4
    sub-int/2addr v6, v4

    if-gt v6, v5, :cond_c

    goto :goto_5

    .line 211
    :cond_c
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [I

    const/4 v8, 0x1

    aget v7, v7, v8

    filled-new-array {v4, v6, v7}, [I

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_5
    move v6, v4

    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_d
    return-object v1
.end method

.method private static compareKeys([B[B)I
    .locals 4

    .line 356
    array-length v0, p0

    array-length v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 358
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    aget-byte v3, p1, v1

    and-int/lit16 v3, v3, 0xff

    if-eq v2, v3, :cond_0

    sub-int/2addr v2, v3

    return v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 361
    :cond_1
    array-length p0, p0

    array-length p1, p1

    sub-int/2addr p0, p1

    return p0
.end method

.method private static deleteRecursive(Ljava/io/File;)V
    .locals 4

    if-eqz p0, :cond_2

    .line 485
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 486
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 487
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcn/mhook/analyze/StaticNisUnpacker;->deleteRecursive(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 489
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_2
    :goto_1
    return-void
.end method

.method private static dexName(I)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 427
    const-string p0, "classes.dex"

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "classes"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".dex"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isNisApk(Ljava/lang/String;)Z
    .locals 3

    .line 65
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 66
    :try_start_1
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    .line 67
    :cond_0
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 68
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/zip/ZipEntry;

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 69
    const-string v2, "libnesec"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "assets/libnesec"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_0

    :cond_1
    const/4 p0, 0x1

    .line 71
    :try_start_2
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    return p0

    :cond_2
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 65
    :try_start_3
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method private static known(I)Z
    .locals 5

    .line 493
    sget-object v0, Lcn/mhook/analyze/StaticNisUnpacker;->KNOWN:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    if-ne v4, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method static synthetic lambda$candidates$0([I)I
    .locals 1

    const/4 v0, 0x0

    .line 200
    aget p0, p0, v0

    return p0
.end method

.method static synthetic lambda$sortedStringOffsets$1([[BLjava/lang/Integer;Ljava/lang/Integer;)I
    .locals 0

    .line 322
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget-object p1, p0, p1

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    aget-object p0, p0, p2

    invoke-static {p1, p0}, Lcn/mhook/analyze/StaticNisUnpacker;->compareKeys([B[B)I

    move-result p0

    return p0
.end method

.method private static mutf8Key([BII)[B
    .locals 6

    sub-int v0, p2, p1

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x2

    .line 330
    new-array v0, v0, [B

    const/4 v1, 0x0

    :goto_0
    if-ge p1, p2, :cond_3

    .line 334
    aget-byte v2, p0, p1

    and-int/lit16 v3, v2, 0xff

    const/16 v4, 0x80

    if-ge v3, v4, :cond_1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_1
    and-int/lit16 v4, v2, 0xe0

    const/16 v5, 0xc0

    if-ne v4, v5, :cond_2

    and-int/lit8 v2, v2, 0x1f

    shl-int/lit8 v2, v2, 0x6

    add-int/lit8 v3, p1, 0x1

    .line 340
    aget-byte v3, p0, v3

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v3, v2

    add-int/lit8 p1, p1, 0x2

    goto :goto_1

    :cond_2
    and-int/lit16 v4, v2, 0xf0

    const/16 v5, 0xe0

    if-ne v4, v5, :cond_0

    and-int/lit8 v2, v2, 0xf

    shl-int/lit8 v2, v2, 0xc

    add-int/lit8 v3, p1, 0x1

    .line 343
    aget-byte v3, p0, v3

    and-int/lit8 v3, v3, 0x3f

    shl-int/lit8 v3, v3, 0x6

    or-int/2addr v2, v3

    add-int/lit8 v3, p1, 0x2

    aget-byte v3, p0, v3

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v3, v2

    add-int/lit8 p1, p1, 0x3

    :goto_1
    add-int/lit8 v2, v1, 0x1

    shr-int/lit8 v4, v3, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    .line 349
    aput-byte v4, v0, v1

    add-int/lit8 v1, v1, 0x2

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    .line 350
    aput-byte v3, v0, v2

    goto :goto_0

    .line 352
    :cond_3
    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    return-object p0
.end method

.method private static normalizeClass(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 458
    const-string v0, "L"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 459
    :cond_0
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    const/16 v0, 0x2f

    const/16 v1, 0x2e

    .line 460
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static pickByPackage(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_b

    .line 435
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 436
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 437
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 438
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 439
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 440
    array-length v5, v3

    if-eqz v5, :cond_1

    aget-object v4, v3, v4

    if-nez v4, :cond_2

    goto :goto_0

    .line 441
    :cond_2
    invoke-static {v4}, Lcn/mhook/analyze/StaticNisUnpacker;->normalizeClass(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 442
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 443
    invoke-virtual {v5, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "application"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_0

    .line 444
    :cond_3
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 445
    array-length v4, v3

    const/4 v5, 0x1

    if-le v4, v5, :cond_1

    aget-object v3, v3, v5

    if-eqz v3, :cond_1

    invoke-static {v3}, Lcn/mhook/analyze/StaticNisUnpacker;->normalizeClass(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 447
    :cond_4
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    return-object v0

    .line 449
    :cond_5
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 450
    invoke-interface {v2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    goto :goto_1

    :cond_7
    if-eqz v0, :cond_8

    .line 451
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v3, v5, :cond_6

    :cond_8
    move-object v0, p1

    goto :goto_1

    :cond_9
    if-eqz v0, :cond_a

    return-object v0

    .line 453
    :cond_a
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_b
    :goto_2
    return-object v0
.end method

.method private static putSection([B[I[I[IIII)V
    .locals 2

    const/4 v0, 0x0

    .line 475
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 476
    aget v1, p1, v0

    if-ne v1, p4, :cond_0

    .line 477
    aget p1, p2, v0

    invoke-static {p0, p5, p1}, Lcn/mhook/analyze/StaticNisUnpacker;->putU32([BII)V

    .line 478
    aget p1, p3, v0

    invoke-static {p0, p6, p1}, Lcn/mhook/analyze/StaticNisUnpacker;->putU32([BII)V

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static putU32([BII)V
    .locals 2

    int-to-byte v0, p2

    .line 528
    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    .line 529
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    ushr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    .line 530
    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    ushr-int/lit8 p2, p2, 0x18

    int-to-byte p2, p2

    .line 531
    aput-byte p2, p0, p1

    return-void
.end method

.method private static readPayload(Ljava/lang/String;)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 401
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 403
    :try_start_0
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    const/4 v1, 0x0

    .line 404
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 405
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/zip/ZipEntry;

    .line 406
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".dex"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    .line 407
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_0

    :cond_2
    move-object v1, v2

    goto :goto_0

    :cond_3
    if-eqz v1, :cond_a

    .line 410
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-lez p0, :cond_9

    const-wide/32 v4, 0x25800000

    cmp-long p0, v2, v4

    if-gtz p0, :cond_9

    long-to-int p0, v2

    .line 412
    new-array v2, p0, [B

    .line 413
    invoke-virtual {v0, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v3, 0x0

    :goto_1
    if-ge v3, p0, :cond_5

    sub-int v4, p0, v3

    .line 416
    :try_start_1
    invoke-virtual {v1, v2, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-gtz v4, :cond_4

    goto :goto_2

    :cond_4
    add-int/2addr v3, v4

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_3

    :cond_5
    :goto_2
    if-ne v3, p0, :cond_7

    if-eqz v1, :cond_6

    .line 421
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 423
    :cond_6
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    return-object v2

    .line 420
    :cond_7
    :try_start_3
    new-instance p0, Lcn/mhook/analyze/StaticNisUnpacker$UnsupportedException;

    const-string v2, "dex \u8bfb\u53d6\u4e0d\u5b8c\u6574"

    invoke-direct {p0, v2}, Lcn/mhook/analyze/StaticNisUnpacker$UnsupportedException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_3
    if-eqz v1, :cond_8

    .line 413
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v1

    :try_start_5
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_4
    throw p0

    .line 411
    :cond_9
    new-instance p0, Lcn/mhook/analyze/StaticNisUnpacker$UnsupportedException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dex \u5c3a\u5bf8\u5f02\u5e38: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcn/mhook/analyze/StaticNisUnpacker$UnsupportedException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 409
    :cond_a
    new-instance p0, Lcn/mhook/analyze/StaticNisUnpacker$UnsupportedException;

    const-string v1, "APK \u5185\u6ca1\u6709 dex"

    invoke-direct {p0, v1}, Lcn/mhook/analyze/StaticNisUnpacker$UnsupportedException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception p0

    .line 401
    :try_start_6
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p0
.end method

.method private static sane([B)Z
    .locals 11

    const/4 v0, 0x0

    .line 367
    :try_start_0
    array-length v1, p0

    const/16 v2, 0x20

    .line 368
    invoke-static {p0, v2}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result v2

    if-eq v2, v1, :cond_0

    return v0

    :cond_0
    const/16 v2, 0x34

    .line 369
    invoke-static {p0, v2}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result v2

    const/16 v3, 0x70

    if-lt v2, v3, :cond_c

    add-int/lit8 v3, v1, -0x4

    if-lt v2, v3, :cond_1

    goto/16 :goto_3

    .line 371
    :cond_1
    invoke-static {p0, v2}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result v3

    const/4 v4, 0x4

    if-lt v3, v4, :cond_c

    const/16 v5, 0x40

    if-gt v3, v5, :cond_c

    add-int/2addr v2, v4

    mul-int/lit8 v4, v3, 0xc

    add-int/2addr v4, v2

    if-le v4, v1, :cond_2

    goto/16 :goto_3

    :cond_2
    const/16 v4, 0x6c

    .line 373
    invoke-static {p0, v4}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result v4

    move v5, v0

    :goto_0
    if-ge v5, v3, :cond_6

    mul-int/lit8 v6, v5, 0xc

    add-int/2addr v6, v2

    .line 376
    invoke-static {p0, v6}, Lcn/mhook/analyze/StaticNisUnpacker;->u16([BI)I

    move-result v7

    add-int/lit8 v6, v6, 0x8

    .line 377
    invoke-static {p0, v6}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result v6

    .line 378
    invoke-static {v7}, Lcn/mhook/analyze/StaticNisUnpacker;->known(I)Z

    move-result v8

    if-eqz v8, :cond_5

    if-ltz v6, :cond_5

    if-le v6, v1, :cond_3

    goto :goto_1

    .line 379
    :cond_3
    invoke-static {v7}, Lcn/mhook/analyze/StaticNisUnpacker;->align4Required(I)Z

    move-result v7

    if-eqz v7, :cond_4

    and-int/lit8 v6, v6, 0x3

    if-eqz v6, :cond_4

    return v0

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_5
    :goto_1
    return v0

    :cond_6
    const/16 v2, 0x60

    .line 381
    invoke-static {p0, v2}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result v2

    const/16 v3, 0x64

    invoke-static {p0, v3}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result v3

    if-lez v2, :cond_c

    if-lez v3, :cond_c

    int-to-long v5, v3

    int-to-long v7, v2

    const-wide/16 v9, 0x20

    mul-long/2addr v7, v9

    add-long/2addr v5, v7

    int-to-long v7, v1

    cmp-long v5, v5, v7

    if-lez v5, :cond_7

    goto :goto_3

    .line 383
    :cond_7
    div-int/lit8 v5, v2, 0x40

    const/4 v6, 0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    move v9, v0

    :goto_2
    if-ge v9, v2, :cond_a

    mul-int/lit8 v10, v9, 0x20

    add-int/2addr v10, v3

    add-int/lit8 v10, v10, 0x18

    .line 385
    invoke-static {p0, v10}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result v10

    if-eqz v10, :cond_9

    if-lt v10, v4, :cond_8

    if-lt v10, v1, :cond_9

    :cond_8
    return v0

    :cond_9
    add-int/2addr v9, v5

    goto :goto_2

    :cond_a
    const/16 v1, 0x38

    .line 388
    invoke-static {p0, v1}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result v1

    const/16 v2, 0x3c

    invoke-static {p0, v2}, Lcn/mhook/analyze/StaticNisUnpacker;->u32([BI)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v1, :cond_c

    int-to-long v2, p0

    int-to-long v4, v1

    const-wide/16 v9, 0x4

    mul-long/2addr v4, v9

    add-long/2addr v2, v4

    cmp-long p0, v2, v7

    if-lez p0, :cond_b

    goto :goto_3

    :cond_b
    return v6

    :catchall_0
    :cond_c
    :goto_3
    return v0
.end method

.method private static secOff([I[II)I
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    .line 469
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget v2, p0, v1

    if-ne v2, p2, :cond_0

    aget p0, p1, v1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private static secSize([I[II)I
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    .line 464
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget v2, p0, v1

    if-ne v2, p2, :cond_0

    aget p0, p1, v1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private static slice([BII)[B
    .locals 2

    .line 535
    new-array v0, p2, [B

    const/4 v1, 0x0

    .line 536
    invoke-static {p0, p1, v0, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private static sortedStringOffsets([BIII)[I
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    .line 295
    new-array v3, v2, [I

    .line 296
    new-array v4, v2, [[B

    const/4 v5, 0x0

    move/from16 v6, p2

    move v7, v5

    :goto_0
    add-int/lit8 v8, v1, -0x1

    const/4 v9, 0x0

    if-ge v6, v8, :cond_8

    if-ge v7, v2, :cond_8

    .line 300
    invoke-static {v0, v6, v1}, Lcn/mhook/analyze/StaticNisUnpacker;->uleb([BII)[I

    move-result-object v8

    if-nez v8, :cond_0

    return-object v9

    .line 302
    :cond_0
    aget v10, v8, v5

    const/4 v11, 0x1

    .line 303
    aget v8, v8, v11

    if-ltz v10, :cond_7

    const/high16 v12, 0x400000

    if-le v10, v12, :cond_1

    goto :goto_3

    :cond_1
    move v12, v5

    move v13, v8

    :goto_1
    if-ge v12, v10, :cond_5

    if-ge v13, v1, :cond_5

    .line 308
    aget-byte v14, v0, v13

    and-int/lit16 v15, v14, 0xff

    const/16 v5, 0x80

    if-ge v15, v5, :cond_3

    :cond_2
    move v5, v11

    goto :goto_2

    :cond_3
    and-int/lit16 v5, v14, 0xe0

    const/16 v15, 0xc0

    if-ne v5, v15, :cond_4

    const/4 v5, 0x2

    goto :goto_2

    :cond_4
    and-int/lit16 v5, v14, 0xf0

    const/16 v14, 0xe0

    if-ne v5, v14, :cond_2

    const/4 v5, 0x3

    :goto_2
    add-int/2addr v13, v5

    add-int/lit8 v12, v12, 0x1

    const/4 v5, 0x0

    goto :goto_1

    :cond_5
    if-ge v13, v1, :cond_7

    .line 312
    aget-byte v5, v0, v13

    if-eqz v5, :cond_6

    goto :goto_3

    .line 313
    :cond_6
    aput v6, v3, v7

    .line 314
    invoke-static {v0, v8, v13}, Lcn/mhook/analyze/StaticNisUnpacker;->mutf8Key([BII)[B

    move-result-object v5

    aput-object v5, v4, v7

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v6, v13, 0x1

    const/4 v5, 0x0

    goto :goto_0

    :cond_7
    :goto_3
    return-object v9

    :cond_8
    if-eq v7, v2, :cond_9

    return-object v9

    .line 320
    :cond_9
    new-array v0, v7, [Ljava/lang/Integer;

    const/4 v1, 0x0

    :goto_4
    if-ge v1, v7, :cond_a

    .line 321
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 322
    :cond_a
    new-instance v1, Lcn/mhook/analyze/StaticNisUnpacker$$ExternalSyntheticLambda1;

    invoke-direct {v1, v4}, Lcn/mhook/analyze/StaticNisUnpacker$$ExternalSyntheticLambda1;-><init>([[B)V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 323
    new-array v1, v7, [I

    const/4 v5, 0x0

    :goto_5
    if-ge v5, v7, :cond_b

    .line 324
    aget-object v2, v0, v5

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget v2, v3, v2

    aput v2, v1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_b
    return-object v1
.end method

.method private static u16([BI)I
    .locals 1

    .line 519
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32([BI)I
    .locals 2

    .line 523
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static uleb([BII)[I
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x0

    if-lt p1, p2, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v3, p1, 0x1

    .line 510
    aget-byte p1, p0, p1

    and-int/lit8 v4, p1, 0x7f

    shl-int/2addr v4, v1

    or-int/2addr v0, v4

    and-int/lit16 p1, p1, 0x80

    if-nez p1, :cond_1

    .line 512
    filled-new-array {v0, v3}, [I

    move-result-object p0

    return-object p0

    :cond_1
    add-int/lit8 v1, v1, 0x7

    const/16 p1, 0x1c

    if-le v1, p1, :cond_2

    return-object v2

    :cond_2
    move p1, v3

    goto :goto_0
.end method

.method public static unpack(Ljava/lang/String;)Lcn/mhook/analyze/StaticNisUnpacker$Result;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 77
    invoke-static {p0}, Lcn/mhook/analyze/StaticNisUnpacker;->readPayload(Ljava/lang/String;)[B

    move-result-object p0

    .line 78
    new-instance v0, Lcn/mhook/analyze/StaticNisUnpacker$Result;

    invoke-direct {v0}, Lcn/mhook/analyze/StaticNisUnpacker$Result;-><init>()V

    .line 80
    invoke-static {p0}, Lcn/mhook/analyze/StaticNisUnpacker;->candidates([B)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 81
    aget v5, v4, v2

    const/4 v6, 0x1

    aget v6, v4, v6

    const/4 v7, 0x2

    aget v4, v4, v7

    invoke-static {p0, v5, v6, v4}, Lcn/mhook/analyze/StaticNisUnpacker;->buildDex([BIII)[B

    move-result-object v4

    if-eqz v4, :cond_0

    .line 82
    invoke-static {v4}, Lcn/mhook/analyze/StaticNisUnpacker;->sane([B)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 83
    :cond_1
    iget-object v5, v0, Lcn/mhook/analyze/StaticNisUnpacker$Result;->names:Ljava/util/List;

    add-int/lit8 v6, v3, 0x1

    invoke-static {v3}, Lcn/mhook/analyze/StaticNisUnpacker;->dexName(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 84
    iget-object v3, v0, Lcn/mhook/analyze/StaticNisUnpacker$Result;->dexes:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    iget-object v3, v0, Lcn/mhook/analyze/StaticNisUnpacker$Result;->modes:Ljava/util/List;

    const-string v4, "NIS \u9759\u6001\u91cd\u5efa"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v3, v6

    goto :goto_0

    .line 87
    :cond_2
    iget-object p0, v0, Lcn/mhook/analyze/StaticNisUnpacker$Result;->dexes:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    return-object v0

    :cond_3
    new-instance p0, Lcn/mhook/analyze/StaticNisUnpacker$UnsupportedException;

    const-string/jumbo v0, "\u672a\u627e\u5230\u53ef\u91cd\u5efa\u7684 NIS dex"

    invoke-direct {p0, v0}, Lcn/mhook/analyze/StaticNisUnpacker$UnsupportedException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
