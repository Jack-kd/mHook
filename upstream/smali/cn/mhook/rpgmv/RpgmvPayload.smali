.class public final Lcn/mhook/rpgmv/RpgmvPayload;
.super Ljava/lang/Object;
.source "RpgmvPayload.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/rpgmv/RpgmvPayload$Progress;,
        Lcn/mhook/rpgmv/RpgmvPayload$RewriteResult;
    }
.end annotation


# static fields
.field public static final ASSET_DIR:Ljava/lang/String; = "rpgmv"

.field public static final MARKER:Ljava/lang/String; = "rpgmv-cheat-allinone.js"

.field private static final MVZHOOK_KEY:Ljava/lang/String; = "mvzhookScript"

.field public static final PAYLOAD_NAME:Ljava/lang/String; = "rpgmv-cheat-allinone.js"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;Z)V
    .locals 2

    if-eqz p4, :cond_0

    goto :goto_0

    .line 452
    :cond_0
    :try_start_0
    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p3

    sget-object p4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, p4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p3

    array-length p3, p3

    const-wide/16 v0, 0x1e

    add-long/2addr p0, v0

    int-to-long p3, p3

    add-long/2addr p0, p3

    const-wide/16 p3, 0x4

    .line 453
    rem-long/2addr p0, p3

    sub-long p0, p3, p0

    rem-long/2addr p0, p3

    long-to-int p0, p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    add-int/lit8 p1, p0, 0x4

    .line 456
    new-array p1, p1, [B

    const/4 p3, 0x0

    const/16 p4, -0x5b

    .line 457
    aput-byte p4, p1, p3

    const/4 p3, 0x1

    .line 458
    aput-byte p4, p1, p3

    and-int/lit16 p3, p0, 0xff

    int-to-byte p3, p3

    const/4 p4, 0x2

    .line 460
    aput-byte p3, p1, p4

    shr-int/lit8 p0, p0, 0x8

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 p3, 0x3

    .line 461
    aput-byte p0, p1, p3

    .line 462
    invoke-virtual {p2, p1}, Ljava/util/zip/ZipEntry;->setExtra([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private static applyMethod(Ljava/util/zip/ZipEntry;Ljava/util/zip/ZipEntry;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 425
    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getTime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/util/zip/ZipEntry;->setTime(J)V

    .line 426
    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getComment()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getComment()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipEntry;->setComment(Ljava/lang/String;)V

    :cond_0
    if-eqz p2, :cond_1

    const/4 p2, 0x0

    .line 428
    invoke-virtual {p0, p2}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 429
    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 430
    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 431
    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    return-void

    :cond_1
    const/16 p1, 0x8

    .line 433
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    return-void
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 497
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 498
    :try_start_0
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 p1, 0x10000

    .line 499
    :try_start_1
    new-array p1, p1, [B

    .line 501
    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 502
    :cond_0
    :try_start_2
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    .line 497
    :try_start_3
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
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

    .line 507
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 508
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 509
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcn/mhook/rpgmv/RpgmvPayload;->deleteRec(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 512
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method public static inject(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/rpgmv/RpgmvDetector$Result;Lcn/mhook/rpgmv/RpgmvPayload$Progress;)Ljava/io/File;
    .locals 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    .line 95
    const-string v5, " ("

    const-string v6, "rpgmv-cheat-allinone.js"

    .line 0
    const-string/jumbo v7, "\u5f00\u59cb\u91cd\u6253\u5305\uff08\u5171 "

    const-string/jumbo v8, "\u65e0\u6cd5\u4ece URL \u63a8\u5bfc payload \u8def\u5f84: "

    const-string/jumbo v9, "\u5199\u5165: "

    const-string v10, "mvzhookScript \u6539\u5199: "

    const-string v11, "APK \u5185\u627e\u4e0d\u5230: "

    if-eqz v3, :cond_16

    .line 95
    iget-object v12, v3, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlEntry:Ljava/lang/String;

    if-eqz v12, :cond_16

    .line 98
    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvPayload;->releasePayload(Landroid/content/Context;)Ljava/io/File;

    move-result-object v12

    .line 99
    invoke-static {v12}, Lcn/mhook/rpgmv/RpgmvPayload;->readAll(Ljava/io/File;)[B

    move-result-object v12

    .line 100
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "payload: rpgmv-cheat-allinone.js ("

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v14, v12

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " B)"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v4, v13}, Lcn/mhook/rpgmv/RpgmvPayload;->log(Lcn/mhook/rpgmv/RpgmvPayload$Progress;Ljava/lang/String;)V

    .line 102
    new-instance v13, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v15

    move-object/from16 v16, v11

    new-instance v11, Ljava/lang/StringBuilder;

    move-object/from16 v17, v8

    const-string v8, "rpgmv_"

    invoke-direct {v11, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v18, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v11, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v13, v15, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 103
    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v13}, Ljava/io/File;->mkdirs()Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string/jumbo v1, "\u65e0\u6cd5\u521b\u5efa\u4e34\u65f6\u76ee\u5f55"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 104
    :cond_1
    :goto_0
    new-instance v7, Ljava/io/File;

    const-string v8, "rpgmv_stage.apk"

    invoke-direct {v7, v13, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 107
    iget-object v3, v3, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlEntry:Ljava/lang/String;

    .line 109
    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v11, "\u5165\u53e3: "

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Lcn/mhook/rpgmv/RpgmvPayload;->log(Lcn/mhook/rpgmv/RpgmvPayload$Progress;Ljava/lang/String;)V

    .line 110
    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v11, "\u6e90\u5305: "

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v19

    const-wide/16 v21, 0x400

    div-long v19, v19, v21

    move-object v15, v13

    move-object v11, v14

    div-long v13, v19, v21

    invoke-virtual {v8, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v13, " MB"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Lcn/mhook/rpgmv/RpgmvPayload;->log(Lcn/mhook/rpgmv/RpgmvPayload$Progress;Ljava/lang/String;)V

    .line 123
    new-instance v8, Ljava/util/zip/ZipFile;

    invoke-direct {v8, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 124
    :try_start_0
    invoke-virtual {v8, v3}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v13

    if-eqz v13, :cond_15

    .line 126
    invoke-virtual {v8, v13}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v13

    invoke-static {v13}, Lcn/mhook/rpgmv/RpgmvPayload;->readAll(Ljava/io/InputStream;)[B

    move-result-object v13

    .line 127
    new-instance v14, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_e

    move-object/from16 p3, v8

    :try_start_1
    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v14, v13, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 129
    invoke-virtual {v14, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 131
    const-string/jumbo v8, "\u5df2\u542b\u6ce8\u5165\u6807\u8bb0\uff0c\u4ec5\u66f4\u65b0 mvzhookScript \u4e0e payload"

    invoke-static {v4, v8}, Lcn/mhook/rpgmv/RpgmvPayload;->log(Lcn/mhook/rpgmv/RpgmvPayload$Progress;Ljava/lang/String;)V

    const/4 v8, 0x1

    goto :goto_1

    :cond_2
    const/4 v8, 0x0

    .line 134
    :goto_1
    invoke-static {v14, v6}, Lcn/mhook/rpgmv/RpgmvPayload;->rewriteMvzhookScript(Ljava/lang/String;Ljava/lang/String;)Lcn/mhook/rpgmv/RpgmvPayload$RewriteResult;

    move-result-object v6

    if-eqz v6, :cond_14

    .line 138
    iget-object v14, v6, Lcn/mhook/rpgmv/RpgmvPayload$RewriteResult;->html:Ljava/lang/String;

    const/16 v19, 0x1

    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v14, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v13

    .line 139
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v10, v6, Lcn/mhook/rpgmv/RpgmvPayload$RewriteResult;->oldValue:Ljava/lang/String;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v14, " -> "

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v14, v6, Lcn/mhook/rpgmv/RpgmvPayload$RewriteResult;->newValue:Ljava/lang/String;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v4, v10}, Lcn/mhook/rpgmv/RpgmvPayload;->log(Lcn/mhook/rpgmv/RpgmvPayload$Progress;Ljava/lang/String;)V

    .line 146
    iget-object v10, v6, Lcn/mhook/rpgmv/RpgmvPayload$RewriteResult;->newValue:Ljava/lang/String;

    invoke-static {v10}, Lcn/mhook/rpgmv/RpgmvPayload;->urlPathToAssetEntry(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_13

    .line 150
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    array-length v9, v12

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcn/mhook/rpgmv/RpgmvPayload;->log(Lcn/mhook/rpgmv/RpgmvPayload$Progress;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_d

    .line 151
    invoke-virtual/range {p3 .. p3}, Ljava/util/zip/ZipFile;->close()V

    .line 160
    new-instance v6, Ljava/util/zip/ZipFile;

    invoke-direct {v6, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 161
    :try_start_2
    new-instance v14, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v14, v1}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_b

    .line 163
    :try_start_3
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v1, v14}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_9

    .line 165
    :try_start_4
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->size()I

    move-result v9

    .line 167
    new-instance v11, Ljava/lang/StringBuilder;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    move-object/from16 v23, v1

    move-object/from16 v1, v18

    :try_start_5
    invoke-direct {v11, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v11, " \u4e2a\u6761\u76ee\uff0c\u6bcf 500 \u6761\u62a5\u4e00\u6b21\u8fdb\u5ea6\uff09..."

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcn/mhook/rpgmv/RpgmvPayload;->log(Lcn/mhook/rpgmv/RpgmvPayload$Progress;Ljava/lang/String;)V

    .line 168
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v1

    const/4 v11, 0x0

    :goto_2
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v17

    if-eqz v17, :cond_d

    .line 169
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v28, v17

    check-cast v28, Ljava/util/zip/ZipEntry;

    move-object/from16 p1, v1

    .line 170
    invoke-virtual/range {v28 .. v28}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v11, v11, 0x1

    move/from16 v20, v8

    .line 172
    rem-int/lit16 v8, v11, 0x1f4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    if-nez v8, :cond_3

    .line 173
    :try_start_6
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v12

    const-string v12, "  \u91cd\u6253\u5305 "

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v12, "/"

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Lcn/mhook/rpgmv/RpgmvPayload;->log(Lcn/mhook/rpgmv/RpgmvPayload$Progress;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object/from16 v13, v23

    goto/16 :goto_d

    :cond_3
    move-object/from16 v18, v12

    .line 175
    :goto_3
    :try_start_7
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 178
    const-string v12, "meta-inf/"

    invoke-virtual {v8, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    if-eqz v12, :cond_4

    .line 179
    :try_start_8
    const-string v12, ".sf"

    invoke-virtual {v8, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_5

    const-string v12, ".rsa"

    invoke-virtual {v8, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_5

    const-string v12, ".dsa"

    invoke-virtual {v8, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_5

    const-string v12, ".ec"

    .line 180
    invoke-virtual {v8, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_5

    const-string v12, ".mf"

    invoke-virtual {v8, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    if-eqz v8, :cond_4

    goto :goto_4

    .line 185
    :cond_4
    :try_start_9
    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    :cond_5
    :goto_4
    move/from16 v17, v9

    move/from16 v24, v11

    move-object/from16 p3, v13

    move-object/from16 v13, v23

    move-object/from16 v23, v10

    :goto_5
    const/4 v10, 0x0

    goto/16 :goto_9

    .line 189
    :cond_6
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    move-object/from16 v26, v13

    goto :goto_6

    :cond_7
    const/4 v8, 0x0

    move-object/from16 v26, v8

    .line 192
    :goto_6
    invoke-virtual/range {v28 .. v28}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v8
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    if-nez v8, :cond_8

    move/from16 v8, v19

    goto :goto_7

    :cond_8
    const/4 v8, 0x0

    :goto_7
    if-eqz v26, :cond_9

    xor-int/lit8 v27, v8, 0x1

    move-object/from16 v25, v1

    move-object/from16 v24, v14

    .line 195
    :try_start_a
    invoke-static/range {v23 .. v28}, Lcn/mhook/rpgmv/RpgmvPayload;->writeEntry(Ljava/util/zip/ZipOutputStream;Lcn/mhook/npatch/ZipUtil$CountingOutputStream;Ljava/lang/String;[BZLjava/util/zip/ZipEntry;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    move-object v1, v13

    move-object/from16 v13, v23

    move-object/from16 p3, v1

    move/from16 v17, v9

    move-object/from16 v23, v10

    move/from16 v24, v11

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object/from16 v13, v23

    move-object/from16 v14, v24

    goto/16 :goto_c

    :cond_9
    move/from16 v17, v9

    move-object/from16 p3, v13

    move-object/from16 v13, v23

    move-object/from16 v12, v28

    .line 197
    :try_start_b
    new-instance v9, Ljava/util/zip/ZipEntry;

    invoke-direct {v9, v1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 198
    invoke-static {v9, v12, v8}, Lcn/mhook/rpgmv/RpgmvPayload;->applyMethod(Ljava/util/zip/ZipEntry;Ljava/util/zip/ZipEntry;Z)V

    move-object/from16 v23, v10

    move/from16 v24, v11

    .line 202
    invoke-virtual {v14}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->count()J

    move-result-wide v10

    xor-int/lit8 v8, v8, 0x1

    invoke-static {v10, v11, v9, v1, v8}, Lcn/mhook/rpgmv/RpgmvPayload;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;Z)V

    .line 203
    invoke-virtual {v13, v9}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 204
    invoke-virtual {v6, v12}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    const/high16 v8, 0x10000

    .line 205
    :try_start_c
    new-array v8, v8, [B

    .line 207
    :goto_8
    invoke-virtual {v1, v8}, Ljava/io/InputStream;->read([B)I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_a

    const/4 v10, 0x0

    invoke-virtual {v13, v8, v10, v9}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    goto :goto_8

    :cond_a
    const/4 v10, 0x0

    if-eqz v1, :cond_b

    .line 208
    :try_start_d
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 209
    :cond_b
    invoke-virtual {v13}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    :goto_9
    move-object/from16 v1, p1

    move/from16 v9, v17

    move-object/from16 v12, v18

    move/from16 v8, v20

    move-object/from16 v10, v23

    move/from16 v11, v24

    move-object/from16 v23, v13

    move-object/from16 v13, p3

    goto/16 :goto_2

    :catchall_2
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_c

    .line 204
    :try_start_e
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    goto :goto_a

    :catchall_3
    move-exception v0

    :try_start_f
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_a
    throw v2

    :cond_d
    move/from16 v20, v8

    move-object/from16 v18, v12

    move-object/from16 v13, v23

    move-object/from16 v23, v10

    const/16 v17, 0x1

    move-object/from16 v16, v18

    const/16 v18, 0x0

    move-object v1, v15

    move/from16 v3, v19

    move-object/from16 v15, v23

    .line 214
    invoke-static/range {v13 .. v18}, Lcn/mhook/rpgmv/RpgmvPayload;->writeEntry(Ljava/util/zip/ZipOutputStream;Lcn/mhook/npatch/ZipUtil$CountingOutputStream;Ljava/lang/String;[BZLjava/util/zip/ZipEntry;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 216
    :try_start_10
    invoke-virtual {v13}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    :try_start_11
    invoke-virtual {v14}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_b

    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V

    .line 219
    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v8, "\u91cd\u6253\u5305\u5b8c\u6210: "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v6, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " B"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcn/mhook/rpgmv/RpgmvPayload;->log(Lcn/mhook/rpgmv/RpgmvPayload$Progress;Ljava/lang/String;)V

    .line 222
    new-instance v6, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v8

    const-string v9, "mhook_cert.der"

    invoke-direct {v6, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 223
    new-instance v8, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v10

    const-string v11, "mhook_key.pk8"

    invoke-direct {v8, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 224
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_e

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v10

    if-nez v10, :cond_10

    .line 225
    :cond_e
    invoke-static {v0, v9}, Lcn/mhook/rpgmv/RpgmvPayload;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v9

    .line 226
    invoke-static {v0, v11}, Lcn/mhook/rpgmv/RpgmvPayload;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v9, :cond_f

    .line 227
    invoke-static {v6, v9}, Lcn/mhook/rpgmv/RpgmvPayload;->writeFile(Ljava/io/File;[B)V

    :cond_f
    if-eqz v0, :cond_10

    .line 228
    invoke-static {v8, v0}, Lcn/mhook/rpgmv/RpgmvPayload;->writeFile(Ljava/io/File;[B)V

    .line 230
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v9, "V2/V3 \u91cd\u7b7e\u4e2d\uff08"

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v9

    div-long v9, v9, v21

    div-long v9, v9, v21

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, " MB\uff09..."

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcn/mhook/rpgmv/RpgmvPayload;->log(Lcn/mhook/rpgmv/RpgmvPayload$Progress;Ljava/lang/String;)V

    .line 231
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 232
    new-instance v0, Lcn/mhook/npatch/DerSignatureKey;

    invoke-direct {v0, v6, v8}, Lcn/mhook/npatch/DerSignatureKey;-><init>(Ljava/io/File;Ljava/io/File;)V

    invoke-static {v7, v0, v3, v3}, Lbin/mt/apksign/V2V3SchemeSigner;->sign(Ljava/io/File;Lbin/mt/apksign/key/SignatureKey;ZZ)V

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u7b7e\u540d\u5b8c\u6210\uff08"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sub-long/2addr v11, v9

    const-wide/16 v8, 0x3e8

    div-long/2addr v11, v8

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v3, "s\uff09"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcn/mhook/rpgmv/RpgmvPayload;->log(Lcn/mhook/rpgmv/RpgmvPayload$Progress;Ljava/lang/String;)V

    .line 235
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_11

    .line 236
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 238
    :cond_11
    invoke-static {v7, v2}, Lcn/mhook/rpgmv/RpgmvPayload;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u6ce8\u5165\u5b8c\u6210: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    div-long v5, v5, v21

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " KB)"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v20, :cond_12

    .line 240
    const-string v3, " [payload \u5df2\u66f4\u65b0]"

    goto :goto_b

    :cond_12
    const-string v3, " [\u9996\u6b21\u6ce8\u5165]"

    :goto_b
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 239
    invoke-static {v4, v0}, Lcn/mhook/rpgmv/RpgmvPayload;->log(Lcn/mhook/rpgmv/RpgmvPayload$Progress;Ljava/lang/String;)V

    .line 242
    :try_start_12
    invoke-static {v1}, Lcn/mhook/rpgmv/RpgmvPayload;->deleteRec(Ljava/io/File;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_4

    :catchall_4
    return-object v2

    :catchall_5
    move-exception v0

    goto :goto_c

    :catchall_6
    move-exception v0

    move-object/from16 v13, v23

    goto :goto_c

    :catchall_7
    move-exception v0

    move-object v13, v1

    :goto_c
    move-object v1, v0

    .line 160
    :goto_d
    :try_start_13
    invoke-virtual {v13}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_8

    goto :goto_e

    :catchall_8
    move-exception v0

    :try_start_14
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e
    throw v1
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_9

    :catchall_9
    move-exception v0

    move-object v1, v0

    :try_start_15
    invoke-virtual {v14}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_a

    goto :goto_f

    :catchall_a
    move-exception v0

    :try_start_16
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_f
    throw v1
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_b

    :catchall_b
    move-exception v0

    move-object v1, v0

    :try_start_17
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_c

    goto :goto_10

    :catchall_c
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_10
    throw v1

    .line 148
    :cond_13
    :try_start_18
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v17

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v6, Lcn/mhook/rpgmv/RpgmvPayload$RewriteResult;->newValue:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 136
    :cond_14
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "\u672a\u627e\u5230 mvzhookScript \u5b57\u6bb5\uff0c\u672c\u5305\u53ef\u80fd\u4e0d\u662f TN \u5c01\u88c5\u7248"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15
    move-object/from16 p3, v8

    .line 125
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v16

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_d

    :catchall_d
    move-exception v0

    goto :goto_11

    :catchall_e
    move-exception v0

    move-object/from16 p3, v8

    :goto_11
    move-object v1, v0

    .line 123
    :try_start_19
    invoke-virtual/range {p3 .. p3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_f

    goto :goto_12

    :catchall_f
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_12
    throw v1

    .line 96
    :cond_16
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "\u672a\u627e\u5230 HTML \u5165\u53e3\uff0c\u65e0\u6cd5\u6ce8\u5165"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static insertScriptBeforeBodyEnd(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 375
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n<script src=\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\"></script>\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 376
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 378
    const-string v1, "</body>"

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    if-ltz v1, :cond_1

    .line 380
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 382
    :cond_1
    const-string v1, "</html>"

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_2

    .line 384
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 387
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static log(Lcn/mhook/rpgmv/RpgmvPayload$Progress;Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 55
    :try_start_0
    invoke-interface {p0, p1}, Lcn/mhook/rpgmv/RpgmvPayload$Progress;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static readAll(Ljava/io/File;)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 484
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 485
    :try_start_0
    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvPayload;->readAll(Ljava/io/InputStream;)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 486
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 484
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

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 476
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 477
    new-array v1, v1, [B

    .line 479
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 480
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static readAsset(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 0

    .line 468
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 469
    :try_start_1
    invoke-static {p0}, Lcn/mhook/rpgmv/RpgmvPayload;->readAll(Ljava/io/InputStream;)[B

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_0

    .line 470
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_0
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_1

    .line 468
    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static releasePayload(Landroid/content/Context;)Ljava/io/File;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "rpgmv"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 68
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 69
    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u65e0\u6cd5\u521b\u5efa\u76ee\u5f55: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 71
    :cond_1
    :goto_0
    new-instance v1, Ljava/io/File;

    const-string v2, "rpgmv-cheat-allinone.js"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 72
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "rpgmv/rpgmv-cheat-allinone.js"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 73
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 v2, 0x10000

    .line 74
    :try_start_1
    new-array v2, v2, [B

    .line 76
    :goto_1
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_2

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 77
    :cond_2
    :try_start_2
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_3
    return-object v1

    :catchall_0
    move-exception v1

    .line 72
    :try_start_3
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p0, :cond_4

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_3
    throw v0
.end method

.method private static replaceLastPathSegment(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    .line 355
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    const/16 v1, 0x3f

    .line 356
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-gez v1, :cond_1

    move-object v3, p0

    goto :goto_0

    .line 357
    :cond_1
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :goto_0
    if-gez v1, :cond_2

    .line 358
    const-string p0, ""

    goto :goto_1

    :cond_2
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :goto_1
    const/16 v1, 0x2f

    .line 359
    invoke-virtual {v3, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-gez v1, :cond_3

    return-object v0

    .line 361
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    return-object v0

    .line 362
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v3, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    :goto_2
    return-object v0
.end method

.method static rewriteMvzhookScript(Ljava/lang/String;Ljava/lang/String;)Lcn/mhook/rpgmv/RpgmvPayload$RewriteResult;
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    if-nez p1, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    .line 292
    :cond_1
    :goto_0
    const-string v3, "mvzhookScript"

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    if-gez v2, :cond_2

    return-object v0

    .line 294
    :cond_2
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v2, v3

    move v3, v2

    .line 299
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_3

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v4

    if-eqz v4, :cond_3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 300
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x3a

    if-eq v4, v5, :cond_4

    goto :goto_0

    :cond_4
    :goto_2
    add-int/lit8 v3, v3, 0x1

    .line 302
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_5

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_2

    .line 303
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v3, v4, :cond_6

    return-object v0

    .line 304
    :cond_6
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x22

    if-eq v4, v5, :cond_7

    const/16 v5, 0x27

    if-eq v4, v5, :cond_7

    goto :goto_0

    :cond_7
    add-int/lit8 v3, v3, 0x1

    .line 308
    invoke-virtual {p0, v4, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-gez v2, :cond_8

    return-object v0

    .line 311
    :cond_8
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 312
    invoke-static {v4, p1}, Lcn/mhook/rpgmv/RpgmvPayload;->replaceLastPathSegment(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_a

    .line 313
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    goto :goto_3

    .line 315
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 316
    new-instance v0, Lcn/mhook/rpgmv/RpgmvPayload$RewriteResult;

    invoke-direct {v0, p0, v4, p1}, Lcn/mhook/rpgmv/RpgmvPayload$RewriteResult;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    :goto_3
    return-object v0
.end method

.method static urlPathToAssetEntry(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    .line 333
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 335
    :cond_0
    const-string v1, "://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_2

    add-int/lit8 v1, v1, 0x3

    const/16 v2, 0x2f

    .line 337
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-gez v1, :cond_1

    return-object v0

    .line 339
    :cond_1
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_2
    const/16 v1, 0x3f

    .line 341
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-ltz v1, :cond_3

    .line 342
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_3
    const/16 v1, 0x23

    .line 343
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_4

    .line 344
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 345
    :cond_4
    :goto_0
    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 346
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    return-object v0

    .line 347
    :cond_6
    const-string v0, "assets/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    return-object p0

    .line 348
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_8
    :goto_1
    return-object v0
.end method

.method private static writeEntry(Ljava/util/zip/ZipOutputStream;Lcn/mhook/npatch/ZipUtil$CountingOutputStream;Ljava/lang/String;[BZLjava/util/zip/ZipEntry;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 401
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p2}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    if-eqz p5, :cond_0

    .line 403
    invoke-virtual {p5}, Ljava/util/zip/ZipEntry;->getTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setTime(J)V

    .line 404
    invoke-virtual {p5}, Ljava/util/zip/ZipEntry;->getComment()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p5}, Ljava/util/zip/ZipEntry;->getComment()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {v0, p5}, Ljava/util/zip/ZipEntry;->setComment(Ljava/lang/String;)V

    :cond_0
    if-eqz p4, :cond_1

    const/16 p5, 0x8

    .line 407
    invoke-virtual {v0, p5}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    goto :goto_0

    :cond_1
    const/4 p5, 0x0

    .line 410
    invoke-virtual {v0, p5}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 411
    array-length p5, p3

    int-to-long v1, p5

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 412
    array-length p5, p3

    int-to-long v1, p5

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 413
    new-instance p5, Ljava/util/zip/CRC32;

    invoke-direct {p5}, Ljava/util/zip/CRC32;-><init>()V

    .line 414
    invoke-virtual {p5, p3}, Ljava/util/zip/CRC32;->update([B)V

    .line 415
    invoke-virtual {p5}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    .line 417
    :goto_0
    invoke-virtual {p1}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->count()J

    move-result-wide v1

    invoke-static {v1, v2, v0, p2, p4}, Lcn/mhook/rpgmv/RpgmvPayload;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;Z)V

    .line 418
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 419
    invoke-virtual {p0, p3}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 420
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    return-void
.end method

.method private static writeFile(Ljava/io/File;[B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 490
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 491
    :cond_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 492
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 493
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_0
    move-exception p0

    .line 491
    :try_start_1
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method
