.class public Lcn/mhook/npatch/IoKiller;
.super Ljava/lang/Object;
.source "IoKiller.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/npatch/IoKiller$Progress;,
        Lcn/mhook/npatch/IoKiller$Options;
    }
.end annotation


# static fields
.field private static final ASSET_DIR:Ljava/lang/String; = "assets/mhook_killer"

.field private static final KILLER_DEX:Ljava/lang/String; = "killer-dex.jar"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addAssets(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/io/File;Z)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    .line 211
    new-instance v2, Ljava/io/File;

    const-string v3, "config.txt"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v2

    .line 212
    new-instance v3, Ljava/io/File;

    const-string v4, "app_class.txt"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v0

    .line 213
    new-instance v3, Ljava/util/zip/ZipFile;

    move-object/from16 v4, p0

    invoke-direct {v3, v4}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 214
    :try_start_0
    new-instance v4, Ljava/util/zip/ZipOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    move-object/from16 v6, p1

    invoke-direct {v5, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    const/high16 v5, 0x10000

    .line 215
    :try_start_1
    new-array v5, v5, [B

    .line 216
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    const/4 v8, -0x1

    const/16 v9, 0x8

    const/4 v10, 0x0

    if-eqz v7, :cond_7

    .line 217
    invoke-interface {v6}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/zip/ZipEntry;

    .line 218
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    .line 220
    const-string v12, "META-INF/"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1

    const-string v12, ".SF"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_0

    const-string v12, ".RSA"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_0

    const-string v12, ".DSA"

    .line 221
    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_0

    const-string v12, ".EC"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_0

    const-string v12, "META-INF/MANIFEST.MF"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    goto :goto_0

    .line 225
    :cond_1
    const-string v12, "assets/mt_killer/"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 226
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "assets/mhook_killer"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "assets/mt_killer"

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    invoke-virtual {v11, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 228
    :cond_2
    new-instance v12, Ljava/util/zip/ZipEntry;

    invoke-direct {v12, v11}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 229
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v11

    if-nez v11, :cond_3

    .line 230
    invoke-virtual {v12, v10}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 231
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 232
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 233
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_1

    .line 235
    :cond_3
    invoke-virtual {v12, v9}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 237
    :goto_1
    invoke-virtual {v4, v12}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 238
    invoke-virtual {v3, v7}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 240
    :goto_2
    :try_start_2
    invoke-virtual {v7, v5}, Ljava/io/InputStream;->read([B)I

    move-result v9

    if-eq v9, v8, :cond_4

    invoke-virtual {v4, v5, v10, v9}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :cond_4
    if-eqz v7, :cond_5

    .line 241
    :try_start_3
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    .line 242
    :cond_5
    invoke-virtual {v4}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v7, :cond_6

    .line 238
    :try_start_4
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_3
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 246
    :cond_7
    const-string v6, "assets/origin9.apk"

    const/4 v7, 0x2

    const/4 v11, 0x1

    if-eqz p4, :cond_8

    .line 247
    :try_start_6
    new-array v12, v11, [Ljava/lang/String;

    aput-object v6, v12, v10

    goto :goto_4

    .line 248
    :cond_8
    new-array v12, v7, [Ljava/lang/String;

    aput-object v6, v12, v10

    const-string v6, "assets/mhook_killer/origin9.apk"

    aput-object v6, v12, v11

    .line 249
    :goto_4
    array-length v6, v12

    move v13, v10

    :goto_5
    if-ge v13, v6, :cond_c

    aget-object v14, v12, v13

    .line 250
    new-instance v15, Ljava/util/zip/ZipEntry;

    invoke-direct {v15, v14}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    if-eqz p4, :cond_a

    .line 252
    invoke-virtual {v15, v10}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    move/from16 p0, v11

    move-object v14, v12

    .line 253
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v11

    invoke-virtual {v15, v11, v12}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 254
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v11

    invoke-virtual {v15, v11, v12}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 255
    new-instance v11, Ljava/util/zip/CRC32;

    invoke-direct {v11}, Ljava/util/zip/CRC32;-><init>()V

    .line 256
    new-instance v12, Ljava/io/FileInputStream;

    invoke-direct {v12, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 258
    :goto_6
    :try_start_7
    invoke-virtual {v12, v5}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-eq v7, v8, :cond_9

    invoke-virtual {v11, v5, v10, v7}, Ljava/util/zip/CRC32;->update([BII)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_6

    .line 259
    :cond_9
    :try_start_8
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V

    .line 260
    invoke-virtual {v11}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v11

    invoke-virtual {v15, v11, v12}, Ljava/util/zip/ZipEntry;->setCrc(J)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto :goto_8

    :catchall_2
    move-exception v0

    move-object v1, v0

    .line 256
    :try_start_9
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception v0

    :try_start_a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw v1

    :cond_a
    move/from16 p0, v11

    move-object v14, v12

    .line 262
    invoke-virtual {v15, v9}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 264
    :goto_8
    invoke-virtual {v4, v15}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 265
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 267
    :goto_9
    :try_start_b
    invoke-virtual {v7, v5}, Ljava/io/InputStream;->read([B)I

    move-result v11

    if-eq v11, v8, :cond_b

    invoke-virtual {v4, v5, v10, v11}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_9

    .line 268
    :cond_b
    :try_start_c
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    .line 269
    invoke-virtual {v4}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    add-int/lit8 v13, v13, 0x1

    move/from16 v11, p0

    move-object v12, v14

    const/4 v7, 0x2

    goto :goto_5

    :catchall_4
    move-exception v0

    move-object v1, v0

    .line 265
    :try_start_d
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_a

    :catchall_5
    move-exception v0

    :try_start_e
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_a
    throw v1

    :cond_c
    move/from16 p0, v11

    .line 271
    filled-new-array {v2, v0}, [[B

    move-result-object v0

    const/4 v1, 0x2

    .line 272
    new-array v2, v1, [Ljava/lang/String;

    const-string v5, "assets/mhook_killer/config.txt"

    aput-object v5, v2, v10

    const-string v5, "assets/mhook_killer/app_class.txt"

    aput-object v5, v2, p0

    :goto_b
    if-ge v10, v1, :cond_d

    .line 274
    new-instance v5, Ljava/util/zip/ZipEntry;

    aget-object v6, v2, v10

    invoke-direct {v5, v6}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 275
    invoke-virtual {v5, v9}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 276
    invoke-virtual {v4, v5}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 277
    aget-object v5, v0, v10

    invoke-virtual {v4, v5}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 278
    invoke-virtual {v4}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    add-int/lit8 v10, v10, 0x1

    goto :goto_b

    .line 280
    :cond_d
    :try_start_f
    invoke-virtual {v4}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V

    return-void

    :catchall_6
    move-exception v0

    move-object v1, v0

    .line 213
    :try_start_10
    invoke-virtual {v4}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    goto :goto_c

    :catchall_7
    move-exception v0

    :try_start_11
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_c
    throw v1
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    :catchall_8
    move-exception v0

    move-object v1, v0

    :try_start_12
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    goto :goto_d

    :catchall_9
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d
    throw v1
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 376
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 377
    :try_start_0
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 p1, 0x10000

    .line 378
    :try_start_1
    new-array p1, p1, [B

    .line 380
    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v1}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 381
    :cond_0
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    .line 376
    :try_start_3
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
.end method

.method private static extractSig(Landroid/content/Context;Ljava/io/File;)[B
    .locals 1

    .line 285
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 286
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x40

    .line 285
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 287
    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz p1, :cond_0

    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length p1, p1

    if-lez p1, :cond_0

    .line 288
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 p1, 0x0

    aget-object p0, p0, p1

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static p(Lcn/mhook/npatch/IoKiller$Progress;Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 32
    invoke-interface {p0, p1}, Lcn/mhook/npatch/IoKiller$Progress;->log(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static patch(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/io/File;)Ljava/io/File;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    new-instance v0, Lcn/mhook/npatch/IoKiller$Options;

    invoke-direct {v0}, Lcn/mhook/npatch/IoKiller$Options;-><init>()V

    invoke-static {p0, p1, p2, p3, v0}, Lcn/mhook/npatch/IoKiller;->patch(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/IoKiller$Options;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static patch(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/IoKiller$Options;)Ljava/io/File;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v5, 0x0

    .line 50
    const-string v6, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v6}, Lcn/mhook/npatch/IoKiller;->patch(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/IoKiller$Options;ZLjava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static patch(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/IoKiller$Options;ZLjava/lang/String;)Ljava/io/File;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move-object v6, p6

    .line 55
    invoke-static/range {v0 .. v7}, Lcn/mhook/npatch/IoKiller;->patch(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/IoKiller$Options;ZLjava/lang/String;Lcn/mhook/npatch/IoKiller$Progress;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static patch(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/IoKiller$Options;ZLjava/lang/String;Lcn/mhook/npatch/IoKiller$Progress;)Ljava/io/File;
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move/from16 v0, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    .line 60
    const-string v6, "UTF-8"

    const-string v7, "  [1/6] \u89e3\u538b killer-dex.jar \u5230\u5de5\u4f5c\u533a..."

    invoke-static {v5, v7}, Lcn/mhook/npatch/IoKiller;->p(Lcn/mhook/npatch/IoKiller$Progress;Ljava/lang/String;)V

    .line 61
    new-instance v7, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v8

    const-string v9, "killer_dex"

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 62
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    const/4 v9, 0x0

    if-eqz v8, :cond_0

    .line 63
    invoke-virtual {v7}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v8

    if-eqz v8, :cond_0

    .line 64
    array-length v10, v8

    move v11, v9

    :goto_0
    if-ge v11, v10, :cond_0

    aget-object v12, v8, v11

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 66
    :cond_0
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_1

    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    .line 67
    :cond_1
    new-instance v8, Ljava/io/File;

    const-string v10, "killer-dex.jar"

    invoke-direct {v8, v7, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 68
    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    invoke-virtual {v7, v10}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v7

    .line 69
    :try_start_0
    new-instance v10, Ljava/io/FileOutputStream;

    invoke-direct {v10, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_13

    const/high16 v11, 0x10000

    .line 70
    :try_start_1
    new-array v12, v11, [B

    .line 72
    :goto_1
    invoke-virtual {v7, v12}, Ljava/io/InputStream;->read([B)I

    move-result v13

    const/4 v14, -0x1

    if-eq v13, v14, :cond_2

    invoke-virtual {v10, v12, v9, v13}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_11

    goto :goto_1

    .line 73
    :cond_2
    :try_start_2
    invoke-virtual {v10}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_13

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    .line 74
    :cond_3
    invoke-virtual {v8, v9}, Ljava/io/File;->setWritable(Z)Z

    const/4 v7, 0x1

    .line 75
    invoke-virtual {v8, v7, v9}, Ljava/io/File;->setReadable(ZZ)Z

    .line 76
    new-instance v10, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v12

    const-string v13, "killer_opt"

    invoke-direct {v10, v12, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 77
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v12

    if-nez v12, :cond_4

    invoke-virtual {v10}, Ljava/io/File;->mkdirs()Z

    .line 78
    :cond_4
    new-instance v12, Ldalvik/system/DexClassLoader;

    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v13

    const/4 v15, 0x0

    invoke-direct {v12, v8, v10, v15, v13}, Ldalvik/system/DexClassLoader;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)V

    .line 80
    const-string v8, "  [2/6] \u89e3\u6790\u76ee\u6807 APK \u7684 Application \u7c7b..."

    invoke-static {v5, v8}, Lcn/mhook/npatch/IoKiller;->p(Lcn/mhook/npatch/IoKiller$Progress;Ljava/lang/String;)V

    .line 81
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    .line 82
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    .line 81
    invoke-virtual {v8, v10, v7}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v8

    if-eqz v8, :cond_5

    .line 83
    iget-object v10, v8, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v10, :cond_5

    iget-object v8, v8, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v8, v8, Landroid/content/pm/ApplicationInfo;->className:Ljava/lang/String;

    goto :goto_2

    :cond_5
    move-object v8, v15

    :goto_2
    if-eqz v8, :cond_1c

    .line 90
    const-string v10, ".apk"

    if-nez v0, :cond_7

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_6

    goto :goto_3

    :cond_6
    move-object/from16 v13, p1

    move/from16 v16, v7

    move/from16 v17, v9

    move-object/from16 v18, v12

    move-object v7, v13

    goto :goto_4

    .line 91
    :cond_7
    :goto_3
    const-string v13, "  [3/6] \u6253 manifest \u8865\u4e01\uff08debuggable/shareUserId\uff09..."

    invoke-static {v5, v13}, Lcn/mhook/npatch/IoKiller;->p(Lcn/mhook/npatch/IoKiller$Progress;Ljava/lang/String;)V

    .line 92
    new-instance v13, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v15

    move/from16 v16, v7

    new-instance v7, Ljava/lang/StringBuilder;

    move/from16 v17, v9

    const-string v9, "io_manifest_"

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v18, v12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v13, v15, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v7, p1

    .line 93
    invoke-static {v7, v13, v0, v4}, Lcn/mhook/npatch/IoKiller;->patchManifest(Ljava/io/File;Ljava/io/File;ZLjava/lang/String;)V

    .line 97
    :goto_4
    new-instance v4, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v11, "io_stage"

    invoke-direct {v4, v0, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 98
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 99
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 100
    array-length v11, v0

    move/from16 v12, v17

    :goto_5
    if-ge v12, v11, :cond_8

    aget-object v15, v0, v12

    invoke-virtual {v15}, Ljava/io/File;->delete()Z

    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 102
    :cond_8
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 103
    new-instance v0, Ljava/io/File;

    const-string v11, "lib"

    invoke-direct {v0, v4, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 105
    const-string v0, "  [4/6] \u63d0\u53d6\u539f\u7248\u7b7e\u540d sig.bin + \u6ce8\u5165\u8d44\u6e90..."

    invoke-static {v5, v0}, Lcn/mhook/npatch/IoKiller;->p(Lcn/mhook/npatch/IoKiller$Progress;Ljava/lang/String;)V

    if-eqz p2, :cond_9

    .line 106
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_9

    move-object/from16 v7, p2

    .line 108
    :cond_9
    invoke-static {v1, v7}, Lcn/mhook/npatch/IoKiller;->extractSig(Landroid/content/Context;Ljava/io/File;)[B

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 109
    array-length v11, v0

    if-eqz v11, :cond_1b

    .line 112
    new-instance v11, Ljava/io/FileOutputStream;

    new-instance v12, Ljava/io/File;

    const-string/jumbo v15, "sig.bin"

    invoke-direct {v12, v4, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v11, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 113
    :try_start_3
    invoke-virtual {v11, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_f

    .line 114
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V

    .line 116
    new-instance v11, Ljava/io/FileOutputStream;

    new-instance v0, Ljava/io/File;

    const-string v12, "app_class.txt"

    invoke-direct {v0, v4, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v11, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 117
    :try_start_4
    invoke-virtual {v8, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_d

    .line 118
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 121
    iget-boolean v11, v3, Lcn/mhook/npatch/IoKiller$Options;->creator:Z

    if-eqz v11, :cond_a

    const-string v11, "creator,"

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    :cond_a
    iget-boolean v11, v3, Lcn/mhook/npatch/IoKiller$Options;->io:Z

    if-eqz v11, :cond_b

    const-string v11, "io,"

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    :cond_b
    iget-boolean v11, v3, Lcn/mhook/npatch/IoKiller$Options;->ibinder:Z

    if-eqz v11, :cond_c

    const-string v11, "ibinder,"

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    :cond_c
    new-instance v11, Ljava/io/FileOutputStream;

    new-instance v12, Ljava/io/File;

    const-string v15, "config.txt"

    invoke-direct {v12, v4, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v11, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 125
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_b

    .line 126
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V

    const/4 v6, 0x4

    .line 127
    new-array v11, v6, [Ljava/lang/String;

    const-string v0, "arm64-v8a"

    aput-object v0, v11, v17

    const-string v0, "armeabi-v7a"

    aput-object v0, v11, v16

    const-string/jumbo v0, "x86"

    const/4 v12, 0x2

    aput-object v0, v11, v12

    const-string/jumbo v0, "x86_64"

    const/4 v15, 0x3

    aput-object v0, v11, v15

    move/from16 v9, v17

    :goto_6
    if-ge v9, v6, :cond_10

    .line 128
    aget-object v0, v11, v9

    move/from16 p1, v6

    .line 129
    new-instance v6, Ljava/io/File;

    move/from16 p2, v15

    new-instance v15, Ljava/lang/StringBuilder;

    move/from16 p5, v12

    const-string v12, "lib/"

    invoke-direct {v15, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v6, v4, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 130
    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    .line 131
    :try_start_6
    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v12

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "killer_libs/"

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v14, ".so"

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v12
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 132
    :try_start_7
    new-instance v14, Ljava/io/FileOutputStream;

    new-instance v0, Ljava/io/File;

    const-string v15, "libSignatureKiller9.so"

    invoke-direct {v0, v6, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v14, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    const/high16 v6, 0x10000

    .line 133
    :try_start_8
    new-array v0, v6, [B

    .line 135
    :goto_7
    invoke-virtual {v12, v0}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v15, -0x1

    if-eq v6, v15, :cond_d

    move/from16 v15, v17

    invoke-virtual {v14, v0, v15, v6}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    const/16 v17, 0x0

    goto :goto_7

    .line 136
    :cond_d
    :try_start_9
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    if-eqz v12, :cond_f

    :try_start_a
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_a

    :catchall_0
    move-exception v0

    move-object v6, v0

    .line 131
    :try_start_b
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception v0

    :try_start_c
    invoke-virtual {v6, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8
    throw v6
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    :catchall_2
    move-exception v0

    move-object v6, v0

    if-eqz v12, :cond_e

    :try_start_d
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    goto :goto_9

    :catchall_3
    move-exception v0

    :try_start_e
    invoke-virtual {v6, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e
    :goto_9
    throw v6
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    :catchall_4
    :cond_f
    :goto_a
    add-int/lit8 v9, v9, 0x1

    move/from16 v6, p1

    move/from16 v15, p2

    move/from16 v12, p5

    const/4 v14, -0x1

    const/16 v17, 0x0

    goto/16 :goto_6

    :cond_10
    move/from16 p1, v6

    move/from16 p5, v12

    move/from16 p2, v15

    .line 139
    new-instance v0, Ljava/io/File;

    const-string v6, "killer-app.dex"

    invoke-direct {v0, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 140
    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v9

    invoke-virtual {v9, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    .line 141
    :try_start_f
    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    const/high16 v11, 0x10000

    .line 142
    :try_start_10
    new-array v11, v11, [B

    .line 144
    :goto_b
    invoke-virtual {v6, v11}, Ljava/io/InputStream;->read([B)I

    move-result v12

    const/4 v15, -0x1

    if-eq v12, v15, :cond_11

    const/4 v14, 0x0

    invoke-virtual {v9, v11, v14, v12}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    goto :goto_b

    .line 145
    :cond_11
    :try_start_11
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    if-eqz v6, :cond_12

    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 147
    :cond_12
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_13

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 148
    :cond_13
    new-instance v6, Ljava/io/File;

    const-string v9, "io_unsigned.apk"

    invoke-direct {v6, v2, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 149
    const-string v9, "mt.killer.KillerEngine"

    move/from16 v12, v16

    move-object/from16 v11, v18

    invoke-static {v9, v12, v11}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v9

    const/4 v11, 0x5

    .line 150
    new-array v11, v11, [Ljava/lang/Class;

    const-class v14, Ljava/lang/String;

    const/16 v17, 0x0

    aput-object v14, v11, v17

    const-class v14, Ljava/lang/String;

    aput-object v14, v11, v12

    const-class v12, Ljava/lang/String;

    aput-object v12, v11, p5

    const-class v12, Ljava/lang/String;

    aput-object v12, v11, p2

    const-class v12, Ljava/lang/String;

    aput-object v12, v11, p1

    const-string v12, "injectKiller"

    invoke-virtual {v9, v12, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 154
    :try_start_12
    const-string v11, "  [5/6] killer \u6ce8\u5165\uff08dex\u5408\u5e76 + Application\u6539\u5199 + \u5185\u5d4c sig/libs\uff09..."

    invoke-static {v5, v11}, Lcn/mhook/npatch/IoKiller;->p(Lcn/mhook/npatch/IoKiller$Progress;Ljava/lang/String;)V

    .line 155
    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    .line 156
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    filled-new-array {v11, v12, v8, v0, v13}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v11, 0x0

    .line 155
    invoke-virtual {v9, v11, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_12
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_12 .. :try_end_12} :catch_0

    if-lez v0, :cond_18

    .line 167
    new-instance v0, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "io_assets_"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v2, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 168
    const-string v8, "  \u8ffd\u52a0\u8fd0\u884c\u65f6\u8d44\u4ea7 mhook_killer/{origin.apk,config.txt,app_class.txt}\uff08origin \u6d41\u5f0f\u5d4c\u5165\uff09..."

    invoke-static {v5, v8}, Lcn/mhook/npatch/IoKiller;->p(Lcn/mhook/npatch/IoKiller$Progress;Ljava/lang/String;)V

    .line 169
    iget-boolean v8, v3, Lcn/mhook/npatch/IoKiller$Options;->reuse:Z

    invoke-static {v6, v0, v4, v7, v8}, Lcn/mhook/npatch/IoKiller;->addAssets(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/io/File;Z)V

    .line 170
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "  \u8d44\u4ea7\u5d4c\u5165\u5b8c\u6210: "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v11, 0x400

    div-long/2addr v7, v11

    div-long/2addr v7, v11

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " MB"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcn/mhook/npatch/IoKiller;->p(Lcn/mhook/npatch/IoKiller$Progress;Ljava/lang/String;)V

    .line 172
    iget-boolean v3, v3, Lcn/mhook/npatch/IoKiller$Options;->reuse:Z

    if-eqz v3, :cond_17

    .line 174
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "io_opt_"

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 175
    const-string v2, "  [6/6] \u6570\u636e\u590d\u7528\u4f18\u5316\uff08\u4f53\u79ef\u53bb\u91cd\uff0c\u5927\u5305\u9700\u7b49\u5f85\uff09..."

    invoke-static {v5, v2}, Lcn/mhook/npatch/IoKiller;->p(Lcn/mhook/npatch/IoKiller$Progress;Ljava/lang/String;)V

    .line 176
    const-string v2, "assets/origin9.apk"

    const/4 v14, 0x0

    invoke-static {v0, v3, v2, v14}, Lbin/zip/DataMultiplexing;->optimize(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)V

    .line 177
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "  \u4f18\u5316\u5b8c\u6210: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v7

    div-long/2addr v7, v11

    div-long/2addr v7, v11

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " MB\uff08\u539f "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v7

    div-long/2addr v7, v11

    div-long/2addr v7, v11

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " MB\uff09"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lcn/mhook/npatch/IoKiller;->p(Lcn/mhook/npatch/IoKiller$Progress;Ljava/lang/String;)V

    .line 178
    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v7, "mhook_cert.der"

    invoke-direct {v2, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 179
    new-instance v4, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v8

    const-string v9, "mhook_key.pk8"

    invoke-direct {v4, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 180
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_14

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_16

    .line 181
    :cond_14
    invoke-static {v1, v7}, Lcn/mhook/npatch/IoKiller;->readAssetBytes(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v7

    invoke-static {v1, v9}, Lcn/mhook/npatch/IoKiller;->readAssetBytes(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v1

    filled-new-array {v7, v1}, [[B

    move-result-object v1

    move/from16 v7, p5

    .line 182
    new-array v8, v7, [Ljava/io/File;

    const/16 v17, 0x0

    aput-object v2, v8, v17

    const/16 v16, 0x1

    aput-object v4, v8, v16

    const/4 v9, 0x0

    :goto_c
    if-ge v9, v7, :cond_16

    .line 184
    aget-object v10, v1, v9

    if-nez v10, :cond_15

    goto :goto_d

    .line 185
    :cond_15
    new-instance v10, Ljava/io/FileOutputStream;

    aget-object v11, v8, v9

    invoke-direct {v10, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 186
    :try_start_13
    aget-object v11, v1, v9

    invoke-virtual {v10, v11}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    .line 187
    invoke-virtual {v10}, Ljava/io/FileOutputStream;->close()V

    :goto_d
    add-int/lit8 v9, v9, 0x1

    goto :goto_c

    :catchall_5
    move-exception v0

    move-object v1, v0

    .line 185
    :try_start_14
    invoke-virtual {v10}, Ljava/io/FileOutputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_6

    goto :goto_e

    :catchall_6
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e
    throw v1

    .line 190
    :cond_16
    const-string v1, "  \u6b63\u5728 V2/V3 \u7b7e\u540d\uff08\u5185\u7f6e mhook \u8bc1\u4e66\uff09..."

    invoke-static {v5, v1}, Lcn/mhook/npatch/IoKiller;->p(Lcn/mhook/npatch/IoKiller$Progress;Ljava/lang/String;)V

    .line 191
    new-instance v1, Lcn/mhook/npatch/DerSignatureKey;

    invoke-direct {v1, v2, v4}, Lcn/mhook/npatch/DerSignatureKey;-><init>(Ljava/io/File;Ljava/io/File;)V

    const/4 v12, 0x1

    invoke-static {v3, v1, v12, v12}, Lbin/mt/apksign/V2V3SchemeSigner;->sign(Ljava/io/File;Lbin/mt/apksign/key/SignatureKey;ZZ)V

    .line 193
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 194
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-object v3

    .line 198
    :cond_17
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v8, "io_killed_"

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v14, 0x0

    .line 199
    invoke-static {v1, v0, v3, v14}, Lcn/mhook/npatch/NpatchDeFingerprint;->process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Z)Ljava/io/File;

    .line 200
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  \u7b7e\u540d\u5b8c\u6210: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v8

    div-long/2addr v8, v11

    div-long/2addr v8, v11

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lcn/mhook/npatch/IoKiller;->p(Lcn/mhook/npatch/IoKiller$Progress;Ljava/lang/String;)V

    .line 201
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 202
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-object v3

    .line 163
    :cond_18
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Application class not found: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception v0

    .line 158
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_19

    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    .line 159
    :cond_19
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 160
    new-instance v2, Ljava/lang/Exception;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catchall_7
    move-exception v0

    move-object v1, v0

    .line 140
    :try_start_15
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_8

    goto :goto_f

    :catchall_8
    move-exception v0

    :try_start_16
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_f
    throw v1
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_9

    :catchall_9
    move-exception v0

    move-object v1, v0

    if-eqz v6, :cond_1a

    :try_start_17
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_a

    goto :goto_10

    :catchall_a
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1a
    :goto_10
    throw v1

    :catchall_b
    move-exception v0

    move-object v1, v0

    .line 124
    :try_start_18
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_c

    goto :goto_11

    :catchall_c
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_11
    throw v1

    :catchall_d
    move-exception v0

    move-object v1, v0

    .line 116
    :try_start_19
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_e

    goto :goto_12

    :catchall_e
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_12
    throw v1

    :catchall_f
    move-exception v0

    move-object v1, v0

    .line 112
    :try_start_1a
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_10

    goto :goto_13

    :catchall_10
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_13
    throw v1

    .line 110
    :cond_1b
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "cannot extract original signature (provide original APK)"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 85
    :cond_1c
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "target APK has no declared Application, cannot inject"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_11
    move-exception v0

    move-object v1, v0

    .line 68
    :try_start_1b
    invoke-virtual {v10}, Ljava/io/FileOutputStream;->close()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_12

    goto :goto_14

    :catchall_12
    move-exception v0

    :try_start_1c
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_14
    throw v1
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_13

    :catchall_13
    move-exception v0

    move-object v1, v0

    if-eqz v7, :cond_1d

    :try_start_1d
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_14

    goto :goto_15

    :catchall_14
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1d
    :goto_15
    throw v1
.end method

.method private static patchManifest(Ljava/io/File;Ljava/io/File;ZLjava/lang/String;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 297
    const-string v0, "AndroidManifest.xml"

    .line 298
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 300
    :try_start_0
    invoke-virtual {v1, v0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v2

    const/4 v3, -0x1

    const/high16 v4, 0x10000

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-eqz v2, :cond_3

    .line 302
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 303
    invoke-virtual {v1, v2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    .line 304
    :try_start_1
    new-array v8, v4, [B

    .line 306
    :goto_0
    invoke-virtual {v2, v8}, Ljava/io/InputStream;->read([B)I

    move-result v9

    if-eq v9, v3, :cond_0

    invoke-virtual {v7, v8, v5, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_0
    if-eqz v2, :cond_1

    .line 307
    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 308
    :cond_1
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_8

    move-object v7, v2

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object p0, v0

    if-eqz v2, :cond_2

    .line 303
    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_8

    :cond_3
    move-object v7, v6

    .line 311
    :goto_2
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    if-eqz v7, :cond_e

    if-eqz p2, :cond_4

    const/4 v11, 0x1

    const/4 v12, 0x0

    .line 316
    const-string v8, "application"

    const-string v9, "debuggable"

    const/16 v10, 0x12

    invoke-static/range {v7 .. v12}, Lcn/mhook/npatch/AxmlPatch;->setAttribute([BLjava/lang/String;Ljava/lang/String;IILjava/lang/String;)[B

    move-result-object v7

    :cond_4
    move-object v8, v7

    if-eqz p3, :cond_5

    .line 319
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    const/4 v11, 0x3

    const/4 v12, 0x0

    .line 320
    const-string v9, "manifest"

    const-string/jumbo v10, "shareUserId"

    move-object/from16 v13, p3

    invoke-static/range {v8 .. v13}, Lcn/mhook/npatch/AxmlPatch;->setAttribute([BLjava/lang/String;Ljava/lang/String;IILjava/lang/String;)[B

    move-result-object v8

    .line 325
    :cond_5
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 326
    :try_start_5
    new-instance p0, Ljava/util/zip/ZipOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v2}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 327
    :try_start_6
    new-array v2, v4, [B

    .line 328
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-eqz v7, :cond_d

    .line 329
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/zip/ZipEntry;

    .line 330
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    .line 332
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    move-object v10, v8

    goto :goto_4

    :cond_6
    move-object v10, v6

    .line 333
    :goto_4
    new-instance v11, Ljava/util/zip/ZipEntry;

    invoke-direct {v11, v9}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    if-eqz v10, :cond_7

    .line 335
    invoke-virtual {v11, v5}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 336
    array-length v9, v10

    int-to-long v12, v9

    invoke-virtual {v11, v12, v13}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 337
    array-length v9, v10

    int-to-long v12, v9

    invoke-virtual {v11, v12, v13}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 338
    new-instance v9, Ljava/util/zip/CRC32;

    invoke-direct {v9}, Ljava/util/zip/CRC32;-><init>()V

    .line 339
    invoke-virtual {v9, v10}, Ljava/util/zip/CRC32;->update([B)V

    .line 340
    invoke-virtual {v9}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_5

    .line 341
    :cond_7
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v9

    if-nez v9, :cond_8

    .line 342
    invoke-virtual {v11, v5}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 343
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 344
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 345
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_5

    :cond_8
    const/16 v9, 0x8

    .line 347
    invoke-virtual {v11, v9}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 349
    :goto_5
    invoke-virtual {p0, v11}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    if-eqz v10, :cond_9

    .line 351
    invoke-virtual {p0, v10}, Ljava/util/zip/ZipOutputStream;->write([B)V

    goto :goto_7

    .line 353
    :cond_9
    invoke-virtual {v1, v7}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 355
    :goto_6
    :try_start_7
    invoke-virtual {v7, v2}, Ljava/io/InputStream;->read([B)I

    move-result v9

    if-eq v9, v3, :cond_a

    invoke-virtual {p0, v2, v5, v9}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_6

    :cond_a
    if-eqz v7, :cond_b

    .line 356
    :try_start_8
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    .line 358
    :cond_b
    :goto_7
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto/16 :goto_3

    :catchall_2
    move-exception v0

    move-object v2, v0

    if-eqz v7, :cond_c

    .line 353
    :try_start_9
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_8

    :catchall_3
    move-exception v0

    :try_start_a
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_8
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 360
    :cond_d
    :try_start_b
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    return-void

    :catchall_4
    move-exception v0

    move-object v2, v0

    .line 325
    :try_start_c
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    goto :goto_9

    :catchall_5
    move-exception v0

    move-object p0, v0

    :try_start_d
    invoke-virtual {v2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    :catchall_6
    move-exception v0

    move-object p0, v0

    :try_start_e
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    goto :goto_a

    :catchall_7
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_a
    throw p0

    .line 313
    :cond_e
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "no AndroidManifest.xml"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_8
    move-exception v0

    move-object p0, v0

    .line 311
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    .line 312
    throw p0
.end method

.method private static readAssetBytes(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 3

    .line 364
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 365
    :try_start_1
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 v0, 0x10000

    .line 366
    :try_start_2
    new-array v0, v0, [B

    .line 368
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 369
    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 370
    :try_start_3
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p0, :cond_1

    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :cond_1
    return-object v0

    :catchall_0
    move-exception v0

    .line 364
    :try_start_5
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_2

    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    :try_start_8
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    const/4 p0, 0x0

    return-object p0
.end method
