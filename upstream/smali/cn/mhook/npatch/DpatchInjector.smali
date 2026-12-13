.class public Lcn/mhook/npatch/DpatchInjector;
.super Ljava/lang/Object;
.source "DpatchInjector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/npatch/DpatchInjector$Progress;
    }
.end annotation


# static fields
.field private static final APP_FACTORY:Ljava/lang/String; = "com.pandora.core.AppFactory"

.field private static final ATTR_APP_COMPONENT_FACTORY:I = 0x1010399

.field private static final BASE_APK_ENTRY:Ljava/lang/String; = "assets/base.apk"

.field private static final DATA_TYPE:Ljava/lang/String; = "Lcom/pandora/core/AppFactory$DATA;"

.field private static final FACTORY_TYPE:Ljava/lang/String; = "Lcom/pandora/core/AppFactory;"

.field private static final PANDORA_DEX_ASSET:Ljava/lang/String; = "dpatch/pandora_loader.dex"

.field private static final PANDORA_SO_ASSET:Ljava/lang/String; = "dpatch/libpandora.so"

.field private static final PANDORA_SO_ENTRY:Ljava/lang/String; = "assets/libpandora.so"

.field private static final SIGNATURE_FIELD:Ljava/lang/String; = "signatureData"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static archiveSignature(Landroid/content/Context;Ljava/io/File;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 258
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    .line 259
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/high16 v0, 0x8000000

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 261
    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz p1, :cond_1

    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    .line 262
    invoke-virtual {p1}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    .line 263
    invoke-virtual {p1}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p1

    array-length p1, p1

    if-lez p1, :cond_1

    .line 264
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    aget-object p0, p0, v2

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0

    return-object p0

    .line 268
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x40

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 270
    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz p1, :cond_1

    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length p1, p1

    if-lez p1, :cond_1

    .line 271
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    aget-object p0, p0, v2

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static contains([B[B)Z
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    .line 246
    :goto_0
    array-length v2, p1

    add-int/2addr v2, v1

    array-length v3, p0

    if-gt v2, v3, :cond_2

    move v2, v0

    .line 247
    :goto_1
    array-length v3, p1

    if-ge v2, v3, :cond_1

    add-int v3, v1, v2

    .line 248
    aget-byte v3, p0, v3

    aget-byte v4, p1, v2

    if-eq v3, v4, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 324
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 325
    :try_start_0
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 p1, 0x10000

    .line 326
    :try_start_1
    new-array p1, p1, [B

    .line 328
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

    .line 329
    :cond_0
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    .line 324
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

.method private static deleteRec(Ljava/io/File;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 372
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 373
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcn/mhook/npatch/DpatchInjector;->deleteRec(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 374
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method public static process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/DpatchInjector$Progress;)Ljava/io/File;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 59
    invoke-static {p0, p1, p2, p3, v0}, Lcn/mhook/npatch/DpatchInjector;->process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/DpatchInjector$Progress;Z)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/DpatchInjector$Progress;Z)Ljava/io/File;
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p3

    .line 63
    const-string v4, "mhook_key.pk8"

    const-string v5, "mhook_cert.der"

    const-string v6, "assets/base.apk"

    const-string v7, "AndroidManifest.xml"

    new-instance v8, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "dpatch_"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v9, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 64
    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    .line 67
    :try_start_0
    new-instance v9, Ljava/util/zip/ZipFile;

    invoke-direct {v9, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1a

    .line 68
    :try_start_1
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_17

    const-string v12, "classes\\d*\\.dex"

    if-eqz v11, :cond_2

    .line 69
    :try_start_2
    invoke-interface {v10}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/zip/ZipEntry;

    .line 70
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v13

    .line 71
    invoke-virtual {v13, v12}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_0

    goto :goto_0

    .line 72
    :cond_0
    invoke-virtual {v9, v11}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v11

    invoke-static {v11}, Lcn/mhook/npatch/DpatchInjector;->readAll(Ljava/io/InputStream;)[B

    move-result-object v11

    .line 73
    const-string v12, "Lcom/pandora/core/AppFactory;"

    const-string v13, "UTF-8"

    invoke-virtual {v12, v13}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v12

    invoke-static {v11, v12}, Lcn/mhook/npatch/DpatchInjector;->contains([B[B)Z

    move-result v11

    if-nez v11, :cond_1

    goto :goto_0

    .line 74
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "\u76ee\u6807 APK \u5df2\u5305\u542b com.pandora.core.AppFactory\uff08\u53ef\u80fd\u5df2\u6ce8\u5165\uff09"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object v4, v8

    goto/16 :goto_19

    .line 77
    :cond_2
    :try_start_3
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->close()V

    if-eqz v3, :cond_3

    .line 80
    const-string/jumbo v9, "\u8bfb\u53d6\u539f\u5305\u7b7e\u540d..."

    invoke-interface {v3, v9}, Lcn/mhook/npatch/DpatchInjector$Progress;->log(Ljava/lang/String;)V

    .line 81
    :cond_3
    invoke-static/range {p0 .. p1}, Lcn/mhook/npatch/DpatchInjector;->archiveSignature(Landroid/content/Context;Ljava/io/File;)[B

    move-result-object v9

    if-eqz v9, :cond_1e

    const/4 v10, 0x2

    .line 83
    invoke-static {v9, v10}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v10

    if-eqz v3, :cond_4

    .line 84
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "\u539f\u7b7e\u540d SHA-256: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-static {v9}, Lcn/mhook/npatch/DpatchInjector;->sha256hex([B)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v3, v9}, Lcn/mhook/npatch/DpatchInjector$Progress;->log(Ljava/lang/String;)V

    :cond_4
    if-eqz v3, :cond_5

    .line 87
    const-string/jumbo v9, "\u4fee\u6539 appComponentFactory -> com.pandora.core.AppFactory"

    invoke-interface {v3, v9}, Lcn/mhook/npatch/DpatchInjector$Progress;->log(Ljava/lang/String;)V

    .line 89
    :cond_5
    new-instance v9, Ljava/util/zip/ZipFile;

    invoke-direct {v9, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1a

    .line 90
    :try_start_4
    invoke-virtual {v9, v7}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v11

    if-eqz v11, :cond_1d

    .line 92
    invoke-virtual {v9, v11}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v11

    invoke-static {v11}, Lcn/mhook/npatch/DpatchInjector;->readAll(Ljava/io/InputStream;)[B

    move-result-object v13
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_15

    .line 93
    :try_start_5
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->close()V

    .line 94
    const-string v14, "application"

    const-string v15, "appComponentFactory"

    const-string v19, "com.pandora.core.AppFactory"

    const v16, 0x1010399

    const/16 v17, 0x3

    const/16 v18, -0x1

    invoke-static/range {v13 .. v19}, Lcn/mhook/npatch/AxmlPatch;->setAttributeById([BLjava/lang/String;Ljava/lang/String;IIILjava/lang/String;)[B

    move-result-object v9

    if-eqz v3, :cond_6

    .line 98
    const-string/jumbo v11, "\u6ce8\u5165 pandora_loader.dex\uff08\u5199\u5165\u539f\u7b7e\u540d\uff09..."

    invoke-interface {v3, v11}, Lcn/mhook/npatch/DpatchInjector$Progress;->log(Ljava/lang/String;)V

    .line 99
    :cond_6
    const-string v11, "dpatch/pandora_loader.dex"

    invoke-static {v0, v11}, Lcn/mhook/npatch/DpatchInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v11

    if-eqz v11, :cond_1c

    .line 101
    invoke-static {v11, v10}, Lcn/mhook/npatch/DpatchInjector;->writeSignatureToDex([BLjava/lang/String;)[B

    move-result-object v10

    .line 105
    new-instance v11, Ljava/util/zip/ZipFile;

    invoke-direct {v11, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1a

    .line 106
    :try_start_6
    invoke-virtual {v11}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v13

    const/4 v15, 0x0

    :goto_1
    invoke-interface {v13}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v16
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_12

    const-string v14, "classes.dex"

    move-object/from16 v18, v9

    if-eqz v16, :cond_a

    .line 107
    :try_start_7
    invoke-interface {v13}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/util/zip/ZipEntry;

    invoke-virtual/range {v16 .. v16}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    .line 108
    invoke-virtual {v9, v12}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_8

    .line 109
    invoke-virtual {v9, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_7

    const/4 v14, 0x1

    if-ge v15, v14, :cond_8

    move-object/from16 v16, v11

    const/4 v15, 0x1

    goto :goto_2

    .line 111
    :cond_7
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v14
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    add-int/lit8 v14, v14, -0x4

    move-object/from16 v16, v11

    const/4 v11, 0x7

    :try_start_8
    invoke-virtual {v9, v11, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    if-le v9, v15, :cond_9

    move v15, v9

    goto :goto_2

    :catchall_1
    move-exception v0

    goto :goto_3

    :cond_8
    move-object/from16 v16, v11

    :cond_9
    :goto_2
    move-object/from16 v11, v16

    move-object/from16 v9, v18

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object/from16 v16, v11

    :goto_3
    move-object v1, v0

    move-object v4, v8

    goto/16 :goto_15

    :cond_a
    move-object/from16 v16, v11

    .line 116
    :try_start_9
    invoke-virtual/range {v16 .. v16}, Ljava/util/zip/ZipFile;->close()V

    if-nez v15, :cond_b

    goto :goto_4

    .line 117
    :cond_b
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "classes"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v19, 0x1

    add-int/lit8 v15, v15, 0x1

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, ".dex"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    :goto_4
    if-eqz v3, :cond_c

    .line 120
    const-string/jumbo v9, "\u5d4c\u5165 libpandora.so (arm64) + base.apk..."

    invoke-interface {v3, v9}, Lcn/mhook/npatch/DpatchInjector$Progress;->log(Ljava/lang/String;)V

    .line 121
    :cond_c
    const-string v9, "dpatch/libpandora.so"

    invoke-static {v0, v9}, Lcn/mhook/npatch/DpatchInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v9

    if-eqz v9, :cond_1b

    .line 125
    new-instance v11, Ljava/io/File;

    const-string v12, "dpatch_stage.apk"

    invoke-direct {v11, v8, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 126
    new-instance v12, Ljava/util/zip/ZipFile;

    invoke-direct {v12, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1a

    .line 127
    :try_start_a
    new-instance v13, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;

    new-instance v15, Ljava/io/FileOutputStream;

    invoke-direct {v15, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v13, v15}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_10

    .line 128
    :try_start_b
    new-instance v15, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v15, v13}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_d

    move-object/from16 v16, v13

    const/high16 v13, 0x10000

    .line 129
    :try_start_c
    new-array v13, v13, [B

    .line 130
    invoke-virtual {v12}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v20

    :goto_5
    invoke-interface/range {v20 .. v20}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v21
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    if-eqz v21, :cond_14

    .line 131
    :try_start_d
    invoke-interface/range {v20 .. v20}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v2, v21

    check-cast v2, Ljava/util/zip/ZipEntry;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    move-object/from16 v21, v8

    .line 132
    :try_start_e
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v22, v11

    .line 133
    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    .line 134
    const-string v0, "meta-inf/"

    invoke-virtual {v11, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 135
    const-string v0, ".sf"

    invoke-virtual {v11, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, ".rsa"

    invoke-virtual {v11, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, ".dsa"

    .line 136
    invoke-virtual {v11, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, ".ec"

    invoke-virtual {v11, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, "meta-inf/manifest.mf"

    .line 137
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    :cond_d
    move-object/from16 v0, p0

    move-object/from16 v8, v21

    move-object/from16 v11, v22

    goto :goto_5

    .line 142
    :cond_e
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    move-object/from16 v0, v18

    goto :goto_6

    :cond_f
    const/4 v0, 0x0

    .line 143
    :goto_6
    new-instance v11, Ljava/util/zip/ZipEntry;

    invoke-direct {v11, v8}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    if-eqz v0, :cond_10

    move-object/from16 v23, v7

    const/4 v7, 0x0

    .line 145
    invoke-virtual {v11, v7}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 146
    array-length v7, v0

    move-object/from16 v24, v4

    move-object/from16 v25, v5

    int-to-long v4, v7

    invoke-virtual {v11, v4, v5}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 147
    array-length v4, v0

    int-to-long v4, v4

    invoke-virtual {v11, v4, v5}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 148
    new-instance v4, Ljava/util/zip/CRC32;

    invoke-direct {v4}, Ljava/util/zip/CRC32;-><init>()V

    .line 149
    invoke-virtual {v4, v0}, Ljava/util/zip/CRC32;->update([B)V

    .line 150
    invoke-virtual {v4}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v4

    invoke-virtual {v11, v4, v5}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_7

    :cond_10
    move-object/from16 v24, v4

    move-object/from16 v25, v5

    move-object/from16 v23, v7

    .line 151
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v4

    if-nez v4, :cond_11

    const/4 v7, 0x0

    .line 152
    invoke-virtual {v11, v7}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 153
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v4

    invoke-virtual {v11, v4, v5}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 154
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v4

    invoke-virtual {v11, v4, v5}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 155
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v4

    invoke-virtual {v11, v4, v5}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_7

    :cond_11
    const/16 v4, 0x8

    .line 157
    invoke-virtual {v11, v4}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 159
    :goto_7
    invoke-virtual/range {v16 .. v16}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->count()J

    move-result-wide v4

    invoke-static {v4, v5, v11, v8}, Lcn/mhook/npatch/ZipUtil;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 160
    invoke-virtual {v15, v11}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    if-eqz v0, :cond_12

    .line 162
    invoke-virtual {v15, v0}, Ljava/util/zip/ZipOutputStream;->write([B)V

    goto :goto_9

    .line 164
    :cond_12
    invoke-virtual {v12, v2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0

    .line 166
    :goto_8
    invoke-virtual {v0, v13}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v4, -0x1

    if-eq v2, v4, :cond_13

    const/4 v7, 0x0

    invoke-virtual {v15, v13, v7, v2}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_8

    .line 167
    :cond_13
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 169
    :goto_9
    invoke-virtual {v15}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    move-object/from16 v0, p0

    move-object/from16 v8, v21

    move-object/from16 v11, v22

    move-object/from16 v7, v23

    move-object/from16 v4, v24

    move-object/from16 v5, v25

    goto/16 :goto_5

    :catchall_3
    move-exception v0

    goto :goto_a

    :catchall_4
    move-exception v0

    move-object/from16 v21, v8

    :goto_a
    move-object v1, v0

    move-object/from16 v4, v21

    goto/16 :goto_f

    :cond_14
    move-object/from16 v24, v4

    move-object/from16 v25, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v11

    const/4 v0, 0x1

    .line 172
    :try_start_f
    invoke-static {v15, v14, v10, v0}, Lcn/mhook/npatch/DpatchInjector;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[BZ)V

    .line 174
    const-string v0, "assets/libpandora.so"

    const/4 v7, 0x0

    invoke-static {v15, v0, v9, v7}, Lcn/mhook/npatch/DpatchInjector;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[BZ)V

    .line 175
    invoke-static {v15, v6, v1}, Lcn/mhook/npatch/DpatchInjector;->writeFileEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    .line 176
    :try_start_10
    invoke-virtual {v15}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    :try_start_11
    invoke-virtual/range {v16 .. v16}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    :try_start_12
    invoke-virtual {v12}, Ljava/util/zip/ZipFile;->close()V

    if-eqz v3, :cond_15

    .line 179
    const-string v0, "V2/V3 \u91cd\u7b7e..."

    invoke-interface {v3, v0}, Lcn/mhook/npatch/DpatchInjector$Progress;->log(Ljava/lang/String;)V

    .line 180
    :cond_15
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    move-object/from16 v2, v25

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 181
    new-instance v1, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    move-object/from16 v5, v24

    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 182
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_17

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_16

    goto :goto_c

    :cond_16
    :goto_b
    move/from16 v2, p4

    move-object/from16 v4, v21

    move-object/from16 v5, v22

    goto :goto_d

    :cond_17
    :goto_c
    move-object/from16 v4, p0

    .line 183
    invoke-static {v4, v2}, Lcn/mhook/npatch/DpatchInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v2

    .line 184
    invoke-static {v4, v5}, Lcn/mhook/npatch/DpatchInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v4

    if-eqz v2, :cond_18

    .line 185
    invoke-static {v0, v2}, Lcn/mhook/npatch/DpatchInjector;->writeFile(Ljava/io/File;[B)V

    :cond_18
    if-eqz v4, :cond_16

    .line 186
    invoke-static {v1, v4}, Lcn/mhook/npatch/DpatchInjector;->writeFile(Ljava/io/File;[B)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_6

    goto :goto_b

    .line 188
    :goto_d
    :try_start_13
    invoke-static {v5, v4, v6, v2}, Lcn/mhook/npatch/MultiplexOptimizer;->optimize(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v2

    .line 189
    new-instance v5, Lcn/mhook/npatch/DerSignatureKey;

    invoke-direct {v5, v0, v1}, Lcn/mhook/npatch/DerSignatureKey;-><init>(Ljava/io/File;Ljava/io/File;)V

    const/4 v14, 0x1

    invoke-static {v2, v5, v14, v14}, Lbin/mt/apksign/V2V3SchemeSigner;->sign(Ljava/io/File;Lbin/mt/apksign/key/SignatureKey;ZZ)V

    .line 191
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_19

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_19

    .line 192
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_19
    move-object/from16 v0, p2

    .line 194
    invoke-static {v2, v0}, Lcn/mhook/npatch/DpatchInjector;->copyFile(Ljava/io/File;Ljava/io/File;)V

    if-eqz v3, :cond_1a

    .line 195
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "D\u65b9\u6848 \u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b\u5b8c\u6210: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x400

    div-long/2addr v5, v7

    div-long/2addr v5, v7

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " MB)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v1}, Lcn/mhook/npatch/DpatchInjector$Progress;->log(Ljava/lang/String;)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_19

    .line 198
    :cond_1a
    :try_start_14
    invoke-static {v4}, Lcn/mhook/npatch/DpatchInjector;->deleteRec(Ljava/io/File;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_5

    :catchall_5
    return-object v0

    :catchall_6
    move-exception v0

    move-object/from16 v4, v21

    goto/16 :goto_1b

    :catchall_7
    move-exception v0

    move-object/from16 v4, v21

    goto :goto_13

    :catchall_8
    move-exception v0

    move-object/from16 v4, v21

    goto :goto_11

    :catchall_9
    move-exception v0

    move-object/from16 v4, v21

    goto :goto_e

    :catchall_a
    move-exception v0

    move-object v4, v8

    :goto_e
    move-object v1, v0

    .line 126
    :goto_f
    :try_start_15
    invoke-virtual {v15}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_b

    goto :goto_10

    :catchall_b
    move-exception v0

    :try_start_16
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_10
    throw v1
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_c

    :catchall_c
    move-exception v0

    goto :goto_11

    :catchall_d
    move-exception v0

    move-object v4, v8

    move-object/from16 v16, v13

    :goto_11
    move-object v1, v0

    :try_start_17
    invoke-virtual/range {v16 .. v16}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_e

    goto :goto_12

    :catchall_e
    move-exception v0

    :try_start_18
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_12
    throw v1
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_f

    :catchall_f
    move-exception v0

    goto :goto_13

    :catchall_10
    move-exception v0

    move-object v4, v8

    :goto_13
    move-object v1, v0

    :try_start_19
    invoke-virtual {v12}, Ljava/util/zip/ZipFile;->close()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_11

    goto :goto_14

    :catchall_11
    move-exception v0

    :try_start_1a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_14
    throw v1

    :cond_1b
    move-object v4, v8

    .line 122
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "\u7f3a\u5c11 libpandora.so"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_19

    :catchall_12
    move-exception v0

    move-object v4, v8

    move-object/from16 v16, v11

    move-object v1, v0

    .line 105
    :goto_15
    :try_start_1b
    invoke-virtual/range {v16 .. v16}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_13

    goto :goto_16

    :catchall_13
    move-exception v0

    :try_start_1c
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_16
    throw v1

    :cond_1c
    move-object v4, v8

    .line 100
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "\u7f3a\u5c11 pandora_loader.dex"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_19

    :cond_1d
    move-object v4, v8

    .line 91
    :try_start_1d
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "no AndroidManifest.xml"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_14

    :catchall_14
    move-exception v0

    goto :goto_17

    :catchall_15
    move-exception v0

    move-object v4, v8

    :goto_17
    move-object v1, v0

    .line 89
    :try_start_1e
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_16

    goto :goto_18

    :catchall_16
    move-exception v0

    :try_start_1f
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_18
    throw v1

    :cond_1e
    move-object v4, v8

    .line 82
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "\u65e0\u6cd5\u8bfb\u53d6\u539f\u5305\u7b7e\u540d\u8bc1\u4e66"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_19

    :catchall_17
    move-exception v0

    move-object v4, v8

    move-object v1, v0

    .line 67
    :goto_19
    :try_start_20
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->close()V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_18

    goto :goto_1a

    :catchall_18
    move-exception v0

    :try_start_21
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1a
    throw v1
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_19

    :catchall_19
    move-exception v0

    goto :goto_1b

    :catchall_1a
    move-exception v0

    move-object v4, v8

    .line 198
    :goto_1b
    :try_start_22
    invoke-static {v4}, Lcn/mhook/npatch/DpatchInjector;->deleteRec(Ljava/io/File;)V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_1b

    .line 199
    :catchall_1b
    throw v0
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 292
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 293
    new-array v1, v1, [B

    .line 295
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 296
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static readAllBytes(Ljava/io/File;)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 300
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 301
    :try_start_0
    invoke-static {v0}, Lcn/mhook/npatch/DpatchInjector;->readAll(Ljava/io/InputStream;)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 302
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 300
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method private static readAsset(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 3

    .line 306
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 307
    :try_start_1
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 v0, 0x10000

    .line 308
    :try_start_2
    new-array v0, v0, [B

    .line 310
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 311
    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 312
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

    .line 306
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

.method private static sha256hex([B)Ljava/lang/String;
    .locals 5

    .line 281
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 282
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 283
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 284
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    const-string v4, "%02x"

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 285
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 287
    :catchall_0
    const-string p0, "?"

    return-object p0
.end method

.method private static writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[BZ)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 333
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    if-eqz p3, :cond_0

    const/16 p1, 0x8

    .line 335
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 337
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 338
    array-length p1, p2

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 339
    array-length p1, p2

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 340
    new-instance p1, Ljava/util/zip/CRC32;

    invoke-direct {p1}, Ljava/util/zip/CRC32;-><init>()V

    .line 341
    invoke-virtual {p1, p2}, Ljava/util/zip/CRC32;->update([B)V

    .line 342
    invoke-virtual {p1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    .line 344
    :goto_0
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 345
    invoke-virtual {p0, p2}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 346
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    return-void
.end method

.method private static writeFile(Ljava/io/File;[B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 318
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 319
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 320
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception p0

    .line 318
    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method private static writeFileEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 350
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 351
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 352
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 353
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 354
    new-instance v1, Ljava/util/zip/CRC32;

    invoke-direct {v1}, Ljava/util/zip/CRC32;-><init>()V

    .line 355
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v3, 0x10000

    .line 356
    :try_start_0
    new-array v4, v3, [B

    .line 358
    :goto_0
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    invoke-virtual {v1, v4, p1, v5}, Ljava/util/zip/CRC32;->update([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    goto :goto_0

    .line 359
    :cond_0
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 360
    invoke-virtual {v1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    .line 361
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 362
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 363
    :try_start_1
    new-array p2, v3, [B

    .line 365
    :goto_1
    invoke-virtual {v0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-eq v1, v6, :cond_1

    invoke-virtual {p0, p2, p1, v1}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 366
    :cond_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 367
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    return-void

    :catchall_0
    move-exception p0

    .line 362
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0

    :catchall_2
    move-exception p0

    .line 355
    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
.end method

.method static writeSignatureToDex([BLjava/lang/String;)[B
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 204
    const-string v0, "pdx_"

    const-string v1, ".dex"

    invoke-static {v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 205
    const-string v0, "pdx_out_"

    invoke-static {v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 206
    invoke-virtual {v2}, Ljava/io/File;->deleteOnExit()V

    .line 207
    invoke-virtual {v1}, Ljava/io/File;->deleteOnExit()V

    move-object/from16 v0, p0

    .line 209
    :try_start_0
    invoke-static {v2, v0}, Lcn/mhook/npatch/DpatchInjector;->writeFile(Ljava/io/File;[B)V

    .line 210
    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v0

    invoke-static {v2, v0}, Lorg/jf/dexlib2/DexFileFactory;->loadDexFile(Ljava/io/File;Lorg/jf/dexlib2/Opcodes;)Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    move-result-object v0

    .line 212
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 213
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/DexFile;->getClasses()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/dexlib2/iface/ClassDef;

    .line 214
    const-string v6, "Lcom/pandora/core/AppFactory$DATA;"

    invoke-interface {v5}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 215
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 216
    invoke-interface {v5}, Lorg/jf/dexlib2/iface/ClassDef;->getFields()Ljava/lang/Iterable;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/dexlib2/iface/Field;

    .line 217
    const-string/jumbo v8, "signatureData"

    invoke-interface {v7}, Lorg/jf/dexlib2/iface/Field;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    const-string v8, "Ljava/lang/String;"

    invoke-interface {v7}, Lorg/jf/dexlib2/iface/Field;->getType()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 218
    new-instance v15, Lorg/jf/dexlib2/immutable/ImmutableField;

    invoke-interface {v7}, Lorg/jf/dexlib2/iface/Field;->getDefiningClass()Ljava/lang/String;

    move-result-object v16

    invoke-interface {v7}, Lorg/jf/dexlib2/iface/Field;->getName()Ljava/lang/String;

    move-result-object v17

    invoke-interface {v7}, Lorg/jf/dexlib2/iface/Field;->getType()Ljava/lang/String;

    move-result-object v18

    .line 219
    invoke-interface {v7}, Lorg/jf/dexlib2/iface/Field;->getAccessFlags()I

    move-result v19

    new-instance v4, Lorg/jf/dexlib2/immutable/value/ImmutableStringEncodedValue;

    move-object/from16 v8, p1

    invoke-direct {v4, v8}, Lorg/jf/dexlib2/immutable/value/ImmutableStringEncodedValue;-><init>(Ljava/lang/String;)V

    .line 220
    invoke-interface {v7}, Lorg/jf/dexlib2/iface/Field;->getAnnotations()Ljava/util/Set;

    move-result-object v21

    invoke-interface {v7}, Lorg/jf/dexlib2/iface/Field;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v22

    move-object/from16 v20, v4

    invoke-direct/range {v15 .. v22}, Lorg/jf/dexlib2/immutable/ImmutableField;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/jf/dexlib2/iface/value/EncodedValue;Ljava/util/Collection;Ljava/util/Set;)V

    .line 218
    invoke-interface {v14, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    move-object/from16 v8, p1

    .line 223
    invoke-static {v7}, Lorg/jf/dexlib2/immutable/ImmutableField;->of(Lorg/jf/dexlib2/iface/Field;)Lorg/jf/dexlib2/immutable/ImmutableField;

    move-result-object v7

    invoke-interface {v14, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    move-object/from16 v8, p1

    .line 226
    new-instance v7, Lorg/jf/dexlib2/immutable/ImmutableClassDef;

    invoke-interface {v5}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5}, Lorg/jf/dexlib2/iface/ClassDef;->getAccessFlags()I

    move-result v9

    invoke-interface {v5}, Lorg/jf/dexlib2/iface/ClassDef;->getSuperclass()Ljava/lang/String;

    move-result-object v10

    .line 227
    invoke-interface {v5}, Lorg/jf/dexlib2/iface/ClassDef;->getInterfaces()Ljava/util/List;

    move-result-object v11

    invoke-interface {v5}, Lorg/jf/dexlib2/iface/ClassDef;->getSourceFile()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v5}, Lorg/jf/dexlib2/iface/ClassDef;->getAnnotations()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v5}, Lorg/jf/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v15

    invoke-direct/range {v7 .. v15}, Lorg/jf/dexlib2/immutable/ImmutableClassDef;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/util/Collection;Ljava/lang/String;Ljava/util/Collection;Ljava/lang/Iterable;Ljava/lang/Iterable;)V

    .line 226
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 229
    :cond_2
    invoke-static {v5}, Lorg/jf/dexlib2/immutable/ImmutableClassDef;->of(Lorg/jf/dexlib2/iface/ClassDef;)Lorg/jf/dexlib2/immutable/ImmutableClassDef;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_3
    if-eqz v4, :cond_5

    .line 233
    new-instance v0, Lorg/jf/dexlib2/immutable/ImmutableDexFile;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v4

    invoke-direct {v0, v4, v3}, Lorg/jf/dexlib2/immutable/ImmutableDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;Ljava/util/Collection;)V

    .line 234
    new-instance v3, Lorg/jf/dexlib2/writer/pool/DexPool;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/jf/dexlib2/writer/pool/DexPool;-><init>(Lorg/jf/dexlib2/Opcodes;)V

    .line 235
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/DexFile;->getClasses()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/ClassDef;

    invoke-virtual {v3, v4}, Lorg/jf/dexlib2/writer/pool/DexPool;->internClass(Lorg/jf/dexlib2/iface/ClassDef;)V

    goto :goto_2

    .line 236
    :cond_4
    new-instance v0, Lorg/jf/dexlib2/writer/io/FileDataStore;

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/writer/io/FileDataStore;-><init>(Ljava/io/File;)V

    invoke-virtual {v3, v0}, Lorg/jf/dexlib2/writer/pool/DexPool;->writeTo(Lorg/jf/dexlib2/writer/io/DexDataStore;)V

    .line 237
    invoke-static {v1}, Lcn/mhook/npatch/DpatchInjector;->readAllBytes(Ljava/io/File;)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 239
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 240
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    return-object v0

    .line 232
    :cond_5
    :try_start_1
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "pandora_loader.dex \u7f3a\u5c11 signatureData \u5b57\u6bb5"

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 239
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 240
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 241
    throw v0
.end method
