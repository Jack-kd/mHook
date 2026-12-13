.class public Lcn/mhook/npatch/NpatchDeFingerprint;
.super Ljava/lang/Object;
.source "NpatchDeFingerprint.java"


# static fields
.field private static final ALPHA:[C

.field private static final MARKERS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 32
    const-string v0, "bdfgijkqsuvwxyz"

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lcn/mhook/npatch/NpatchDeFingerprint;->ALPHA:[C

    const/16 v0, 0x9

    .line 35
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string/jumbo v2, "top/nkbe/npatch"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string/jumbo v2, "top.nkbe.npatch"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "LSPAppComponentFactoryStub"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "metaloader"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "loader.bin"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "config.json"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "origin.apk"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "NPatch"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "npatch"

    aput-object v2, v0, v1

    sput-object v0, Lcn/mhook/npatch/NpatchDeFingerprint;->MARKERS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static containsBytes([B[B)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    .line 332
    array-length v1, p0

    array-length v2, p1

    if-ge v1, v2, :cond_0

    goto :goto_2

    :cond_0
    move v1, v0

    .line 333
    :goto_0
    array-length v2, p1

    add-int/2addr v2, v1

    array-length v3, p0

    if-gt v2, v3, :cond_3

    move v2, v0

    .line 335
    :goto_1
    array-length v3, p1

    if-ge v2, v3, :cond_2

    add-int v3, v1, v2

    .line 336
    aget-byte v3, p0, v3

    aget-byte v4, p1, v2

    if-eq v3, v4, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_2
    return v0
.end method

.method private static fixDexHeader([B)V
    .locals 4

    if-eqz p0, :cond_1

    .line 450
    :try_start_0
    array-length v0, p0

    const/16 v1, 0x20

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 451
    :cond_0
    const-string v0, "SHA-1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 452
    array-length v2, p0

    sub-int/2addr v2, v1

    invoke-virtual {v0, p0, v1, v2}, Ljava/security/MessageDigest;->update([BII)V

    .line 453
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x14

    const/16 v3, 0xc

    .line 454
    invoke-static {v0, v1, p0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 455
    new-instance v0, Ljava/util/zip/Adler32;

    invoke-direct {v0}, Ljava/util/zip/Adler32;-><init>()V

    .line 456
    array-length v1, p0

    sub-int/2addr v1, v3

    invoke-virtual {v0, p0, v3, v1}, Ljava/util/zip/Adler32;->update([BII)V

    .line 457
    invoke-virtual {v0}, Ljava/util/zip/Adler32;->getValue()J

    move-result-wide v0

    long-to-int v0, v0

    and-int/lit16 v1, v0, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x8

    .line 458
    aput-byte v1, p0, v2

    ushr-int/lit8 v1, v0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0x9

    .line 459
    aput-byte v1, p0, v2

    ushr-int/lit8 v1, v0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/16 v2, 0xa

    .line 460
    aput-byte v1, p0, v2

    ushr-int/lit8 v0, v0, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const/16 v1, 0xb

    .line 461
    aput-byte v0, p0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method private static mask(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 98
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 99
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 100
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-char v4, p0, v3

    const/16 v5, 0x2f

    if-eq v4, v5, :cond_1

    const/16 v5, 0x2e

    if-eq v4, v5, :cond_1

    const/16 v5, 0x2d

    if-eq v4, v5, :cond_1

    const/16 v5, 0x5f

    if-eq v4, v5, :cond_1

    const/16 v5, 0x3a

    if-ne v4, v5, :cond_0

    goto :goto_1

    .line 104
    :cond_0
    sget-object v4, Lcn/mhook/npatch/NpatchDeFingerprint;->ALPHA:[C

    array-length v5, v4

    invoke-virtual {v0, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    aget-char v4, v4, v5

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 102
    :cond_1
    :goto_1
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 107
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static maskPkg(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 85
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 86
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 87
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-char v4, p0, v3

    const/16 v5, 0x2f

    if-eq v4, v5, :cond_1

    const/16 v5, 0x2e

    if-ne v4, v5, :cond_0

    goto :goto_1

    .line 91
    :cond_0
    sget-object v4, Lcn/mhook/npatch/NpatchDeFingerprint;->ALPHA:[C

    array-length v5, v4

    invoke-virtual {v0, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    aget-char v4, v4, v5

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 89
    :cond_1
    :goto_1
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 94
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)Ljava/io/File;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    .line 48
    invoke-static {p0, p1, p2, v0}, Lcn/mhook/npatch/NpatchDeFingerprint;->process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Z)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Z)Ljava/io/File;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 54
    sget-object v0, Lcn/mhook/npatch/NpatchDeFingerprint;->MARKERS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Ljava/lang/String;

    .line 55
    const-string/jumbo v1, "top/nkbe/npatch"

    invoke-static {v1}, Lcn/mhook/npatch/NpatchDeFingerprint;->maskPkg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x2f

    const/16 v4, 0x2e

    .line 56
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 57
    :goto_0
    sget-object v5, Lcn/mhook/npatch/NpatchDeFingerprint;->MARKERS:[Ljava/lang/String;

    array-length v6, v5

    if-ge v4, v6, :cond_2

    .line 58
    aget-object v5, v5, v4

    .line 59
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string/jumbo v6, "top.nkbe.npatch"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 67
    invoke-static {v5}, Lcn/mhook/npatch/NpatchDeFingerprint;->mask(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v4

    goto :goto_1

    .line 64
    :cond_0
    aput-object v3, v0, v4

    goto :goto_1

    .line 61
    :cond_1
    aput-object v2, v0, v4

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    if-nez p3, :cond_3

    .line 72
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 75
    :cond_3
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "defp_unsigned.apk"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p3, :cond_4

    .line 76
    invoke-static {p0}, Lcn/mhook/npatch/StaticKiller;->getLoader(Landroid/content/Context;)Ljava/lang/ClassLoader;

    move-result-object v1

    .line 77
    :cond_4
    invoke-static {p1, v2, v0, v1}, Lcn/mhook/npatch/NpatchDeFingerprint;->repack(Ljava/io/File;Ljava/io/File;[Ljava/lang/String;Ljava/lang/ClassLoader;)V

    .line 78
    invoke-static {p0}, Lcn/mhook/npatch/NpatchEngine;->getLoader(Landroid/content/Context;)Ljava/lang/ClassLoader;

    move-result-object p0

    .line 79
    invoke-static {v2, p2, p0}, Lcn/mhook/npatch/NpatchDeFingerprint;->sign(Ljava/io/File;Ljava/io/File;Ljava/lang/ClassLoader;)V

    return-object p2
.end method

.method private static renameDexViaKiller(Ljava/lang/ClassLoader;[B[Ljava/lang/String;)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "dex rename failed: "

    .line 344
    const-string v1, "dfp"

    const-string v2, ".dex"

    invoke-static {v1, v2}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 345
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 346
    :try_start_0
    invoke-virtual {v2, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 347
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 349
    :try_start_1
    const-string p1, "mt.killer.KillerEngine"

    const/4 v2, 0x1

    invoke-static {p1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 350
    const-string p1, "renameDexMarkers"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, [Ljava/lang/String;

    aput-object v4, v3, v2

    const-class v2, [Ljava/lang/String;

    const/4 v4, 0x2

    aput-object v2, v3, v4

    invoke-virtual {p0, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 352
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    sget-object v2, Lcn/mhook/npatch/NpatchDeFingerprint;->MARKERS:[Ljava/lang/String;

    filled-new-array {p1, v2, p2}, [Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 353
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 355
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileInputStream;->available()I

    move-result p1

    new-array p1, p1, [B

    .line 356
    invoke-virtual {p0, p1}, Ljava/io/FileInputStream;->read([B)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 359
    :try_start_3
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 365
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    return-object p1

    :catchall_0
    move-exception p1

    .line 359
    :try_start_4
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V

    .line 360
    throw p1
    :try_end_4
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 362
    :try_start_5
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    .line 363
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 365
    :goto_0
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 366
    throw p0

    :catchall_2
    move-exception p0

    .line 345
    :try_start_6
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method private static rep([B[B[B)[B
    .locals 8

    .line 370
    array-length v0, p1

    array-length v1, p2

    if-ne v0, v1, :cond_8

    .line 371
    const-string v0, ".lspd"

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 372
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length v2, p0

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/4 v2, 0x0

    move v3, v2

    .line 375
    :goto_0
    array-length v4, p0

    if-ge v3, v4, :cond_7

    .line 376
    array-length v4, p1

    add-int/2addr v4, v3

    array-length v5, p0

    if-gt v4, v5, :cond_6

    move v4, v2

    .line 377
    :goto_1
    array-length v5, p1

    if-ge v4, v5, :cond_1

    add-int v5, v3, v4

    .line 378
    aget-byte v5, p0, v5

    aget-byte v6, p1, v4

    if-eq v5, v6, :cond_0

    .line 379
    aget-byte v4, p0, v3

    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_5

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 385
    :cond_1
    array-length v4, p1

    add-int/2addr v4, v3

    array-length v5, v0

    add-int/2addr v4, v5

    array-length v5, p0

    if-gt v4, v5, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    move v4, v2

    :goto_2
    if-eqz v4, :cond_4

    move v5, v2

    .line 387
    :goto_3
    array-length v6, v0

    if-ge v5, v6, :cond_4

    .line 388
    array-length v6, p1

    add-int/2addr v6, v3

    add-int/2addr v6, v5

    aget-byte v6, p0, v6

    aget-byte v7, v0, v5

    if-eq v6, v7, :cond_3

    move v4, v2

    goto :goto_4

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_4
    :goto_4
    if-eqz v4, :cond_5

    .line 392
    aget-byte v4, p0, v3

    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_5

    .line 396
    :cond_5
    array-length v4, p2

    invoke-virtual {v1, p2, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 397
    array-length v4, p1

    add-int/2addr v3, v4

    goto :goto_0

    .line 399
    :cond_6
    aget-byte v4, p0, v3

    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 403
    :cond_7
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    .line 370
    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "len mismatch"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static repack(Ljava/io/File;Ljava/io/File;[Ljava/lang/String;Ljava/lang/ClassLoader;)V
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    .line 111
    new-instance v2, Ljava/util/zip/ZipFile;

    move-object/from16 v3, p0

    invoke-direct {v2, v3}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 112
    :try_start_0
    new-instance v3, Ljava/io/DataOutputStream;

    new-instance v4, Ljava/io/BufferedOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    move-object/from16 v6, p1

    invoke-direct {v5, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v3, v4}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_15

    const/high16 v4, 0x10000

    .line 114
    :try_start_1
    new-array v4, v4, [B

    .line 115
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v5

    .line 116
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v9, 0x0

    .line 118
    :goto_0
    invoke-interface {v5}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v11

    if-eqz v11, :cond_24

    .line 119
    invoke-interface {v5}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/zip/ZipEntry;

    .line 121
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x0

    .line 123
    :goto_1
    sget-object v15, Lcn/mhook/npatch/NpatchDeFingerprint;->MARKERS:[Ljava/lang/String;

    array-length v7, v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_12

    if-ge v14, v7, :cond_2

    .line 124
    :try_start_2
    aget-object v7, v0, v14

    if-nez v7, :cond_0

    goto :goto_2

    .line 125
    :cond_0
    aget-object v7, v15, v14

    invoke-virtual {v13, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 126
    aget-object v7, v15, v14

    aget-object v8, v0, v14

    invoke-virtual {v13, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v13, v7

    :cond_1
    :goto_2
    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object/from16 v21, v2

    goto/16 :goto_26

    .line 131
    :cond_2
    :try_start_3
    array-length v7, v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_12

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v7, :cond_4

    :try_start_4
    aget-object v15, v0, v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v15, :cond_3

    const/4 v7, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_4
    const/4 v7, 0x0

    .line 135
    :goto_4
    const-string v15, ".so"

    const/16 v16, 0x1

    const-string v14, "lib/"

    const-string v8, "resources.arsc"

    const/16 v18, 0x0

    if-eqz v7, :cond_c

    .line 136
    :try_start_5
    invoke-virtual {v2, v11}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 137
    :try_start_6
    new-instance v12, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v12}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move-object/from16 v20, v5

    .line 139
    :goto_5
    invoke-virtual {v7, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move-object/from16 v21, v7

    const/4 v7, -0x1

    if-eq v5, v7, :cond_5

    const/4 v7, 0x0

    :try_start_7
    invoke-virtual {v12, v4, v7, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    move-object/from16 v7, v21

    goto :goto_5

    .line 140
    :cond_5
    invoke-virtual {v12}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-eqz v21, :cond_6

    .line 141
    :try_start_8
    invoke-virtual/range {v21 .. v21}, Ljava/io/InputStream;->close()V

    .line 142
    :cond_6
    array-length v7, v5

    const/4 v12, 0x4

    if-lt v7, v12, :cond_7

    const/16 v19, 0x0

    aget-byte v7, v5, v19

    const/16 v12, 0x64

    if-ne v7, v12, :cond_7

    aget-byte v7, v5, v16

    const/16 v12, 0x65

    if-ne v7, v12, :cond_7

    const/4 v7, 0x2

    aget-byte v7, v5, v7

    const/16 v12, 0x78

    if-ne v7, v12, :cond_7

    const/4 v7, 0x3

    aget-byte v7, v5, v7

    const/16 v12, 0xa

    if-ne v7, v12, :cond_7

    move/from16 v7, v16

    goto :goto_6

    :cond_7
    const/4 v7, 0x0

    :goto_6
    if-eqz v7, :cond_8

    .line 144
    const-string/jumbo v12, "top/nkbe/npatch"

    move/from16 v21, v7

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 145
    invoke-virtual {v12, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-static {v5, v7}, Lcn/mhook/npatch/NpatchDeFingerprint;->containsBytes([B[B)Z

    move-result v7

    if-eqz v7, :cond_9

    if-eqz v1, :cond_9

    .line 149
    invoke-static {v1, v5, v0}, Lcn/mhook/npatch/NpatchDeFingerprint;->renameDexViaKiller(Ljava/lang/ClassLoader;[B[Ljava/lang/String;)[B

    move-result-object v5

    goto :goto_7

    :cond_8
    move/from16 v21, v7

    :cond_9
    if-nez v21, :cond_a

    .line 151
    invoke-static {v5, v0}, Lcn/mhook/npatch/NpatchDeFingerprint;->replaceAll([B[Ljava/lang/String;)[B

    move-result-object v5
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :cond_a
    :goto_7
    move-object/from16 v21, v2

    move-wide/from16 v24, v9

    move-object/from16 v7, v18

    const-wide/16 v0, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v22, 0x0

    goto/16 :goto_14

    :catchall_1
    move-exception v0

    goto :goto_8

    :catchall_2
    move-exception v0

    move-object/from16 v21, v7

    :goto_8
    move-object v1, v0

    if-eqz v21, :cond_b

    .line 136
    :try_start_9
    invoke-virtual/range {v21 .. v21}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_9

    :catchall_3
    move-exception v0

    :try_start_a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_9
    throw v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    :cond_c
    move-object/from16 v20, v5

    .line 156
    :try_start_b
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 157
    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_12

    if-eqz v7, :cond_d

    :try_start_c
    invoke-virtual {v13, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_d

    move/from16 v7, v16

    goto :goto_a

    :cond_d
    const/4 v7, 0x0

    :goto_a
    if-nez v5, :cond_f

    if-nez v7, :cond_f

    .line 158
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v5
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    if-nez v5, :cond_e

    goto :goto_b

    :cond_e
    const/4 v5, 0x0

    goto :goto_c

    :cond_f
    :goto_b
    move/from16 v5, v16

    .line 159
    :goto_c
    :try_start_d
    const-string v7, "defp_stream_"

    const-string v12, ".tmp"

    invoke-static {v7, v12}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    .line 160
    invoke-virtual {v7}, Ljava/io/File;->deleteOnExit()V

    .line 161
    new-instance v12, Ljava/util/zip/CRC32;

    invoke-direct {v12}, Ljava/util/zip/CRC32;-><init>()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_12

    if-eqz v5, :cond_13

    .line 163
    :try_start_e
    invoke-virtual {v2, v11}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v5
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    .line 164
    :try_start_f
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    const-wide/16 v21, 0x0

    .line 166
    :goto_d
    :try_start_10
    invoke-virtual {v5, v4}, Ljava/io/InputStream;->read([B)I

    move-result v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    move-object/from16 v23, v5

    const/4 v5, -0x1

    if-eq v0, v5, :cond_10

    const/4 v5, 0x0

    .line 167
    :try_start_11
    invoke-virtual {v12, v4, v5, v0}, Ljava/util/zip/CRC32;->update([BII)V

    move-wide/from16 v24, v9

    int-to-long v9, v0

    add-long v21, v21, v9

    .line 169
    invoke-virtual {v1, v4, v5, v0}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    move-object/from16 v5, v23

    move-wide/from16 v9, v24

    goto :goto_d

    :catchall_4
    move-exception v0

    goto :goto_e

    :cond_10
    move-wide/from16 v24, v9

    .line 171
    :try_start_12
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_5

    if-eqz v23, :cond_11

    :try_start_13
    invoke-virtual/range {v23 .. v23}, Ljava/io/InputStream;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    :cond_11
    move-wide/from16 v0, v21

    move-wide/from16 v22, v0

    move-object/from16 v21, v2

    goto :goto_13

    :catchall_5
    move-exception v0

    goto :goto_10

    :catchall_6
    move-exception v0

    move-object/from16 v23, v5

    :goto_e
    move-object v4, v0

    .line 163
    :try_start_14
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_7

    goto :goto_f

    :catchall_7
    move-exception v0

    :try_start_15
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_f
    throw v4
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_5

    :catchall_8
    move-exception v0

    move-object/from16 v23, v5

    :goto_10
    move-object v1, v0

    if-eqz v23, :cond_12

    :try_start_16
    invoke-virtual/range {v23 .. v23}, Ljava/io/InputStream;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_9

    goto :goto_11

    :catchall_9
    move-exception v0

    :try_start_17
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_12
    :goto_11
    throw v1
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_0

    :cond_13
    move-wide/from16 v24, v9

    .line 174
    :try_start_18
    invoke-virtual {v2, v11}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_12

    .line 175
    :try_start_19
    new-instance v5, Ljava/util/zip/DeflaterOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    new-instance v9, Ljava/util/zip/Deflater;
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_f

    move-object/from16 v21, v2

    move/from16 v2, v16

    const/4 v10, -0x1

    :try_start_1a
    invoke-direct {v9, v10, v2}, Ljava/util/zip/Deflater;-><init>(IZ)V

    invoke-direct {v5, v0, v9}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;)V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_e

    const-wide/16 v22, 0x0

    .line 179
    :goto_12
    :try_start_1b
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-eq v0, v10, :cond_14

    const/4 v2, 0x0

    .line 180
    invoke-virtual {v12, v4, v2, v0}, Ljava/util/zip/CRC32;->update([BII)V

    int-to-long v9, v0

    add-long v22, v22, v9

    .line 182
    invoke-virtual {v5, v4, v2, v0}, Ljava/util/zip/DeflaterOutputStream;->write([BII)V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_c

    const/4 v10, -0x1

    goto :goto_12

    .line 184
    :cond_14
    :try_start_1c
    invoke-virtual {v5}, Ljava/util/zip/DeflaterOutputStream;->close()V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_e

    if-eqz v1, :cond_15

    :try_start_1d
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 185
    :cond_15
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v0

    .line 187
    :goto_13
    invoke-virtual {v12}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v9

    move-object/from16 v5, v18

    .line 191
    :goto_14
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v13, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    .line 192
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 193
    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_16

    invoke-virtual {v13, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_16

    const/4 v12, 0x1

    goto :goto_15

    :cond_16
    const/4 v12, 0x0

    :goto_15
    if-eqz v7, :cond_19

    if-nez v8, :cond_18

    if-nez v12, :cond_18

    .line 198
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v5

    if-nez v5, :cond_17

    goto :goto_16

    :cond_17
    const/16 v13, 0x8

    goto :goto_17

    :cond_18
    :goto_16
    const/4 v13, 0x0

    :goto_17
    move-object/from16 v5, v18

    move-wide/from16 v14, v22

    goto :goto_1a

    :cond_19
    if-nez v8, :cond_1c

    if-nez v12, :cond_1c

    .line 202
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_19

    .line 212
    :cond_1a
    new-instance v0, Ljava/util/zip/Deflater;

    const/4 v1, 0x1

    const/4 v10, -0x1

    invoke-direct {v0, v10, v1}, Ljava/util/zip/Deflater;-><init>(IZ)V

    .line 213
    invoke-virtual {v0, v5}, Ljava/util/zip/Deflater;->setInput([B)V

    .line 214
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finish()V

    .line 215
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v9, 0x2000

    .line 216
    new-array v9, v9, [B

    .line 217
    :goto_18
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finished()Z

    move-result v10

    if-nez v10, :cond_1b

    .line 218
    invoke-virtual {v0, v9}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result v10

    const/4 v11, 0x0

    .line 219
    invoke-virtual {v1, v9, v11, v10}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_18

    .line 221
    :cond_1b
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    .line 222
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 223
    new-instance v1, Ljava/util/zip/CRC32;

    invoke-direct {v1}, Ljava/util/zip/CRC32;-><init>()V

    .line 224
    invoke-virtual {v1, v5}, Ljava/util/zip/CRC32;->update([B)V

    .line 225
    invoke-virtual {v1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v9

    .line 226
    array-length v1, v5

    int-to-long v14, v1

    .line 227
    array-length v1, v0

    move-wide/from16 v22, v14

    int-to-long v13, v1

    move-object v5, v0

    move-wide v0, v13

    move-wide/from16 v14, v22

    const/16 v13, 0x8

    goto :goto_1a

    .line 205
    :cond_1c
    :goto_19
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    .line 206
    invoke-virtual {v0, v5}, Ljava/util/zip/CRC32;->update([B)V

    .line 207
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v9

    .line 208
    array-length v0, v5

    int-to-long v0, v0

    .line 209
    array-length v11, v5

    int-to-long v13, v11

    move-wide/from16 v26, v13

    move-wide v14, v0

    move-wide/from16 v0, v26

    const/4 v13, 0x0

    :goto_1a
    if-eqz v8, :cond_1d

    const/4 v8, 0x4

    goto :goto_1b

    :cond_1d
    if-eqz v12, :cond_1e

    const/16 v8, 0x1000

    goto :goto_1b

    :cond_1e
    const/4 v8, 0x0

    :goto_1b
    if-lez v8, :cond_1f

    int-to-long v11, v8

    const-wide/16 v16, 0x1e

    add-long v16, v24, v16

    .line 234
    array-length v8, v2

    move-wide/from16 v22, v11

    int-to-long v11, v8

    add-long v16, v16, v11

    rem-long v16, v16, v22

    sub-long v11, v22, v16

    rem-long v11, v11, v22

    long-to-int v8, v11

    goto :goto_1c

    :cond_1f
    const/4 v8, 0x0

    :goto_1c
    const v11, 0x4034b50

    .line 238
    invoke-static {v3, v11}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEInt(Ljava/io/DataOutputStream;I)V

    const/16 v11, 0x14

    .line 239
    invoke-static {v3, v11}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    const/4 v12, 0x0

    .line 240
    invoke-static {v3, v12}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 241
    invoke-static {v3, v13}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 242
    invoke-static {v3, v12}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    const/16 v12, 0x21

    .line 243
    invoke-static {v3, v12}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    long-to-int v9, v9

    .line 244
    invoke-static {v3, v9}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEInt(Ljava/io/DataOutputStream;I)V

    long-to-int v10, v0

    .line 245
    invoke-static {v3, v10}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEInt(Ljava/io/DataOutputStream;I)V

    long-to-int v14, v14

    .line 246
    invoke-static {v3, v14}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEInt(Ljava/io/DataOutputStream;I)V

    .line 247
    array-length v15, v2

    invoke-static {v3, v15}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 248
    invoke-static {v3, v8}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 249
    invoke-virtual {v3, v2}, Ljava/io/DataOutputStream;->write([B)V

    const/4 v15, 0x0

    :goto_1d
    if-ge v15, v8, :cond_20

    const/4 v12, 0x0

    .line 250
    invoke-virtual {v3, v12}, Ljava/io/DataOutputStream;->writeByte(I)V

    add-int/lit8 v15, v15, 0x1

    const/16 v12, 0x21

    goto :goto_1d

    :cond_20
    if-eqz v7, :cond_22

    .line 252
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_11

    .line 254
    :goto_1e
    :try_start_1e
    invoke-virtual {v5, v4}, Ljava/io/InputStream;->read([B)I

    move-result v12

    const/4 v15, -0x1

    if-eq v12, v15, :cond_21

    const/4 v15, 0x0

    invoke-virtual {v3, v4, v15, v12}, Ljava/io/DataOutputStream;->write([BII)V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_a

    goto :goto_1e

    .line 255
    :cond_21
    :try_start_1f
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 256
    invoke-virtual {v7}, Ljava/io/File;->delete()Z
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_11

    goto :goto_20

    :catchall_a
    move-exception v0

    move-object v1, v0

    .line 252
    :try_start_20
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_b

    goto :goto_1f

    :catchall_b
    move-exception v0

    :try_start_21
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1f
    throw v1

    .line 259
    :cond_22
    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->write([B)V

    .line 261
    :goto_20
    array-length v5, v2

    add-int/lit8 v5, v5, 0x1e

    add-int/2addr v5, v8

    int-to-long v7, v5

    add-long/2addr v7, v0

    add-long v0, v24, v7

    .line 264
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 265
    new-instance v7, Ljava/io/DataOutputStream;

    invoke-direct {v7, v5}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const v8, 0x2014b50

    .line 266
    invoke-static {v7, v8}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEInt(Ljava/io/DataOutputStream;I)V

    .line 267
    invoke-static {v7, v11}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 268
    invoke-static {v7, v11}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    const/4 v12, 0x0

    .line 269
    invoke-static {v7, v12}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 270
    invoke-static {v7, v13}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 271
    invoke-static {v7, v12}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    const/16 v8, 0x21

    .line 272
    invoke-static {v7, v8}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 273
    invoke-static {v7, v9}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEInt(Ljava/io/DataOutputStream;I)V

    .line 274
    invoke-static {v7, v10}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEInt(Ljava/io/DataOutputStream;I)V

    .line 275
    invoke-static {v7, v14}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEInt(Ljava/io/DataOutputStream;I)V

    .line 276
    array-length v8, v2

    invoke-static {v7, v8}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    const/4 v12, 0x0

    .line 277
    invoke-static {v7, v12}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 278
    invoke-static {v7, v12}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 279
    invoke-static {v7, v12}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 280
    invoke-static {v7, v12}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 281
    invoke-static {v7, v12}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEInt(Ljava/io/DataOutputStream;I)V

    move-wide/from16 v8, v24

    long-to-int v8, v8

    .line 282
    invoke-static {v7, v8}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEInt(Ljava/io/DataOutputStream;I)V

    .line 283
    invoke-virtual {v7, v2}, Ljava/io/DataOutputStream;->write([B)V

    .line 284
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->flush()V

    .line 285
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_11

    move-wide v9, v0

    move-object/from16 v5, v20

    move-object/from16 v2, v21

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    goto/16 :goto_0

    :catchall_c
    move-exception v0

    move-object v2, v0

    .line 174
    :try_start_22
    invoke-virtual {v5}, Ljava/util/zip/DeflaterOutputStream;->close()V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_d

    goto :goto_21

    :catchall_d
    move-exception v0

    :try_start_23
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_21
    throw v2
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_e

    :catchall_e
    move-exception v0

    goto :goto_22

    :catchall_f
    move-exception v0

    move-object/from16 v21, v2

    :goto_22
    move-object v2, v0

    if-eqz v1, :cond_23

    :try_start_24
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_10

    goto :goto_23

    :catchall_10
    move-exception v0

    :try_start_25
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_23
    :goto_23
    throw v2

    :cond_24
    move-object/from16 v21, v2

    move-wide v8, v9

    .line 291
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 292
    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->write([B)V

    .line 293
    array-length v4, v4

    int-to-long v4, v4

    add-long/2addr v1, v4

    goto :goto_24

    :cond_25
    const v0, 0x6054b50

    .line 297
    invoke-static {v3, v0}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEInt(Ljava/io/DataOutputStream;I)V

    const/4 v12, 0x0

    .line 298
    invoke-static {v3, v12}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 299
    invoke-static {v3, v12}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 300
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v3, v0}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 301
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v3, v0}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    long-to-int v0, v1

    .line 302
    invoke-static {v3, v0}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEInt(Ljava/io/DataOutputStream;I)V

    long-to-int v0, v8

    .line 303
    invoke-static {v3, v0}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEInt(Ljava/io/DataOutputStream;I)V

    const/4 v12, 0x0

    .line 304
    invoke-static {v3, v12}, Lcn/mhook/npatch/NpatchDeFingerprint;->writeLEShort(Ljava/io/DataOutputStream;I)V

    .line 305
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->flush()V
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_11

    .line 306
    :try_start_26
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->close()V
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_14

    invoke-virtual/range {v21 .. v21}, Ljava/util/zip/ZipFile;->close()V

    return-void

    :catchall_11
    move-exception v0

    goto :goto_25

    :catchall_12
    move-exception v0

    move-object/from16 v21, v2

    :goto_25
    move-object v1, v0

    .line 111
    :goto_26
    :try_start_27
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->close()V
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_13

    goto :goto_27

    :catchall_13
    move-exception v0

    :try_start_28
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_27
    throw v1
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_14

    :catchall_14
    move-exception v0

    goto :goto_28

    :catchall_15
    move-exception v0

    move-object/from16 v21, v2

    :goto_28
    move-object v1, v0

    :try_start_29
    invoke-virtual/range {v21 .. v21}, Ljava/util/zip/ZipFile;->close()V
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_16

    goto :goto_29

    :catchall_16
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_29
    throw v1
.end method

.method private static replaceAll([B[Ljava/lang/String;)[B
    .locals 4

    const/4 v0, 0x0

    .line 323
    :goto_0
    sget-object v1, Lcn/mhook/npatch/NpatchDeFingerprint;->MARKERS:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 324
    aget-object v2, p1, v0

    if-nez v2, :cond_0

    goto :goto_1

    .line 325
    :cond_0
    aget-object v1, v1, v0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    aget-object v2, p1, v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 326
    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    .line 325
    invoke-static {p0, v1, v2}, Lcn/mhook/npatch/NpatchDeFingerprint;->rep([B[B[B)[B

    move-result-object p0

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method private static sign(Ljava/io/File;Ljava/io/File;Ljava/lang/ClassLoader;)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p2

    .line 408
    const-string v1, "RSA"

    invoke-static {v1}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v1

    const/16 v2, 0x800

    .line 409
    invoke-virtual {v1, v2}, Ljava/security/KeyPairGenerator;->initialize(I)V

    .line 410
    invoke-virtual {v1}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    move-result-object v1

    .line 412
    const-string v2, "org.bouncycastle.asn1.x500.X500Name"

    const/4 v3, 0x1

    invoke-static {v2, v3, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 413
    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    const-string v5, "CN=mHook Signer, O=mHook"

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 414
    const-string v4, "org.bouncycastle.asn1.x509.SubjectPublicKeyInfo"

    invoke-static {v4, v3, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    .line 415
    new-array v5, v3, [Ljava/lang/Class;

    const-class v8, Ljava/lang/Object;

    aput-object v8, v5, v6

    const-string v8, "getInstance"

    invoke-virtual {v4, v8, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 416
    invoke-virtual {v1}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object v8

    invoke-interface {v8}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v5, v9, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 417
    const-string v5, "org.bouncycastle.cert.X509v3CertificateBuilder"

    invoke-static {v5, v3, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 418
    new-instance v9, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    const-wide/32 v13, 0x5265c00

    sub-long/2addr v10, v13

    invoke-direct {v9, v10, v11}, Ljava/util/Date;-><init>(J)V

    .line 419
    new-instance v10, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    const-wide v15, 0x496cebb800L

    add-long/2addr v13, v15

    invoke-direct {v10, v13, v14}, Ljava/util/Date;-><init>(J)V

    const/4 v8, 0x6

    .line 420
    new-array v8, v8, [Ljava/lang/Class;

    aput-object v2, v8, v6

    const-class v11, Ljava/math/BigInteger;

    aput-object v11, v8, v3

    const-class v11, Ljava/util/Date;

    const/4 v13, 0x2

    aput-object v11, v8, v13

    const-class v11, Ljava/util/Date;

    const/4 v14, 0x3

    aput-object v11, v8, v14

    const/4 v11, 0x4

    aput-object v2, v8, v11

    const/4 v2, 0x5

    aput-object v4, v8, v2

    invoke-virtual {v5, v8}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    .line 421
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v8

    move-object v11, v7

    filled-new-array/range {v7 .. v12}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 423
    const-string v4, "org.bouncycastle.operator.jcajce.JcaContentSignerBuilder"

    invoke-static {v4, v3, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    .line 424
    new-array v7, v3, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v6

    invoke-virtual {v4, v7}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7

    const-string v8, "SHA256withRSA"

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 425
    new-array v8, v3, [Ljava/lang/Class;

    const-class v9, Ljava/security/PrivateKey;

    aput-object v9, v8, v6

    const-string v9, "build"

    invoke-virtual {v4, v9, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v1}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 426
    const-string v7, "org.bouncycastle.operator.ContentSigner"

    invoke-static {v7, v3, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v7

    .line 427
    new-array v8, v3, [Ljava/lang/Class;

    aput-object v7, v8, v6

    invoke-virtual {v5, v9, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 428
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getEncoded"

    new-array v7, v6, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 430
    const-string v4, "X.509"

    invoke-static {v4}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v4

    .line 431
    new-instance v5, Ljava/io/ByteArrayInputStream;

    invoke-direct {v5, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v4, v5}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v2

    check-cast v2, Ljava/security/cert/X509Certificate;

    .line 433
    const-string v4, "com.android.apksig.ApkSigner$SignerConfig$Builder"

    invoke-static {v4, v3, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    .line 434
    new-array v5, v14, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v5, v6

    const-class v7, Ljava/security/PrivateKey;

    aput-object v7, v5, v3

    const-class v7, Ljava/util/List;

    aput-object v7, v5, v13

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    .line 435
    invoke-virtual {v1}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object v1

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v7, "mHook"

    filled-new-array {v7, v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 436
    new-array v2, v6, [Ljava/lang/Class;

    invoke-virtual {v4, v9, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 438
    const-string v2, "com.android.apksig.ApkSigner$Builder"

    invoke-static {v2, v3, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 439
    new-array v2, v3, [Ljava/lang/Class;

    const-class v4, Ljava/util/List;

    aput-object v4, v2, v6

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    .line 440
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 441
    new-array v2, v3, [Ljava/lang/Class;

    const-class v4, Ljava/io/File;

    aput-object v4, v2, v6

    const-string/jumbo v4, "setInputApk"

    invoke-virtual {v0, v4, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array/range {p0 .. p0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 442
    new-array v2, v3, [Ljava/lang/Class;

    const-class v3, Ljava/io/File;

    aput-object v3, v2, v6

    const-string/jumbo v3, "setOutputApk"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array/range {p1 .. p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 443
    new-array v2, v6, [Ljava/lang/Class;

    invoke-virtual {v0, v9, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 444
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string/jumbo v2, "sign"

    new-array v3, v6, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v6, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static writeLEInt(Ljava/io/DataOutputStream;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    and-int/lit16 v0, p1, 0xff

    .line 310
    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    ushr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    .line 311
    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    ushr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 312
    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    ushr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    .line 313
    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeByte(I)V

    return-void
.end method

.method private static writeLEShort(Ljava/io/DataOutputStream;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    and-int/lit16 v0, p1, 0xff

    .line 317
    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    ushr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    .line 318
    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeByte(I)V

    return-void
.end method
