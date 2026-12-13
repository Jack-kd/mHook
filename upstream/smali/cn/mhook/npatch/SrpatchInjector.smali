.class public Lcn/mhook/npatch/SrpatchInjector;
.super Ljava/lang/Object;
.source "SrpatchInjector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/npatch/SrpatchInjector$Progress;
    }
.end annotation


# static fields
.field private static final APP_NAME:Ljava/lang/String; = "com.srp.patch.Init"

.field private static final ATTR_APP_COMPONENT_FACTORY:I = 0x1010399

.field private static final ATTR_NAME_RES_ID:I = 0x1010003

.field private static final BASE_APK_ENTRY:Ljava/lang/String; = "assets/base.apk"

.field private static final CONFIG_ENTRY:Ljava/lang/String; = "assets/patch/SRPatch_config.json"

.field private static final INIT_TYPE:Ljava/lang/String; = "Lcom/srp/patch/Init;"

.field private static final LIB_ENTRY:Ljava/lang/String; = "assets/patch/lib/arm64-v8a/libSRPatch.so"

.field private static final LIB_SO_ASSET:Ljava/lang/String; = "srpatch/libSRPatch.so"

.field private static final LOADER_DEX_ASSET:Ljava/lang/String; = "srpatch/patch_loader.dex"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static archiveSignature(Landroid/content/Context;Ljava/io/File;)[B
    .locals 3

    .line 276
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    .line 277
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/high16 v0, 0x8000000

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 279
    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz p1, :cond_1

    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    .line 280
    invoke-virtual {p1}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    .line 281
    invoke-virtual {p1}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p1

    array-length p1, p1

    if-lez p1, :cond_1

    .line 282
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    aget-object p0, p0, v2

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0

    return-object p0

    .line 286
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x40

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 288
    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz p1, :cond_1

    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length p1, p1

    if-lez p1, :cond_1

    .line 289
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

    .line 264
    :goto_0
    array-length v2, p1

    add-int/2addr v2, v1

    array-length v3, p0

    if-gt v2, v3, :cond_2

    move v2, v0

    .line 265
    :goto_1
    array-length v3, p1

    if-ge v2, v3, :cond_1

    add-int v3, v1, v2

    .line 266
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

    .line 339
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 340
    :try_start_0
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 p1, 0x10000

    .line 341
    :try_start_1
    new-array p1, p1, [B

    .line 343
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

    .line 344
    :cond_0
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    .line 339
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

    .line 387
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 388
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcn/mhook/npatch/SrpatchInjector;->deleteRec(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 389
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method public static process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;ILcn/mhook/npatch/SrpatchInjector$Progress;ZZ)Ljava/io/File;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    .line 48
    invoke-static/range {v0 .. v10}, Lcn/mhook/npatch/SrpatchInjector;->process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;ILcn/mhook/npatch/SrpatchInjector$Progress;ZZLjava/io/File;Ljava/lang/String;ZZ)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;ILcn/mhook/npatch/SrpatchInjector$Progress;ZZLjava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    .line 64
    invoke-static/range {v0 .. v10}, Lcn/mhook/npatch/SrpatchInjector;->process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;ILcn/mhook/npatch/SrpatchInjector$Progress;ZZLjava/io/File;Ljava/lang/String;ZZ)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;ILcn/mhook/npatch/SrpatchInjector$Progress;ZZLjava/io/File;Ljava/lang/String;Z)Ljava/io/File;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    .line 74
    invoke-static/range {v0 .. v10}, Lcn/mhook/npatch/SrpatchInjector;->process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;ILcn/mhook/npatch/SrpatchInjector$Progress;ZZLjava/io/File;Ljava/lang/String;ZZ)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;ILcn/mhook/npatch/SrpatchInjector$Progress;ZZLjava/io/File;Ljava/lang/String;ZZ)Ljava/io/File;
    .locals 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v4, p4

    .line 80
    const-string v5, "mhook_key.pk8"

    const-string v6, "mhook_cert.der"

    const-string v7, "assets/base.apk"

    const-string/jumbo v8, "srpatch/patch_loader.dex"

    const-string v9, "AndroidManifest.xml"

    if-eqz p7, :cond_0

    move-object/from16 v10, p7

    goto :goto_0

    :cond_0
    move-object v10, v2

    .line 81
    :goto_0
    new-instance v11, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    new-instance v12, Ljava/lang/StringBuilder;

    const-string/jumbo v13, "srpatch_"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v0, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 82
    invoke-virtual {v11}, Ljava/io/File;->mkdirs()Z

    .line 85
    :try_start_0
    new-instance v12, Ljava/util/zip/ZipFile;

    invoke-direct {v12, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_19

    .line 86
    :try_start_1
    invoke-virtual {v12}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_16

    const-string v14, "UTF-8"

    const-string v15, "classes\\d*\\.dex"

    if-eqz v13, :cond_3

    .line 87
    :try_start_2
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/zip/ZipEntry;

    move-object/from16 p7, v0

    .line 88
    invoke-virtual {v13}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    .line 89
    invoke-virtual {v0, v15}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_2

    :cond_1
    :goto_2
    move-object/from16 v0, p7

    goto :goto_1

    .line 90
    :cond_2
    invoke-virtual {v12, v13}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v13

    invoke-static {v13}, Lcn/mhook/npatch/SrpatchInjector;->readAll(Ljava/io/InputStream;)[B

    move-result-object v13

    .line 91
    const-string v15, "Lcom/srp/patch/Init;"

    invoke-virtual {v15, v14}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v14

    invoke-static {v13, v14}, Lcn/mhook/npatch/SrpatchInjector;->contains([B[B)Z

    move-result v13

    if-eqz v13, :cond_1

    if-eqz v4, :cond_1

    .line 93
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "\u8b66\u544a\uff1a\u8f93\u5165\u5df2\u542b com.srp.patch.Init\uff08"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v13, "\uff09\uff0c\u7ee7\u7eed\u6ce8\u5165"

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Lcn/mhook/npatch/SrpatchInjector$Progress;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object v3, v11

    goto/16 :goto_20

    .line 96
    :cond_3
    :try_start_3
    invoke-virtual {v12}, Ljava/util/zip/ZipFile;->close()V

    if-eqz v4, :cond_4

    .line 99
    const-string/jumbo v0, "\u8bfb\u53d6\u539f\u5305\u4fe1\u606f..."

    invoke-interface {v4, v0}, Lcn/mhook/npatch/SrpatchInjector$Progress;->log(Ljava/lang/String;)V

    .line 100
    :cond_4
    invoke-static {v1, v10}, Lcn/mhook/npatch/SrpatchInjector;->archiveSignature(Landroid/content/Context;Ljava/io/File;)[B

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_19

    .line 101
    const-string v12, ""

    if-nez v0, :cond_5

    move-object v13, v12

    goto :goto_3

    :cond_5
    :try_start_4
    invoke-static {v0}, Lcn/mhook/npatch/SrpatchInjector;->toHex([B)Ljava/lang/String;

    move-result-object v13

    :goto_3
    if-eqz v4, :cond_6

    if-eqz v0, :cond_6

    move-object/from16 p7, v0

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v12

    const-string/jumbo v12, "\u539f\u7b7e\u540d SHA-256: "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {p7 .. p7}, Lcn/mhook/npatch/SrpatchInjector;->sha256hex([B)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Lcn/mhook/npatch/SrpatchInjector$Progress;->log(Ljava/lang/String;)V

    goto :goto_4

    :cond_6
    move-object/from16 v16, v12

    .line 105
    :goto_4
    new-instance v12, Ljava/util/zip/ZipFile;

    invoke-direct {v12, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_19

    .line 106
    :try_start_5
    invoke-virtual {v12, v9}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0

    if-eqz v0, :cond_29

    .line 108
    invoke-virtual {v12, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/npatch/SrpatchInjector;->readAll(Ljava/io/InputStream;)[B

    move-result-object v17
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_14

    .line 109
    :try_start_6
    invoke-virtual {v12}, Ljava/util/zip/ZipFile;->close()V

    .line 110
    invoke-static/range {v17 .. v17}, Lcn/mhook/npatch/AxmlPatch;->findPackageName([B)Ljava/lang/String;

    move-result-object v12

    if-eqz p8, :cond_7

    move-object/from16 p7, v13

    move-object/from16 v13, p8

    goto :goto_5

    .line 111
    :cond_7
    invoke-static/range {v17 .. v17}, Lcn/mhook/npatch/AxmlPatch;->findApplicationName([B)Ljava/lang/String;

    move-result-object v0

    move-object/from16 p7, v13

    move-object v13, v0

    :goto_5
    if-eqz v4, :cond_8

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u5305\u540d: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "  \u539f Application: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Lcn/mhook/npatch/SrpatchInjector$Progress;->log(Ljava/lang/String;)V

    :cond_8
    if-eqz v4, :cond_9

    .line 115
    const-string/jumbo v0, "\u4fee\u6539 application:name -> com.srp.patch.Init"

    invoke-interface {v4, v0}, Lcn/mhook/npatch/SrpatchInjector$Progress;->log(Ljava/lang/String;)V

    .line 116
    :cond_9
    const-string v18, "application"

    const-string v19, "name"

    const-string v23, "com.srp.patch.Init"

    const v20, 0x1010003

    const/16 v21, 0x3

    const/16 v22, -0x1

    invoke-static/range {v17 .. v23}, Lcn/mhook/npatch/AxmlPatch;->setAttributeById([BLjava/lang/String;Ljava/lang/String;IIILjava/lang/String;)[B

    move-result-object v24
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_19

    if-eqz v4, :cond_a

    .line 126
    :try_start_7
    const-string/jumbo v0, "\u91cd\u7f6e appComponentFactory -> android.app.AppComponentFactory"

    invoke-interface {v4, v0}, Lcn/mhook/npatch/SrpatchInjector$Progress;->log(Ljava/lang/String;)V

    .line 127
    :cond_a
    const-string v25, "application"

    const-string v26, "appComponentFactory"

    const-string v30, "android.app.AppComponentFactory"

    const v27, 0x1010399

    const/16 v28, 0x3

    const/16 v29, -0x1

    invoke-static/range {v24 .. v30}, Lcn/mhook/npatch/AxmlPatch;->setAttributeById([BLjava/lang/String;Ljava/lang/String;IIILjava/lang/String;)[B

    move-result-object v24
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :cond_b
    move-object/from16 v17, v12

    goto :goto_6

    :catchall_1
    move-exception v0

    if-eqz v4, :cond_b

    .line 131
    :try_start_8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v12

    const-string/jumbo v12, "\u91cd\u7f6e appComponentFactory \u5931\u8d25\uff08\u5ffd\u7565\uff09\uff1a"

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Lcn/mhook/npatch/SrpatchInjector$Progress;->log(Ljava/lang/String;)V

    :goto_6
    if-eqz p6, :cond_c

    .line 135
    const-string v0, "IBINDER_PROXY"

    goto :goto_7

    :cond_c
    const-string v0, "CREATOR_PROXY"

    .line 136
    :goto_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "{\"packageName\":"

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v17, :cond_d

    move-object/from16 v12, v16

    goto :goto_8

    :cond_d
    move-object/from16 v12, v17

    .line 137
    :goto_8
    invoke-static {v12}, Lcn/mhook/npatch/SrpatchInjector;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, ",\"signature\":"

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 138
    invoke-static/range {p7 .. p7}, Lcn/mhook/npatch/SrpatchInjector;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, ",\"apkSize\":"

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v16, v13

    .line 139
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v12

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, ",\"signatureStrength\":"

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v12, p3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, ",\"originalApplicationName\":"

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v16, :cond_e

    .line 141
    const-string v12, "null"

    goto :goto_9

    :cond_e
    invoke-static/range {v16 .. v16}, Lcn/mhook/npatch/SrpatchInjector;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    :goto_9
    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, ",\"pmsProxyMethod\":"

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 142
    invoke-static {v0}, Lcn/mhook/npatch/SrpatchInjector;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ",\"pathRedirectionEnabled\":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v3, p5

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v3, "}"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v4, :cond_f

    .line 145
    const-string/jumbo v3, "\u5199\u5165 config\uff08\u539f\u5305 / \u539f\u7b7e\u540d / apkSize / \u5f3a\u5ea6\u7b49\u7ea7\uff09"

    invoke-interface {v4, v3}, Lcn/mhook/npatch/SrpatchInjector$Progress;->log(Ljava/lang/String;)V

    .line 148
    :cond_f
    invoke-static {v1, v8}, Lcn/mhook/npatch/SrpatchInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v3

    .line 149
    const-string/jumbo v12, "srpatch/libSRPatch.so"

    invoke-static {v1, v12}, Lcn/mhook/npatch/SrpatchInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v12

    if-eqz p9, :cond_12

    if-eqz v3, :cond_10

    if-nez v12, :cond_12

    :cond_10
    if-nez v3, :cond_11

    .line 153
    invoke-static {v1, v8}, Lcn/mhook/npatch/SrpatchInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v3

    :cond_11
    if-nez v12, :cond_12

    const/16 v8, 0x1000

    .line 154
    new-array v12, v8, [B

    :cond_12
    const/4 v8, 0x0

    if-nez v3, :cond_13

    .line 156
    new-array v3, v8, [B

    :cond_13
    if-eqz v12, :cond_28

    .line 161
    new-instance v13, Ljava/util/zip/ZipFile;

    invoke-direct {v13, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_19

    .line 162
    :try_start_9
    invoke-virtual {v13}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v16

    :goto_a
    invoke-interface/range {v16 .. v16}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v17
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_11

    move-object/from16 p5, v13

    const-string v13, "classes.dex"

    if-eqz v17, :cond_17

    .line 163
    :try_start_a
    invoke-interface/range {v16 .. v16}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/util/zip/ZipEntry;

    invoke-virtual/range {v17 .. v17}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    .line 164
    invoke-virtual {v1, v15}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v17

    if-eqz v17, :cond_15

    .line 165
    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_14

    const/4 v13, 0x1

    if-ge v8, v13, :cond_15

    move-object/from16 p7, v15

    const/4 v8, 0x1

    goto :goto_b

    .line 167
    :cond_14
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v13

    add-int/lit8 v13, v13, -0x4

    move-object/from16 p7, v15

    const/4 v15, 0x7

    invoke-virtual {v1, v15, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    if-le v1, v8, :cond_16

    move v8, v1

    goto :goto_b

    :cond_15
    move-object/from16 p7, v15

    :cond_16
    :goto_b
    move-object/from16 v1, p0

    move-object/from16 v13, p5

    move-object/from16 v15, p7

    goto :goto_a

    :catchall_2
    move-exception v0

    move-object v1, v0

    move-object v3, v11

    goto/16 :goto_1c

    .line 172
    :cond_17
    :try_start_b
    invoke-virtual/range {p5 .. p5}, Ljava/util/zip/ZipFile;->close()V

    if-nez v8, :cond_18

    goto :goto_c

    .line 173
    :cond_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "classes"

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v13, 0x1

    add-int/2addr v8, v13

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, ".dex"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    :goto_c
    if-eqz v4, :cond_19

    .line 176
    const-string/jumbo v1, "\u91cd\u6253\u5305\uff08\u6ce8\u5165 dex/so/config/base.apk\uff09..."

    invoke-interface {v4, v1}, Lcn/mhook/npatch/SrpatchInjector$Progress;->log(Ljava/lang/String;)V

    .line 177
    :cond_19
    new-instance v1, Ljava/io/File;

    const-string/jumbo v8, "srpatch_stage.apk"

    invoke-direct {v1, v11, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 178
    new-instance v8, Ljava/util/zip/ZipFile;

    invoke-direct {v8, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_19

    .line 179
    :try_start_c
    new-instance v2, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;

    new-instance v15, Ljava/io/FileOutputStream;

    invoke-direct {v15, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v15}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_f

    .line 180
    :try_start_d
    new-instance v15, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v15, v2}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_c

    move-object/from16 p1, v2

    const/high16 v2, 0x10000

    .line 181
    :try_start_e
    new-array v2, v2, [B

    .line 182
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v16

    :goto_d
    invoke-interface/range {v16 .. v16}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v17
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    if-eqz v17, :cond_21

    .line 183
    :try_start_f
    invoke-interface/range {v16 .. v16}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 p5, v1

    move-object/from16 v1, v17

    check-cast v1, Ljava/util/zip/ZipEntry;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    move-object/from16 p7, v11

    .line 184
    :try_start_10
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v17, v5

    .line 185
    invoke-virtual {v11}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v18, v6

    .line 186
    const-string v6, "meta-inf/"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1b

    .line 187
    const-string v6, ".sf"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1a

    const-string v6, ".rsa"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1a

    const-string v6, ".dsa"

    .line 188
    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1a

    const-string v6, ".ec"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1a

    const-string v6, "meta-inf/manifest.mf"

    .line 189
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1b

    :cond_1a
    move-object/from16 v1, p5

    move-object/from16 v11, p7

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    goto :goto_d

    .line 194
    :cond_1b
    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1c

    move-object/from16 v5, v24

    goto :goto_e

    :cond_1c
    const/4 v5, 0x0

    .line 195
    :goto_e
    new-instance v6, Ljava/util/zip/ZipEntry;

    invoke-direct {v6, v11}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    if-eqz v5, :cond_1d

    move-object/from16 v19, v9

    const/4 v9, 0x0

    .line 197
    invoke-virtual {v6, v9}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 198
    array-length v9, v5

    move-object/from16 v20, v10

    int-to-long v9, v9

    invoke-virtual {v6, v9, v10}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 199
    array-length v9, v5

    int-to-long v9, v9

    invoke-virtual {v6, v9, v10}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 200
    new-instance v9, Ljava/util/zip/CRC32;

    invoke-direct {v9}, Ljava/util/zip/CRC32;-><init>()V

    .line 201
    invoke-virtual {v9, v5}, Ljava/util/zip/CRC32;->update([B)V

    .line 202
    invoke-virtual {v9}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v9

    invoke-virtual {v6, v9, v10}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_f

    :cond_1d
    move-object/from16 v19, v9

    move-object/from16 v20, v10

    .line 203
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v9

    if-nez v9, :cond_1e

    const/4 v9, 0x0

    .line 204
    invoke-virtual {v6, v9}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 205
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v9

    invoke-virtual {v6, v9, v10}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 206
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v9

    invoke-virtual {v6, v9, v10}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 207
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v9

    invoke-virtual {v6, v9, v10}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_f

    :cond_1e
    const/16 v9, 0x8

    .line 209
    invoke-virtual {v6, v9}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 211
    :goto_f
    invoke-virtual/range {p1 .. p1}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->count()J

    move-result-wide v9

    invoke-static {v9, v10, v6, v11}, Lcn/mhook/npatch/ZipUtil;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 212
    invoke-virtual {v15, v6}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    if-eqz v5, :cond_1f

    .line 214
    invoke-virtual {v15, v5}, Ljava/util/zip/ZipOutputStream;->write([B)V

    goto :goto_11

    .line 216
    :cond_1f
    invoke-virtual {v8, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1

    .line 218
    :goto_10
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_20

    const/4 v9, 0x0

    invoke-virtual {v15, v2, v9, v5}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_10

    .line 219
    :cond_20
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 221
    :goto_11
    invoke-virtual {v15}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    move-object/from16 v1, p5

    move-object/from16 v11, p7

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    move-object/from16 v9, v19

    move-object/from16 v10, v20

    goto/16 :goto_d

    :catchall_3
    move-exception v0

    move-object/from16 p7, v11

    goto/16 :goto_15

    :cond_21
    move-object/from16 p5, v1

    move-object/from16 v17, v5

    move-object/from16 v18, v6

    move-object/from16 v20, v10

    move-object/from16 p7, v11

    const/4 v1, 0x1

    .line 223
    invoke-static {v15, v13, v3, v1}, Lcn/mhook/npatch/SrpatchInjector;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[BZ)V

    .line 224
    const-string v2, "assets/patch/SRPatch_config.json"

    invoke-virtual {v0, v14}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v15, v2, v0, v1}, Lcn/mhook/npatch/SrpatchInjector;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[BZ)V

    .line 225
    const-string v0, "assets/patch/lib/arm64-v8a/libSRPatch.so"

    const/4 v9, 0x0

    invoke-static {v15, v0, v12, v9}, Lcn/mhook/npatch/SrpatchInjector;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[BZ)V

    move-object/from16 v2, v20

    .line 226
    invoke-static {v15, v7, v2}, Lcn/mhook/npatch/SrpatchInjector;->writeFileEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    .line 227
    :try_start_11
    invoke-virtual {v15}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    :try_start_12
    invoke-virtual/range {p1 .. p1}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_6

    :try_start_13
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->close()V

    if-eqz v4, :cond_22

    .line 230
    const-string v0, "V2/V3 \u91cd\u7b7e..."

    invoke-interface {v4, v0}, Lcn/mhook/npatch/SrpatchInjector$Progress;->log(Ljava/lang/String;)V

    .line 231
    :cond_22
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    move-object/from16 v2, v18

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 232
    new-instance v1, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    move-object/from16 v5, v17

    invoke-direct {v1, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 233
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_23

    goto :goto_13

    :cond_23
    :goto_12
    move-object/from16 v5, p5

    move-object/from16 v3, p7

    move/from16 v2, p10

    goto :goto_14

    :cond_24
    :goto_13
    move-object/from16 v3, p0

    .line 234
    invoke-static {v3, v2}, Lcn/mhook/npatch/SrpatchInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v2

    .line 235
    invoke-static {v3, v5}, Lcn/mhook/npatch/SrpatchInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v3

    if-eqz v2, :cond_25

    .line 236
    invoke-static {v0, v2}, Lcn/mhook/npatch/SrpatchInjector;->writeFile(Ljava/io/File;[B)V

    :cond_25
    if-eqz v3, :cond_23

    .line 237
    invoke-static {v1, v3}, Lcn/mhook/npatch/SrpatchInjector;->writeFile(Ljava/io/File;[B)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    goto :goto_12

    .line 239
    :goto_14
    :try_start_14
    invoke-static {v5, v3, v7, v2}, Lcn/mhook/npatch/MultiplexOptimizer;->optimize(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v2

    .line 240
    new-instance v5, Lcn/mhook/npatch/DerSignatureKey;

    invoke-direct {v5, v0, v1}, Lcn/mhook/npatch/DerSignatureKey;-><init>(Ljava/io/File;Ljava/io/File;)V

    const/4 v13, 0x1

    invoke-static {v2, v5, v13, v13}, Lbin/mt/apksign/V2V3SchemeSigner;->sign(Ljava/io/File;Lbin/mt/apksign/key/SignatureKey;ZZ)V

    .line 241
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_26

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_26

    .line 242
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_26
    move-object/from16 v1, p2

    .line 244
    invoke-static {v2, v1}, Lcn/mhook/npatch/SrpatchInjector;->copyFile(Ljava/io/File;Ljava/io/File;)V

    if-eqz v4, :cond_27

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SR\u65b9\u6848 \u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b\u5b8c\u6210: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x400

    div-long/2addr v5, v7

    div-long/2addr v5, v7

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " MB)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Lcn/mhook/npatch/SrpatchInjector$Progress;->log(Ljava/lang/String;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_18

    .line 248
    :cond_27
    :try_start_15
    invoke-static {v3}, Lcn/mhook/npatch/SrpatchInjector;->deleteRec(Ljava/io/File;)V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_4

    :catchall_4
    return-object v1

    :catchall_5
    move-exception v0

    move-object/from16 v3, p7

    goto/16 :goto_22

    :catchall_6
    move-exception v0

    move-object/from16 v3, p7

    goto :goto_1a

    :catchall_7
    move-exception v0

    move-object/from16 v3, p7

    goto :goto_18

    :catchall_8
    move-exception v0

    :goto_15
    move-object/from16 v3, p7

    goto :goto_16

    :catchall_9
    move-exception v0

    move-object v3, v11

    :goto_16
    move-object v1, v0

    .line 178
    :try_start_16
    invoke-virtual {v15}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_a

    goto :goto_17

    :catchall_a
    move-exception v0

    :try_start_17
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_17
    throw v1
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_b

    :catchall_b
    move-exception v0

    goto :goto_18

    :catchall_c
    move-exception v0

    move-object/from16 p1, v2

    move-object v3, v11

    :goto_18
    move-object v1, v0

    :try_start_18
    invoke-virtual/range {p1 .. p1}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->close()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_d

    goto :goto_19

    :catchall_d
    move-exception v0

    :try_start_19
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_19
    throw v1
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_e

    :catchall_e
    move-exception v0

    goto :goto_1a

    :catchall_f
    move-exception v0

    move-object v3, v11

    :goto_1a
    move-object v1, v0

    :try_start_1a
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_10

    goto :goto_1b

    :catchall_10
    move-exception v0

    :try_start_1b
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1b
    throw v1
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_18

    :catchall_11
    move-exception v0

    move-object v3, v11

    move-object/from16 p5, v13

    move-object v1, v0

    .line 161
    :goto_1c
    :try_start_1c
    invoke-virtual/range {p5 .. p5}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_12

    goto :goto_1d

    :catchall_12
    move-exception v0

    :try_start_1d
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1d
    throw v1

    :cond_28
    move-object v3, v11

    .line 157
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "\u7f3a\u5c11 libSRPatch.so"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_18

    :cond_29
    move-object v3, v11

    .line 107
    :try_start_1e
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "no AndroidManifest.xml"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_13

    :catchall_13
    move-exception v0

    goto :goto_1e

    :catchall_14
    move-exception v0

    move-object v3, v11

    :goto_1e
    move-object v1, v0

    .line 105
    :try_start_1f
    invoke-virtual {v12}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_15

    goto :goto_1f

    :catchall_15
    move-exception v0

    :try_start_20
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1f
    throw v1
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_18

    :catchall_16
    move-exception v0

    move-object v3, v11

    move-object v1, v0

    .line 85
    :goto_20
    :try_start_21
    invoke-virtual {v12}, Ljava/util/zip/ZipFile;->close()V
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_17

    goto :goto_21

    :catchall_17
    move-exception v0

    :try_start_22
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_21
    throw v1
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_18

    :catchall_18
    move-exception v0

    goto :goto_22

    :catchall_19
    move-exception v0

    move-object v3, v11

    .line 248
    :goto_22
    :try_start_23
    invoke-static {v3}, Lcn/mhook/npatch/SrpatchInjector;->deleteRec(Ljava/io/File;)V
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_1a

    .line 249
    :catchall_1a
    throw v0
.end method

.method public static process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;ILcn/mhook/npatch/SrpatchInjector$Progress;ZZZ)Ljava/io/File;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v10, p7

    .line 54
    invoke-static/range {v0 .. v10}, Lcn/mhook/npatch/SrpatchInjector;->process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;ILcn/mhook/npatch/SrpatchInjector$Progress;ZZLjava/io/File;Ljava/lang/String;ZZ)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method private static q(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 253
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 254
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x22

    if-ge v1, v2, :cond_2

    .line 255
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x5c

    if-eq v2, v3, :cond_1

    if-ne v2, v4, :cond_0

    goto :goto_1

    .line 257
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 256
    :cond_1
    :goto_1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 259
    :cond_2
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 313
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 314
    new-array v1, v1, [B

    .line 316
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 317
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static readAsset(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 3

    .line 321
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 322
    :try_start_1
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 v0, 0x10000

    .line 323
    :try_start_2
    new-array v0, v0, [B

    .line 325
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 326
    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 327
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

    .line 321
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
    .locals 1

    .line 305
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 306
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/npatch/SrpatchInjector;->toHex([B)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 308
    :catchall_0
    const-string p0, "?"

    return-object p0
.end method

.method private static toHex([B)Ljava/lang/String;
    .locals 5

    .line 298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 299
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 300
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[BZ)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 348
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    if-eqz p3, :cond_0

    const/16 p1, 0x8

    .line 350
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 352
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 353
    array-length p1, p2

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 354
    array-length p1, p2

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 355
    new-instance p1, Ljava/util/zip/CRC32;

    invoke-direct {p1}, Ljava/util/zip/CRC32;-><init>()V

    .line 356
    invoke-virtual {p1, p2}, Ljava/util/zip/CRC32;->update([B)V

    .line 357
    invoke-virtual {p1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    .line 359
    :goto_0
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 360
    invoke-virtual {p0, p2}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 361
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

    .line 333
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 334
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 335
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception p0

    .line 333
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

    .line 365
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 366
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 367
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 368
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 369
    new-instance v1, Ljava/util/zip/CRC32;

    invoke-direct {v1}, Ljava/util/zip/CRC32;-><init>()V

    .line 370
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v3, 0x10000

    .line 371
    :try_start_0
    new-array v4, v3, [B

    .line 373
    :goto_0
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    invoke-virtual {v1, v4, p1, v5}, Ljava/util/zip/CRC32;->update([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    goto :goto_0

    .line 374
    :cond_0
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 375
    invoke-virtual {v1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    .line 376
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 377
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 378
    :try_start_1
    new-array p2, v3, [B

    .line 380
    :goto_1
    invoke-virtual {v0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-eq v1, v6, :cond_1

    invoke-virtual {p0, p2, p1, v1}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 381
    :cond_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 382
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    return-void

    :catchall_0
    move-exception p0

    .line 377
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

    .line 370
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
