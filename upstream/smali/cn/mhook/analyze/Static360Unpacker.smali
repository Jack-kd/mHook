.class public final Lcn/mhook/analyze/Static360Unpacker;
.super Ljava/lang/Object;
.source "Static360Unpacker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/analyze/Static360Unpacker$Result;,
        Lcn/mhook/analyze/Static360Unpacker$UnsupportedException;
    }
.end annotation


# static fields
.field private static final CONFIG_MASKS:[I

.field private static final RC4_VARIANTS:[[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0xc6

    const/16 v1, 0x52

    .line 312
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcn/mhook/analyze/Static360Unpacker;->CONFIG_MASKS:[I

    const/4 v0, 0x3

    const/4 v1, 0x5

    const/4 v2, 0x2

    const/4 v3, 0x1

    .line 415
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    const/4 v1, 0x0

    filled-new-array {v3, v1, v1, v1}, [I

    move-result-object v1

    filled-new-array {v0, v1}, [[I

    move-result-object v0

    sput-object v0, Lcn/mhook/analyze/Static360Unpacker;->RC4_VARIANTS:[[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static align4(I)I
    .locals 0

    add-int/lit8 p0, p0, 0x3

    and-int/lit8 p0, p0, -0x4

    return p0
.end method

.method public static buildSandboxZip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/io/File;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 221
    const-string v0, "UTF-8"

    const-string v1, ""

    invoke-static {p1}, Lcn/mhook/analyze/Static360Unpacker;->unpack(Ljava/lang/String;)Lcn/mhook/analyze/Static360Unpacker$Result;

    move-result-object p1

    const/4 v2, 0x0

    const/16 v3, 0xa

    if-eqz p3, :cond_0

    move v4, v2

    .line 223
    :goto_0
    iget-object v5, p1, Lcn/mhook/analyze/Static360Unpacker$Result;->dexes:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 224
    const-string v5, "[\u6c99\u7bb1] dump "

    invoke-virtual {p3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p1, Lcn/mhook/analyze/Static360Unpacker$Result;->names:Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ("

    .line 225
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p1, Lcn/mhook/analyze/Static360Unpacker$Result;->dexes:Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    array-length v6, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ") "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p1, Lcn/mhook/analyze/Static360Unpacker$Result;->modes:Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 231
    :cond_0
    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "s360_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 232
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 234
    :try_start_0
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move v6, v2

    .line 235
    :goto_1
    iget-object v7, p1, Lcn/mhook/analyze/Static360Unpacker$Result;->dexes:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_1

    .line 236
    new-instance v7, Ljava/io/File;

    iget-object v8, p1, Lcn/mhook/analyze/Static360Unpacker$Result;->names:Ljava/util/List;

    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-direct {v7, v4, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 237
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 238
    :try_start_1
    iget-object v9, p1, Lcn/mhook/analyze/Static360Unpacker$Result;->dexes:Ljava/util/List;

    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    invoke-virtual {v8, v9}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 239
    :try_start_2
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 240
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 237
    :try_start_3
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 243
    :cond_1
    :try_start_5
    invoke-static {v5}, Lcn/mhook/npatch/DexScanner;->findApplicationHierarchy(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    if-eqz p3, :cond_2

    .line 245
    const-string v6, "[\u6c99\u7bb1] Application \u5019\u9009: "

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    const/4 v6, 0x0

    .line 247
    invoke-static {v5, v6, p2}, Lcn/mhook/npatch/DexScanner;->pickRealApplication(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v5

    if-eqz p3, :cond_3

    .line 249
    :try_start_6
    const-string v6, "[\u6c99\u7bb1] real_app \u89e3\u6790\u5931\u8d25: "

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    :cond_3
    move-object v5, v1

    .line 252
    :goto_3
    invoke-static {v4}, Lcn/mhook/analyze/Static360Unpacker;->deleteRecursive(Ljava/io/File;)V

    if-eqz v5, :cond_5

    .line 254
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_4

    :cond_4
    move-object v1, v5

    :cond_5
    :goto_4
    if-eqz p3, :cond_6

    .line 258
    const-string v4, "[\u6c99\u7bb1] real_app = "

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 260
    :cond_6
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "sandbox_dump_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v4, "_"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 261
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {p2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v4, ".zip"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v3, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 262
    new-instance p0, Ljava/util/zip/ZipOutputStream;

    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p0, p2}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 263
    :goto_5
    :try_start_7
    iget-object p2, p1, Lcn/mhook/analyze/Static360Unpacker$Result;->dexes:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge v2, p2, :cond_7

    .line 264
    new-instance p2, Ljava/util/zip/ZipEntry;

    iget-object v4, p1, Lcn/mhook/analyze/Static360Unpacker$Result;->names:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-direct {p2, v4}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 265
    iget-object p2, p1, Lcn/mhook/analyze/Static360Unpacker$Result;->dexes:Ljava/util/List;

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    invoke-virtual {p0, p2}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 266
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 268
    :cond_7
    new-instance p1, Ljava/util/zip/ZipEntry;

    const-string p2, "real_app.txt"

    invoke-direct {p1, p2}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 269
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 270
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    if-eqz p3, :cond_8

    .line 272
    new-instance p1, Ljava/util/zip/ZipEntry;

    const-string p2, "dump_log.txt"

    invoke-direct {p1, p2}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 273
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 274
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 276
    :cond_8
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->close()V

    return-object v3

    :catchall_3
    move-exception p1

    .line 262
    :try_start_8
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw p1

    :catchall_5
    move-exception p0

    .line 252
    invoke-static {v4}, Lcn/mhook/analyze/Static360Unpacker;->deleteRecursive(Ljava/io/File;)V

    .line 253
    throw p0
.end method

.method private static concat([B[B)[B
    .locals 3

    .line 547
    array-length v0, p0

    array-length v1, p1

    add-int/2addr v0, v1

    new-array v0, v0, [B

    .line 548
    array-length v1, p0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 549
    array-length p0, p0

    array-length v1, p1

    invoke-static {p1, v2, v0, p0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private static decodeLzmaEnvelope([B)[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 464
    aget-byte v5, p0, v0

    const/4 v0, 0x1

    .line 465
    invoke-static {p0, v0}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v6

    const/4 v0, 0x5

    .line 466
    invoke-static {p0, v0}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long v3, v0, v2

    .line 467
    array-length v0, p0

    const/16 v1, 0xd

    sub-int/2addr v0, v1

    invoke-static {p0, v1, v0}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object p0

    .line 468
    new-instance v1, Lorg/tukaani/xz/LZMAInputStream;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct/range {v1 .. v6}, Lorg/tukaani/xz/LZMAInputStream;-><init>(Ljava/io/InputStream;JBI)V

    .line 469
    :try_start_0
    invoke-static {v1}, Lcn/mhook/analyze/Static360Unpacker;->readAll(Ljava/io/InputStream;)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 470
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    return-object p0

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 468
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method private static decryptStringSpan([B[BIIII)[B
    .locals 9

    const/16 v0, 0x38

    .line 494
    invoke-static {p0, v0}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v0

    const/16 v1, 0x3c

    .line 495
    invoke-static {p0, v1}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v1

    const/4 v2, 0x2

    if-ge v0, v2, :cond_0

    goto :goto_0

    .line 497
    :cond_0
    invoke-static {p0, v1}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v2

    add-int/lit8 v0, v0, -0x1

    mul-int/lit8 v0, v0, 0x4

    add-int/2addr v1, v0

    .line 498
    invoke-static {p0, v1}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v0

    if-lt v0, v2, :cond_2

    if-ltz v2, :cond_2

    .line 499
    array-length v1, p0

    if-le v0, v1, :cond_1

    goto :goto_0

    :cond_1
    sub-int v1, v0, v2

    .line 500
    invoke-static {p0, v2, v1}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object v3

    move-object v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    move v8, p5

    invoke-static/range {v3 .. v8}, Lcn/mhook/analyze/Static360Unpacker;->rc4Prga([B[BIIII)[B

    move-result-object p1

    const/4 p2, 0x0

    .line 501
    invoke-static {p0, p2, v2}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object p2

    invoke-static {p2, p1}, Lcn/mhook/analyze/Static360Unpacker;->concat([B[B)[B

    move-result-object p1

    array-length p2, p0

    sub-int/2addr p2, v0

    invoke-static {p0, v0, p2}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object p0

    invoke-static {p1, p0}, Lcn/mhook/analyze/Static360Unpacker;->concat([B[B)[B

    move-result-object p0

    :cond_2
    :goto_0
    return-object p0
.end method

.method private static deleteRecursive(Ljava/io/File;)V
    .locals 4

    if-eqz p0, :cond_2

    .line 281
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 282
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 283
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcn/mhook/analyze/Static360Unpacker;->deleteRecursive(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 285
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_2
    :goto_1
    return-void
.end method

.method private static hex([BI)Ljava/lang/String;
    .locals 4

    .line 522
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 523
    :goto_0
    array-length v2, p0

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 524
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%02x"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 526
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static is360Apk(Ljava/lang/String;)Z
    .locals 4

    .line 43
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 44
    :try_start_1
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    .line 45
    :cond_0
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 46
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/zip/ZipEntry;

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x2f

    .line 47
    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 48
    const-string v2, "libjiagu"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "libjgdtc"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_0

    .line 52
    :cond_1
    :try_start_2
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    return v3

    :cond_2
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 43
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

.method private static isLzmaEnvelope([B)Z
    .locals 9

    .line 448
    array-length v0, p0

    const/4 v1, 0x0

    const/16 v2, 0xd

    if-ge v0, v2, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x5

    .line 449
    invoke-static {p0, v0}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v0

    int-to-long v3, v0

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    const/16 v0, 0x9

    .line 450
    invoke-static {p0, v0}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v0

    int-to-long v7, v0

    and-long/2addr v5, v7

    .line 451
    aget-byte v0, p0, v1

    and-int/lit16 v0, v0, 0xff

    const/16 v7, 0xe1

    if-ge v0, v7, :cond_1

    const-wide/16 v7, 0x70

    cmp-long v0, v3, v7

    if-ltz v0, :cond_1

    const-wide/32 v7, 0x8000000

    cmp-long v0, v3, v7

    if-gtz v0, :cond_1

    array-length p0, p0

    sub-int/2addr p0, v2

    int-to-long v2, p0

    cmp-long p0, v5, v2

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method private static isLzmaPrefix([BI)Z
    .locals 7

    .line 338
    array-length v0, p0

    const/16 v1, 0xd

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    aget-byte v0, p0, v2

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0xe1

    if-lt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x5

    .line 339
    invoke-static {p0, v0}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide v3, 0xffffffffL

    and-long/2addr v0, v3

    const/16 v5, 0x9

    .line 340
    invoke-static {p0, v5}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result p0

    int-to-long v5, p0

    and-long/2addr v3, v5

    const-wide/16 v5, 0x70

    cmp-long p0, v0, v5

    if-ltz p0, :cond_1

    const-wide/32 v5, 0x4000000

    cmp-long p0, v0, v5

    if-gtz p0, :cond_1

    int-to-long p0, p1

    const-wide/16 v0, 0xd

    sub-long/2addr p0, v0

    cmp-long p0, v3, p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    return v2
.end method

.method private static isValidDexHeader([B)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 456
    array-length v1, p0

    const/16 v2, 0x70

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 457
    :cond_0
    aget-byte v1, p0, v0

    const/16 v3, 0x64

    if-ne v1, v3, :cond_4

    const/4 v1, 0x1

    aget-byte v3, p0, v1

    const/16 v4, 0x65

    if-ne v3, v4, :cond_4

    const/4 v3, 0x2

    aget-byte v3, p0, v3

    const/16 v4, 0x78

    if-ne v3, v4, :cond_4

    const/4 v3, 0x3

    aget-byte v3, p0, v3

    const/16 v4, 0xa

    if-eq v3, v4, :cond_1

    goto :goto_0

    :cond_1
    const/16 v3, 0x20

    .line 458
    invoke-static {p0, v3}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v3

    array-length v4, p0

    if-eq v3, v4, :cond_2

    return v0

    :cond_2
    const/16 v3, 0x24

    .line 459
    invoke-static {p0, v3}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v3

    if-eq v3, v2, :cond_3

    return v0

    :cond_3
    const/16 v2, 0x28

    .line 460
    invoke-static {p0, v2}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result p0

    const v2, 0x12345678

    if-ne p0, v2, :cond_4

    return v1

    :cond_4
    :goto_0
    return v0
.end method

.method private static isZstdPrefix([B)Z
    .locals 4

    .line 345
    array-length v0, p0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    aget-byte v0, p0, v2

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x28

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    const/16 v3, 0xb5

    if-ne v1, v3, :cond_0

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    const/16 v3, 0x2f

    if-ne v1, v3, :cond_0

    const/4 v1, 0x3

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    const/16 v1, 0xfd

    if-ne p0, v1, :cond_0

    return v0

    :cond_0
    return v2
.end method

.method private static makeKey([BII)[B
    .locals 11

    const/16 v0, 0x10

    .line 374
    new-array v1, v0, [B

    const/4 v2, 0x2

    const/4 v3, 0x0

    move v5, v2

    move v4, v3

    .line 376
    :goto_0
    array-length v6, p0

    if-ge v4, v6, :cond_0

    .line 377
    aget-byte v6, p0, v4

    and-int/lit16 v6, v6, 0xff

    .line 378
    rem-int/lit8 v7, v4, 0x10

    int-to-byte v8, v6

    aput-byte v8, v1, v7

    mul-int/lit8 v5, v5, 0x1f

    add-int/2addr v5, v6

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 382
    :cond_0
    array-length v4, p0

    mul-int/2addr v4, v2

    move v2, v3

    .line 383
    :goto_1
    array-length v6, p0

    if-ge v2, v6, :cond_1

    .line 384
    aget-byte v6, p0, v2

    and-int/lit16 v6, v6, 0xff

    .line 385
    rem-int/lit8 v7, v2, 0x10

    .line 386
    aget-byte v8, v1, v7

    and-int/lit16 v9, v8, 0xff

    xor-int/2addr v6, v2

    mul-int/lit8 v10, v4, 0x5

    and-int/lit16 v10, v10, 0xff

    xor-int/2addr v6, v10

    and-int/lit16 v6, v6, 0xff

    and-int/lit8 v8, v8, 0xf

    xor-int/2addr v8, v5

    shr-int/lit8 v9, v9, 0x4

    and-int/lit8 v9, v9, 0xf

    xor-int/2addr v9, v5

    xor-int v10, v5, p1

    or-int/2addr v8, v9

    xor-int/2addr v8, v10

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    .line 390
    aput-byte v8, v1, v7

    add-int v7, v4, v5

    .line 391
    array-length v8, p0

    add-int/2addr v7, v8

    add-int/2addr v7, p2

    xor-int/2addr v6, v7

    xor-int/2addr p1, v6

    int-to-long v6, p1

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    long-to-int p1, v6

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    const/16 p0, 0x11

    .line 395
    new-array p0, p0, [B

    .line 396
    invoke-static {v1, v3, p0, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    .line 397
    aput-byte p1, p0, v0

    return-object p0
.end method

.method private static pkConfigEnd([B)I
    .locals 8

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    add-int/lit8 v2, v0, 0xc

    .line 323
    array-length v3, p0

    if-gt v2, v3, :cond_3

    .line 324
    aget-byte v2, p0, v0

    const/16 v3, 0x70

    if-ne v2, v3, :cond_3

    add-int/lit8 v2, v0, 0x1

    aget-byte v2, p0, v2

    const/16 v3, 0x6b

    if-eq v2, v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v0, 0x4

    .line 325
    invoke-static {p0, v2}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v2

    add-int/lit8 v3, v0, 0x8

    .line 326
    invoke-static {p0, v3}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v3

    if-ltz v2, :cond_3

    if-gez v3, :cond_1

    goto :goto_1

    :cond_1
    int-to-long v4, v0

    const-wide/16 v6, 0xc

    add-long/2addr v4, v6

    int-to-long v6, v2

    add-long/2addr v4, v6

    int-to-long v2, v3

    add-long/2addr v4, v2

    .line 329
    array-length v2, p0

    int-to-long v2, v2

    cmp-long v2, v4, v2

    if-lez v2, :cond_2

    goto :goto_1

    :cond_2
    long-to-int v0, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    if-lez v1, :cond_4

    return v0

    :cond_4
    const/4 p0, -0x1

    return p0
.end method

.method private static rawConfigEnd([B)I
    .locals 9

    .line 357
    array-length v0, p0

    add-int/lit8 v0, v0, -0xb

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v2, -0x1

    :goto_0
    if-ge v1, v0, :cond_2

    .line 359
    aget-byte v3, p0, v1

    const/16 v4, 0x10

    if-ne v3, v4, :cond_1

    add-int/lit8 v3, v1, 0x1

    aget-byte v3, p0, v3

    const/16 v4, 0x2b

    if-ne v3, v4, :cond_1

    add-int/lit8 v3, v1, 0x2

    aget-byte v3, p0, v3

    if-nez v3, :cond_1

    add-int/lit8 v3, v1, 0x3

    aget-byte v3, p0, v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v1, 0x4

    .line 363
    invoke-static {p0, v3}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v3

    add-int/lit8 v4, v1, 0x8

    .line 364
    invoke-static {p0, v4}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v4

    invoke-static {v4}, Lcn/mhook/analyze/Static360Unpacker;->valueLength(I)I

    move-result v4

    int-to-long v5, v1

    const-wide/16 v7, 0xc

    add-long/2addr v5, v7

    int-to-long v7, v3

    add-long/2addr v5, v7

    int-to-long v3, v4

    add-long/2addr v5, v3

    .line 366
    array-length v3, p0

    int-to-long v3, v3

    cmp-long v3, v5, v3

    if-gtz v3, :cond_1

    long-to-int v2, v5

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private static rc4Ksa([B)[I
    .locals 6

    const/16 v0, 0x100

    .line 403
    new-array v1, v0, [I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_0

    .line 404
    aput v3, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_1
    if-ge v2, v0, :cond_1

    .line 407
    aget v4, v1, v2

    add-int/2addr v3, v4

    array-length v5, p0

    rem-int v5, v2, v5

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v3, v5

    and-int/lit16 v3, v3, 0xff

    .line 408
    aget v5, v1, v3

    aput v5, v1, v2

    aput v4, v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-object v1
.end method

.method private static rc4Prga([B[BIIII)[B
    .locals 5

    .line 422
    invoke-static {p1}, Lcn/mhook/analyze/Static360Unpacker;->rc4Ksa([B)[I

    move-result-object p1

    .line 423
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 425
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    add-int/2addr p4, p2

    and-int/lit16 p4, p4, 0xff

    .line 427
    aget v2, p1, p4

    add-int/2addr p5, v2

    add-int/2addr p5, p3

    and-int/lit16 p5, p5, 0xff

    .line 428
    aget v3, p1, p5

    aput v3, p1, p4

    aput v2, p1, p5

    .line 429
    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    aget v4, p1, p4

    add-int/2addr v4, v2

    and-int/lit16 v2, v4, 0xff

    aget v2, p1, v2

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static rc4x([B[B)[B
    .locals 6

    const/4 v4, 0x3

    const/4 v5, 0x5

    const/4 v2, 0x2

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    .line 418
    invoke-static/range {v0 .. v5}, Lcn/mhook/analyze/Static360Unpacker;->rc4Prga([B[BIIII)[B

    move-result-object p0

    return-object p0
.end method

.method private static rc4xWithState([B[III)[B
    .locals 5

    .line 435
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    .line 436
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 437
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    add-int/lit8 p2, p2, 0x2

    and-int/lit16 p2, p2, 0xff

    .line 439
    aget v2, p1, p2

    add-int/2addr p3, v2

    add-int/lit8 p3, p3, 0x1

    and-int/lit16 p3, p3, 0xff

    .line 440
    aget v3, p1, p3

    aput v3, p1, p2

    aput v2, p1, p3

    .line 441
    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    aget v4, p1, p2

    add-int/2addr v4, v2

    and-int/lit16 v2, v4, 0xff

    aget v2, p1, v2

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 554
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 555
    new-array v1, v1, [B

    .line 556
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 557
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static readShellDex(Ljava/lang/String;)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 299
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 300
    :try_start_0
    const-string p0, "classes.dex"

    invoke-virtual {v0, p0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 304
    invoke-virtual {v0, p0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 305
    :try_start_1
    invoke-static {p0}, Lcn/mhook/analyze/Static360Unpacker;->readAll(Ljava/io/InputStream;)[B

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_0

    .line 306
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 307
    :cond_0
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    return-object v1

    :catchall_0
    move-exception v1

    if-eqz p0, :cond_1

    .line 304
    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v1

    .line 302
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "APK \u6839\u76ee\u5f55\u6ca1\u6709 classes.dex"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    .line 299
    :try_start_5
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method private static repairDex([B)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 505
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 506
    const-string v0, "SHA-1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 507
    array-length v1, p0

    const/16 v2, 0x20

    sub-int/2addr v1, v2

    invoke-virtual {v0, p0, v2, v1}, Ljava/security/MessageDigest;->update([BII)V

    .line 508
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    const/16 v1, 0x14

    const/4 v2, 0x0

    const/16 v3, 0xc

    .line 509
    invoke-static {v0, v2, p0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 510
    new-instance v0, Ljava/util/zip/Adler32;

    invoke-direct {v0}, Ljava/util/zip/Adler32;-><init>()V

    .line 511
    array-length v1, p0

    sub-int/2addr v1, v3

    invoke-virtual {v0, p0, v3, v1}, Ljava/util/zip/Adler32;->update([BII)V

    .line 512
    invoke-virtual {v0}, Ljava/util/zip/Adler32;->getValue()J

    move-result-wide v0

    long-to-int v0, v0

    const/16 v1, 0x8

    invoke-static {p0, v1, v0}, Lcn/mhook/analyze/Static360Unpacker;->writeU32([BII)V

    return-object p0
.end method

.method private static slice([BII)[B
    .locals 3

    if-ltz p1, :cond_0

    if-ltz p2, :cond_0

    add-int v0, p1, p2

    .line 538
    array-length v1, p0

    if-gt v0, v1, :cond_0

    .line 541
    new-array v0, p2, [B

    const/4 v1, 0x0

    .line 542
    invoke-static {p0, p1, v0, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0

    .line 539
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u8d8a\u754c off="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " len="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " total="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length p0, p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static u32([BI)I
    .locals 2

    .line 518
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

.method public static unpack(Ljava/lang/String;)Lcn/mhook/analyze/Static360Unpacker$Result;
    .locals 37
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    invoke-static/range {p0 .. p0}, Lcn/mhook/analyze/Static360Unpacker;->readShellDex(Ljava/lang/String;)[B

    move-result-object v0

    .line 60
    new-instance v1, Lcn/mhook/analyze/Static360Unpacker$Result;

    invoke-direct {v1}, Lcn/mhook/analyze/Static360Unpacker$Result;-><init>()V

    const/16 v2, 0x34

    .line 62
    invoke-static {v0, v2}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v2

    .line 63
    invoke-static {v0, v2}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v3

    const/4 v4, 0x4

    add-int/2addr v2, v4

    const/16 v5, 0xc

    mul-int/2addr v3, v5

    add-int/2addr v2, v3

    .line 64
    invoke-static {v2}, Lcn/mhook/analyze/Static360Unpacker;->align4(I)I

    move-result v2

    .line 66
    invoke-static {v0, v2, v5}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object v3

    const/4 v5, 0x0

    .line 67
    aget-byte v6, v3, v5

    const/16 v7, 0x71

    if-ne v6, v7, :cond_14

    const/4 v6, 0x1

    aget-byte v3, v3, v6

    const/16 v7, 0x68

    if-ne v3, v7, :cond_14

    add-int/lit8 v3, v2, 0xc

    .line 71
    array-length v7, v0

    sub-int/2addr v7, v3

    invoke-static {v0, v3, v7}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object v7

    .line 77
    sget-object v8, Lcn/mhook/analyze/Static360Unpacker;->CONFIG_MASKS:[I

    array-length v9, v8

    move v10, v5

    :goto_0
    if-ge v10, v9, :cond_2

    aget v12, v8, v10

    .line 78
    invoke-static {v7, v12}, Lcn/mhook/analyze/Static360Unpacker;->xorBytes([BI)[B

    move-result-object v13

    .line 79
    invoke-static {v13}, Lcn/mhook/analyze/Static360Unpacker;->rawConfigEnd([B)I

    move-result v14

    if-gtz v14, :cond_0

    .line 80
    invoke-static {v13}, Lcn/mhook/analyze/Static360Unpacker;->pkConfigEnd([B)I

    move-result v14

    :cond_0
    if-lez v14, :cond_1

    .line 81
    array-length v13, v7

    if-gt v14, v13, :cond_1

    .line 84
    invoke-static {v0, v3, v14}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object v7

    goto :goto_1

    :cond_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_2
    const/4 v14, -0x1

    move v12, v5

    const/4 v7, 0x0

    :goto_1
    if-eqz v7, :cond_13

    add-int/2addr v3, v14

    .line 93
    invoke-static {v0, v3}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v8

    add-int/2addr v3, v4

    if-lez v8, :cond_12

    const/16 v9, 0x100

    if-gt v8, v9, :cond_12

    .line 100
    new-array v10, v8, [I

    .line 101
    new-array v13, v8, [I

    .line 102
    new-array v15, v8, [I

    move v11, v5

    move/from16 v16, v6

    .line 103
    :goto_2
    const-string v6, "DEX \u8bb0\u5f55 "

    if-ge v11, v8, :cond_4

    .line 104
    invoke-static {v0, v3}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v17

    aput v17, v13, v11

    add-int/lit8 v9, v3, 0x4

    .line 105
    invoke-static {v0, v9}, Lcn/mhook/analyze/Static360Unpacker;->u32([BI)I

    move-result v9

    aput v9, v15, v11

    add-int/lit8 v3, v3, 0x8

    .line 107
    aput v3, v10, v11

    .line 108
    aget v9, v13, v11

    if-lt v9, v4, :cond_3

    move/from16 v18, v4

    aget v4, v15, v11

    move/from16 v19, v5

    add-int/lit8 v5, v9, -0x4

    if-gt v4, v5, :cond_3

    add-int/lit8 v9, v9, -0x4

    add-int/2addr v3, v9

    add-int/lit8 v11, v11, 0x1

    move/from16 v4, v18

    move/from16 v5, v19

    const/16 v9, 0x100

    goto :goto_2

    .line 109
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v11, v11, 0x1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u957f\u5ea6\u65e0\u6548"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    move/from16 v18, v4

    move/from16 v19, v5

    .line 114
    aget v3, v10, v19

    aget v4, v13, v19

    add-int/lit8 v4, v4, -0x4

    invoke-static {v0, v3, v4}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object v3

    .line 115
    aget v4, v15, v19

    invoke-static {v3, v5, v4}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object v3

    .line 116
    array-length v4, v3

    const/16 v9, 0x10

    invoke-static {v4, v9}, Ljava/lang/Math;->min(II)I

    move-result v4

    move v11, v5

    move/from16 v21, v11

    const/16 v22, 0x0

    const/16 v23, 0xde

    :goto_3
    const/16 v24, 0x3

    const/16 v25, 0x2

    const/16 v9, 0x100

    if-ge v11, v9, :cond_8

    if-nez v22, :cond_8

    .line 123
    invoke-static {v7, v11, v5}, Lcn/mhook/analyze/Static360Unpacker;->makeKey([BII)[B

    move-result-object v9

    move/from16 v27, v2

    const/16 v2, 0x10

    .line 124
    invoke-static {v9, v5, v2}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object v29

    .line 125
    aget-byte v9, v9, v2

    and-int/lit16 v2, v9, 0xff

    .line 126
    sget-object v9, Lcn/mhook/analyze/Static360Unpacker;->RC4_VARIANTS:[[I

    array-length v5, v9

    move/from16 v34, v2

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v5, :cond_7

    aget-object v28, v9, v2

    move/from16 v35, v2

    move-object/from16 v30, v28

    const/4 v2, 0x0

    .line 127
    invoke-static {v3, v2, v4}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object v28

    move-object/from16 v31, v30

    aget v30, v31, v2

    move-object/from16 v2, v31

    aget v31, v2, v16

    aget v32, v2, v25

    aget v33, v2, v24

    invoke-static/range {v28 .. v33}, Lcn/mhook/analyze/Static360Unpacker;->rc4Prga([B[BIIII)[B

    move-result-object v2

    move/from16 v28, v4

    .line 128
    array-length v4, v3

    invoke-static {v2, v4}, Lcn/mhook/analyze/Static360Unpacker;->isLzmaPrefix([BI)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-static {v2}, Lcn/mhook/analyze/Static360Unpacker;->isZstdPrefix([B)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_5

    :cond_5
    add-int/lit8 v2, v35, 0x1

    move/from16 v4, v28

    goto :goto_4

    :cond_6
    :goto_5
    move/from16 v23, v11

    move-object/from16 v22, v29

    move/from16 v21, v34

    goto :goto_6

    :cond_7
    move/from16 v28, v4

    :goto_6
    add-int/lit8 v11, v11, 0x1

    move/from16 v2, v27

    move/from16 v4, v28

    const/4 v5, 0x0

    const/16 v9, 0x10

    goto :goto_3

    :cond_8
    move/from16 v27, v2

    if-nez v22, :cond_9

    const/16 v2, 0xde

    const/4 v5, 0x0

    .line 137
    invoke-static {v7, v2, v5}, Lcn/mhook/analyze/Static360Unpacker;->makeKey([BII)[B

    move-result-object v3

    const/16 v4, 0x10

    .line 138
    invoke-static {v3, v5, v4}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object v22

    .line 139
    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    move v11, v2

    goto :goto_7

    :cond_9
    move/from16 v3, v21

    move/from16 v11, v23

    :goto_7
    move-object/from16 v2, v22

    .line 143
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "logicalEnd=0x"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " markerEnd="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " configMask=0x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 144
    invoke-static {v12}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " rawConfig.len="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    array-length v5, v7

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " rawConfig[:16]="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x10

    .line 145
    invoke-static {v7, v5}, Lcn/mhook/analyze/Static360Unpacker;->hex([BI)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " key="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 146
    invoke-static {v2, v5}, Lcn/mhook/analyze/Static360Unpacker;->hex([BI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " seed="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " blockCount="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 143
    const-string v7, "s360"

    invoke-static {v7, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move/from16 v4, v16

    :goto_8
    if-gt v4, v8, :cond_11

    add-int/lit8 v9, v4, -0x1

    .line 149
    aget v14, v13, v9

    move-object/from16 v29, v2

    .line 150
    aget v2, v15, v9

    .line 151
    aget v9, v10, v9

    move-object/from16 v17, v10

    add-int/lit8 v10, v14, -0x4

    invoke-static {v0, v9, v10}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object v9

    const/4 v10, 0x0

    .line 152
    invoke-static {v9, v10, v2}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object v28

    move/from16 v19, v10

    .line 153
    array-length v10, v9

    sub-int/2addr v10, v2

    invoke-static {v9, v2, v10}, Lcn/mhook/analyze/Static360Unpacker;->slice([BII)[B

    move-result-object v9

    .line 157
    sget-object v10, Lcn/mhook/analyze/Static360Unpacker;->RC4_VARIANTS:[[I

    move-object/from16 v20, v0

    array-length v0, v10

    move-object/from16 v21, v10

    move/from16 v23, v12

    move/from16 v10, v19

    const/16 v22, 0x0

    :goto_9
    const-string v12, ")"

    move-object/from16 v26, v13

    const-string v13, ","

    if-ge v10, v0, :cond_c

    aget-object v27, v21, v10

    .line 158
    aget v30, v27, v19

    aget v31, v27, v16

    aget v32, v27, v25

    aget v33, v27, v24

    move/from16 v34, v0

    invoke-static/range {v28 .. v33}, Lcn/mhook/analyze/Static360Unpacker;->rc4Prga([B[BIIII)[B

    move-result-object v0

    move-object/from16 v35, v28

    move/from16 v28, v10

    move-object/from16 v10, v35

    move-object/from16 v35, v15

    .line 159
    new-instance v15, Ljava/lang/StringBuilder;

    move/from16 v36, v8

    const-string v8, "RC4("

    invoke-direct {v15, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v8, v27, v19

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget v15, v27, v16

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget v15, v27, v25

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget v15, v27, v24

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 161
    :try_start_0
    invoke-static {v0}, Lcn/mhook/analyze/Static360Unpacker;->isLzmaEnvelope([B)Z

    move-result v15

    if-eqz v15, :cond_a

    .line 162
    invoke-static {v0}, Lcn/mhook/analyze/Static360Unpacker;->decodeLzmaEnvelope([B)[B

    move-result-object v0

    invoke-static {v0, v9}, Lcn/mhook/analyze/Static360Unpacker;->concat([B[B)[B

    move-result-object v0

    invoke-static {v0, v3}, Lcn/mhook/analyze/Static360Unpacker;->xorDexHeader([BI)[B

    move-result-object v0

    .line 163
    invoke-static {v0}, Lcn/mhook/analyze/Static360Unpacker;->isValidDexHeader([B)Z

    move-result v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v15, :cond_b

    .line 165
    :try_start_1
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v15, "+LZMA"

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_a
    move-object/from16 v22, v0

    goto/16 :goto_c

    :catchall_0
    move-object/from16 v22, v0

    goto :goto_b

    .line 168
    :cond_a
    :try_start_2
    array-length v15, v0

    move-object/from16 v27, v0

    move/from16 v0, v18

    if-lt v15, v0, :cond_b

    const/16 v19, 0x0

    aget-byte v15, v27, v19

    and-int/lit16 v15, v15, 0xff

    const/16 v0, 0x28

    if-ne v15, v0, :cond_b

    aget-byte v0, v27, v16

    and-int/lit16 v0, v0, 0xff

    const/16 v15, 0xb5

    if-ne v0, v15, :cond_b

    aget-byte v0, v27, v25

    and-int/lit16 v0, v0, 0xff

    const/16 v15, 0x2f

    if-ne v0, v15, :cond_b

    aget-byte v0, v27, v24

    and-int/lit16 v0, v0, 0xff

    const/16 v15, 0xfd

    if-ne v0, v15, :cond_b

    .line 170
    invoke-static/range {v27 .. v27}, Lcn/mhook/analyze/Static360Unpacker;->zstdDecompress([B)[B

    move-result-object v0

    invoke-static {v0, v9}, Lcn/mhook/analyze/Static360Unpacker;->concat([B[B)[B

    move-result-object v0

    invoke-static {v0, v3}, Lcn/mhook/analyze/Static360Unpacker;->xorDexHeader([BI)[B

    move-result-object v0

    .line 171
    invoke-static {v0}, Lcn/mhook/analyze/Static360Unpacker;->isValidDexHeader([B)Z

    move-result v15
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v15, :cond_b

    .line 173
    :try_start_3
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v15, "+ZSTD"

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_a

    :catchall_1
    :cond_b
    :goto_b
    add-int/lit8 v0, v28, 0x1

    move-object/from16 v28, v10

    move-object/from16 v13, v26

    move-object/from16 v15, v35

    move/from16 v8, v36

    const/16 v18, 0x4

    const/16 v19, 0x0

    move v10, v0

    move/from16 v0, v34

    goto/16 :goto_9

    :cond_c
    move/from16 v36, v8

    move-object/from16 v35, v15

    move-object/from16 v10, v28

    const/4 v8, 0x0

    :goto_c
    if-nez v22, :cond_e

    .line 182
    sget-object v0, Lcn/mhook/analyze/Static360Unpacker;->RC4_VARIANTS:[[I

    array-length v15, v0

    move-object/from16 v21, v0

    const/4 v0, 0x0

    :goto_d
    if-ge v0, v15, :cond_e

    aget-object v27, v21, v0

    move/from16 v34, v0

    .line 183
    invoke-static {v10, v9}, Lcn/mhook/analyze/Static360Unpacker;->concat([B[B)[B

    move-result-object v0

    invoke-static {v0, v3}, Lcn/mhook/analyze/Static360Unpacker;->xorDexHeader([BI)[B

    move-result-object v28

    const/16 v19, 0x0

    .line 184
    aget v30, v27, v19

    aget v31, v27, v16

    aget v32, v27, v25

    aget v33, v27, v24

    invoke-static/range {v28 .. v33}, Lcn/mhook/analyze/Static360Unpacker;->decryptStringSpan([B[BIIII)[B

    move-result-object v0

    .line 185
    invoke-static {v0}, Lcn/mhook/analyze/Static360Unpacker;->isValidDexHeader([B)Z

    move-result v28

    if-eqz v28, :cond_d

    .line 187
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "raw+string-RC4("

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v10, v27, v19

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget v10, v27, v16

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget v10, v27, v25

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget v10, v27, v24

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v22, v0

    goto :goto_e

    :cond_d
    add-int/lit8 v0, v34, 0x1

    goto :goto_d

    :cond_e
    const/16 v19, 0x0

    :goto_e
    if-eqz v22, :cond_10

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v10, "rec"

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " recordLength="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " encLen="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " tail="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v2, v9

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " mode="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    invoke-static/range {v22 .. v22}, Lcn/mhook/analyze/Static360Unpacker;->repairDex([B)[B

    move-result-object v0

    .line 201
    iget-object v2, v1, Lcn/mhook/analyze/Static360Unpacker$Result;->names:Ljava/util/List;

    move/from16 v9, v16

    if-ne v4, v9, :cond_f

    const-string v10, "classes.dex"

    goto :goto_f

    :cond_f
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v12, "classes"

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, ".dex"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    :goto_f
    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 202
    iget-object v2, v1, Lcn/mhook/analyze/Static360Unpacker$Result;->dexes:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 203
    iget-object v0, v1, Lcn/mhook/analyze/Static360Unpacker$Result;->modes:Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    move/from16 v16, v9

    move-object/from16 v10, v17

    move-object/from16 v0, v20

    move/from16 v12, v23

    move-object/from16 v13, v26

    move-object/from16 v2, v29

    move-object/from16 v15, v35

    move/from16 v8, v36

    const/16 v18, 0x4

    goto/16 :goto_8

    .line 193
    :cond_10
    new-instance v0, Lcn/mhook/analyze/Static360Unpacker$UnsupportedException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u672a\u80fd\u89e3\u51fa\uff08configMask=0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 194
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff09\uff1a\u8be5 360 \u53d8\u79cd\u7684\u8f7d\u8377\u7b97\u6cd5\u5c1a\u672a\u9002\u914d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcn/mhook/analyze/Static360Unpacker$UnsupportedException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11
    return-object v1

    :cond_12
    move/from16 v36, v8

    .line 96
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DEX \u8bb0\u5f55\u6570\u5f02\u5e38: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v2, v36

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 89
    :cond_13
    new-instance v0, Lcn/mhook/analyze/Static360Unpacker$UnsupportedException;

    const-string/jumbo v1, "\u672a\u8bc6\u522b 360 config \u683c\u5f0f\uff08qh \u8f7d\u8377\u65e2\u975e 0xC6/10 2b \u4e5f\u975e 0x52/pk\uff09"

    invoke-direct {v0, v1}, Lcn/mhook/analyze/Static360Unpacker$UnsupportedException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 68
    :cond_14
    new-instance v0, Lcn/mhook/analyze/Static360Unpacker$UnsupportedException;

    const-string/jumbo v1, "\u58f3 DEX \u903b\u8f91\u5c3e\u90e8\u6ca1\u6709 qh \u5bb9\u5668\uff08\u975e\u5f53\u524d\u652f\u6301\u7684 360 \u7248\u672c\uff09"

    invoke-direct {v0, v1}, Lcn/mhook/analyze/Static360Unpacker$UnsupportedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static valueLength(I)I
    .locals 2

    const/16 v0, 0x60

    if-lt p0, v0, :cond_0

    const/16 v1, 0x6f

    if-gt p0, v1, :cond_0

    xor-int/lit8 p0, p0, 0x40

    return p0

    :cond_0
    const/16 v1, 0x70

    if-lt p0, v1, :cond_1

    const/16 v1, 0x7f

    if-gt p0, v1, :cond_1

    xor-int/2addr p0, v0

    :cond_1
    return p0
.end method

.method private static writeU32([BII)V
    .locals 2

    int-to-byte v0, p2

    .line 530
    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    shr-int/lit8 p2, p2, 0x18

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    return-void
.end method

.method public static writeZip(Lcn/mhook/analyze/Static360Unpacker$Result;Ljava/util/zip/ZipOutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 290
    :goto_0
    iget-object v1, p0, Lcn/mhook/analyze/Static360Unpacker$Result;->dexes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 291
    new-instance v1, Ljava/util/zip/ZipEntry;

    iget-object v2, p0, Lcn/mhook/analyze/Static360Unpacker$Result;->names:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 292
    iget-object v1, p0, Lcn/mhook/analyze/Static360Unpacker$Result;->dexes:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-virtual {p1, v1}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 293
    invoke-virtual {p1}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static xorBytes([BI)[B
    .locals 3

    .line 315
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 316
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    aget-byte v2, p0, v1

    xor-int/2addr v2, p1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static xorDexHeader([BI)[B
    .locals 4

    .line 487
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    const/16 v0, 0x70

    .line 488
    array-length v1, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 489
    aget-byte v2, p0, v1

    and-int/lit16 v3, p1, 0xff

    int-to-byte v3, v3

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method private static zstdDecompress([B)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 475
    invoke-static {}, Lcom/chaquo/python/Python;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 478
    invoke-static {}, Lcom/chaquo/python/Python;->getInstance()Lcom/chaquo/python/Python;

    move-result-object v0

    const-string v1, "mhook_deflate"

    invoke-virtual {v0, v1}, Lcom/chaquo/python/Python;->getModule(Ljava/lang/String;)Lcom/chaquo/python/PyObject;

    move-result-object v0

    .line 479
    const-string/jumbo v1, "zstd_decompress"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/chaquo/python/PyObject;->callAttr(Ljava/lang/String;[Ljava/lang/Object;)Lcom/chaquo/python/PyObject;

    move-result-object p0

    const-class v0, [B

    invoke-virtual {p0, v0}, Lcom/chaquo/python/PyObject;->toJava(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    if-eqz p0, :cond_0

    .line 480
    array-length v0, p0

    if-eqz v0, :cond_0

    return-object p0

    .line 481
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string/jumbo v0, "zstd \u89e3\u538b\u5931\u8d25"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 476
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string/jumbo v0, "\u5185\u5d4c Python \u672a\u542f\u52a8"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
