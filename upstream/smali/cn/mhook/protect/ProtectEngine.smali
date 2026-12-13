.class public final Lcn/mhook/protect/ProtectEngine;
.super Ljava/lang/Object;
.source "ProtectEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/protect/ProtectEngine$Throwing;,
        Lcn/mhook/protect/ProtectEngine$CountingOutputStream;
    }
.end annotation


# static fields
.field private static final DATA_EXT:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final DPT_MASTER_OB:[B

.field private static volatile DPT_META:Ljava/lang/String; = null

.field public static final ENABLE_HWID:Z = false

.field private static N_CLOADER:Ljava/lang/String;

.field private static N_DATALOADER:Ljava/lang/String;

.field private static N_DPT:Ljava/lang/String;

.field private static N_FACTORY:Ljava/lang/String;

.field private static N_GUARD:Ljava/lang/String;

.field private static N_LOGKILL:Ljava/lang/String;

.field private static N_NOLEAK:Ljava/lang/String;

.field private static N_SOLOADER:Ljava/lang/String;

.field private static N_STRDEC:Ljava/lang/String;

.field private static final RND:Ljava/util/Random;

.field private static volatile WBC_KEY:[B


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 48
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lcn/mhook/protect/ProtectEngine;->RND:Ljava/util/Random;

    const/16 v0, 0x20

    .line 555
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcn/mhook/protect/ProtectEngine;->DPT_MASTER_OB:[B

    .line 869
    new-instance v0, Ljava/util/HashSet;

    const/16 v1, 0xd

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "json"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string/jumbo v3, "xml"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "dat"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "db"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "bin"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "cfg"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "ini"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "conf"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "properties"

    aput-object v3, v1, v2

    const/16 v2, 0x9

    const-string/jumbo v3, "txt"

    aput-object v3, v1, v2

    const/16 v2, 0xa

    const-string v3, "csv"

    aput-object v3, v1, v2

    const/16 v2, 0xb

    const-string/jumbo v3, "yaml"

    aput-object v3, v1, v2

    const/16 v2, 0xc

    const-string/jumbo v3, "yml"

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcn/mhook/protect/ProtectEngine;->DATA_EXT:Ljava/util/Set;

    return-void

    :array_0
    .array-data 1
        -0x38t
        -0x13t
        -0x36t
        -0x36t
        -0x32t
        -0x1ft
        -0x2bt
        -0x2ft
        -0x12t
        -0x40t
        -0x24t
        -0x6ct
        -0xft
        -0x36t
        -0x6at
        -0x69t
        -0x64t
        -0x3ct
        -0x39t
        -0x3at
        -0x3ft
        -0x40t
        -0x3dt
        -0x3et
        -0x33t
        -0x34t
        -0x31t
        -0x32t
        -0x37t
        -0x38t
        -0x35t
        -0x36t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V
    .locals 2

    .line 1513
    const-string v0, "resources.arsc"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_0

    goto :goto_0

    .line 1515
    :cond_0
    :try_start_0
    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p3

    const-string v0, "UTF-8"

    invoke-virtual {p3, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p3

    array-length p3, p3

    const-wide/16 v0, 0x1e

    add-long/2addr p0, v0

    int-to-long v0, p3

    add-long/2addr p0, v0

    const-wide/16 v0, 0x4

    .line 1516
    rem-long/2addr p0, v0

    sub-long p0, v0, p0

    rem-long/2addr p0, v0

    long-to-int p0, p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    add-int/lit8 p1, p0, 0x4

    .line 1519
    new-array p1, p1, [B

    const/4 p3, 0x0

    const/16 v0, -0x5b

    .line 1520
    aput-byte v0, p1, p3

    const/4 p3, 0x1

    .line 1521
    aput-byte v0, p1, p3

    and-int/lit16 p3, p0, 0xff

    int-to-byte p3, p3

    const/4 v0, 0x2

    .line 1523
    aput-byte p3, p1, v0

    shr-int/lit8 p0, p0, 0x8

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 p3, 0x3

    .line 1524
    aput-byte p0, p1, p3

    .line 1525
    invoke-virtual {p2, p1}, Ljava/util/zip/ZipEntry;->setExtra([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1631
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_0
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 p1, 0x10000

    .line 1632
    :try_start_1
    new-array p1, p1, [B

    .line 1634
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

    .line 1635
    :cond_0
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    .line 1631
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

.method private static dataEncApk(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/protect/ProtectConfig;Lcn/mhook/npatch/IProgress;)Ljava/io/File;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    .line 873
    new-instance v3, Ljava/io/File;

    const-string v4, "dataloader.dex"

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 874
    const-string v4, "protect/dataloader.dex"

    move-object/from16 v5, p0

    invoke-static {v5, v4, v3}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 876
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_0

    .line 878
    :try_start_0
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 879
    const-string v5, "Lcn/mhook/protect/rt/DataLoader;"

    sget-object v6, Lcn/mhook/protect/ProtectEngine;->N_DATALOADER:Ljava/lang/String;

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 880
    invoke-static {v3}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v5

    invoke-static {v5, v4, v1}, Lcn/mhook/protect/DexRename;->rename([BLjava/util/Map;Ljava/io/File;)[B

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 882
    :catchall_0
    invoke-static {v3}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-nez v3, :cond_1

    .line 886
    const-string v1, "  data_enc\uff1adataloader.dex \u7f3a\u5931\uff0c\u8df3\u8fc7"

    invoke-interface {v2, v1}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object v0

    .line 889
    :cond_1
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 890
    new-instance v5, Ljava/util/zip/ZipFile;

    invoke-direct {v5, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 891
    :try_start_1
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v6

    :cond_2
    :goto_1
    invoke-interface {v6}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_d

    const-string v8, "assets/"

    if-eqz v7, :cond_5

    .line 892
    :try_start_2
    invoke-interface {v6}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/zip/ZipEntry;

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v7

    .line 893
    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    const-string v8, "assets/mhook_protect/"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    goto :goto_1

    :cond_3
    const/16 v8, 0x2e

    .line 894
    invoke-virtual {v7, v8}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v8

    if-gez v8, :cond_4

    goto :goto_1

    :cond_4
    add-int/lit8 v8, v8, 0x1

    .line 896
    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 897
    sget-object v9, Lcn/mhook/protect/ProtectEngine;->DATA_EXT:Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_d

    goto :goto_1

    .line 899
    :cond_5
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V

    .line 900
    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 901
    const-string v1, "  data_enc\uff1a\u65e0\u53ef\u52a0\u5bc6\u8d44\u6e90\uff0c\u8df3\u8fc7"

    invoke-interface {v2, v1}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object v0

    :cond_6
    const/16 v5, 0x10

    .line 904
    new-array v6, v5, [B

    .line 905
    new-instance v7, Ljava/security/SecureRandom;

    invoke-direct {v7}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v7, v6}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 906
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v10, 0x0

    :goto_2
    if-ge v10, v5, :cond_7

    .line 907
    aget-byte v11, v6, v10

    invoke-static {v11}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    const-string v12, "%02x"

    invoke-static {v12, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 908
    :cond_7
    new-instance v5, Ljava/io/File;

    const-string v10, "protect_data.apk"

    invoke-direct {v5, v1, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 910
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 911
    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v10

    const/4 v12, 0x1

    :cond_8
    :goto_3
    invoke-interface {v10}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v13

    if-eqz v13, :cond_9

    .line 912
    invoke-interface {v10}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/zip/ZipEntry;

    invoke-virtual {v13}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v13
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_b

    if-le v13, v12, :cond_8

    move v12, v13

    goto :goto_3

    .line 915
    :cond_9
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    .line 917
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 918
    :try_start_4
    new-instance v10, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v10, v0}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_9

    .line 919
    :try_start_5
    new-instance v13, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v13, v10}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    const/high16 v0, 0x10000

    .line 920
    :try_start_6
    new-array v14, v0, [B

    .line 921
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v15

    const/16 p0, 0x1

    const/16 p3, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    :goto_4
    invoke-interface {v15}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 922
    invoke-interface {v15}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    move-object/from16 v16, v5

    .line 923
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v17, v7

    .line 924
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v18, v8

    .line 925
    const-string v8, "meta-inf/"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_b

    const-string v8, ".sf"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_a

    const-string v8, ".rsa"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_a

    const-string v8, ".dsa"

    .line 926
    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_a

    const-string v8, ".ec"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_b

    :cond_a
    move-object/from16 v19, v4

    move-object/from16 v20, v6

    move/from16 v6, p3

    goto/16 :goto_a

    .line 929
    :cond_b
    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 930
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "assets/mhook_protect/data/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v5, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ".enc"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 931
    invoke-static {v1, v0}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object v0

    invoke-static {v6, v0}, Lcn/mhook/protect/ProtectEngine;->encrypt([B[B)[B

    move-result-object v0

    .line 930
    invoke-static {v13, v5, v0}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v5, v16

    move-object/from16 v7, v17

    move-object/from16 v8, v18

    goto/16 :goto_4

    .line 935
    :cond_c
    invoke-static {v5}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v7

    if-lez v7, :cond_e

    .line 936
    invoke-static {v1, v0}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 938
    :try_start_7
    filled-new-array/range {p3 .. p3}, [I

    move-result-object v0

    .line 939
    invoke-static {v7, v0}, Lcn/mhook/protect/DexAssetOpen;->rewriteDex([B[I)[B

    move-result-object v8
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-eqz v8, :cond_d

    .line 940
    :try_start_8
    aget v0, v0, p3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    add-int/2addr v11, v0

    move-object v7, v8

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v7, v8

    goto :goto_6

    :cond_d
    :goto_5
    move-object/from16 v19, v4

    move-object/from16 v20, v6

    goto :goto_7

    :catchall_2
    move-exception v0

    .line 942
    :goto_6
    :try_start_9
    const-string v8, "ProtectEngine"

    move-object/from16 v19, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v6

    const-string v6, "dataenc "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 944
    :goto_7
    invoke-static {v13, v5, v7}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    goto :goto_b

    :cond_e
    move-object/from16 v19, v4

    move-object/from16 v20, v6

    .line 947
    new-instance v4, Ljava/util/zip/ZipEntry;

    invoke-direct {v4, v5}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 948
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v6

    if-nez v6, :cond_f

    move/from16 v6, p3

    .line 949
    invoke-virtual {v4, v6}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 950
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 951
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 952
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_8

    :cond_f
    const/16 v6, 0x8

    .line 954
    invoke-virtual {v4, v6}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 956
    :goto_8
    invoke-virtual {v10}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count()J

    move-result-wide v6

    invoke-static {v6, v7, v4, v5}, Lcn/mhook/protect/ProtectEngine;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 957
    invoke-virtual {v13, v4}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 958
    invoke-virtual {v1, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 960
    :goto_9
    :try_start_a
    invoke-virtual {v4, v14}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v5, -0x1

    if-eq v0, v5, :cond_10

    const/4 v6, 0x0

    invoke-virtual {v13, v14, v6, v0}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_9

    :cond_10
    const/4 v6, 0x0

    if-eqz v4, :cond_11

    .line 961
    :try_start_b
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 962
    :cond_11
    invoke-virtual {v13}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :goto_a
    move/from16 p3, v6

    :goto_b
    move-object/from16 v5, v16

    move-object/from16 v7, v17

    move-object/from16 v8, v18

    move-object/from16 v4, v19

    move-object/from16 v6, v20

    goto/16 :goto_4

    :catchall_3
    move-exception v0

    move-object v2, v0

    if-eqz v4, :cond_12

    .line 958
    :try_start_c
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    goto :goto_c

    :catchall_4
    move-exception v0

    :try_start_d
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_12
    :goto_c
    throw v2

    :cond_13
    move-object/from16 v16, v5

    move-object/from16 v17, v7

    if-lez v11, :cond_14

    .line 965
    const-string v0, "assets/mhook_protect/data.cfg"

    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-static {v13, v0, v4}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    .line 966
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "classes"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ".dex"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0, v3}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    .line 968
    :cond_14
    :try_start_e
    invoke-virtual {v13}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    :try_start_f
    invoke-virtual {v10}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    .line 969
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  data_enc\uff1a\u52a0\u5bc6 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u8d44\u6e90\uff0c\u91cd\u5b9a\u5411 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5904 open"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object v16

    :catchall_5
    move-exception v0

    move-object v2, v0

    .line 917
    :try_start_10
    invoke-virtual {v13}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    goto :goto_d

    :catchall_6
    move-exception v0

    :try_start_11
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d
    throw v2
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    :catchall_7
    move-exception v0

    move-object v2, v0

    :try_start_12
    invoke-virtual {v10}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    goto :goto_e

    :catchall_8
    move-exception v0

    :try_start_13
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e
    throw v2
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    :catchall_9
    move-exception v0

    move-object v2, v0

    :try_start_14
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_a

    goto :goto_f

    :catchall_a
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_f
    throw v2

    :catchall_b
    move-exception v0

    move-object v2, v0

    .line 910
    :try_start_15
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_c

    goto :goto_10

    :catchall_c
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_10
    throw v2

    :catchall_d
    move-exception v0

    move-object v1, v0

    .line 890
    :try_start_16
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_e

    goto :goto_11

    :catchall_e
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_11
    throw v1
.end method

.method static deriveDptKey([B)[B
    .locals 5

    const/16 v0, 0x10

    const/16 v1, 0x20

    .line 565
    :try_start_0
    new-array v2, v1, [B

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 566
    sget-object v4, Lcn/mhook/protect/ProtectEngine;->DPT_MASTER_OB:[B

    aget-byte v4, v4, v3

    xor-int/lit16 v4, v4, 0xa5

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 567
    :cond_0
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 568
    invoke-virtual {v1, v2}, Ljava/security/MessageDigest;->update([B)V

    .line 569
    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 570
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 572
    :catch_0
    new-array p0, v0, [B

    return-object p0
.end method

.method static descToName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 60
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    const/16 v1, 0x2e

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static deviceId()Ljava/lang/String;
    .locals 3

    .line 606
    const-string/jumbo v0, "|"

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 608
    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/protect/ProtectEngine;->sha256Hex([B)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 610
    :catch_0
    const-string v0, ""

    return-object v0
.end method

.method private static dexClassIndex(Ljava/lang/String;)I
    .locals 3

    .line 530
    const-string v0, ".dex"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const-string v0, "classes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 531
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x4

    const/4 v2, 0x7

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 532
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 534
    :cond_1
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_2
    :goto_0
    return v1
.end method

.method private static dptApk(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/protect/ProtectConfig;Lcn/mhook/npatch/IProgress;Ljava/lang/String;Z)Ljava/io/File;
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v0, p3

    move-object/from16 v4, p4

    .line 638
    new-instance v5, Ljava/io/File;

    const-string v6, "dpt.dex"

    invoke-direct {v5, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 639
    const-string v6, "protect/dpt.dex"

    invoke-static {v1, v6, v5}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 641
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-lez v6, :cond_0

    .line 643
    :try_start_0
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 644
    const-string v7, "Lcn/mhook/protect/rt/ProtectFactory;"

    sget-object v8, Lcn/mhook/protect/ProtectEngine;->N_FACTORY:Ljava/lang/String;

    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 645
    const-string v7, "Lcn/mhook/protect/rt/ProtectClassLoader;"

    sget-object v8, Lcn/mhook/protect/ProtectEngine;->N_CLOADER:Ljava/lang/String;

    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 646
    const-string v7, "Lcn/mhook/protect/rt/DptPayload;"

    sget-object v8, Lcn/mhook/protect/ProtectEngine;->N_DPT:Ljava/lang/String;

    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 647
    invoke-static {v5}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v7

    invoke-static {v7, v6, v3}, Lcn/mhook/protect/DexRename;->rename([BLjava/util/Map;Ljava/io/File;)[B

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 649
    :catchall_0
    invoke-static {v5}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v5

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    if-nez v5, :cond_1

    .line 653
    const-string v0, "  DPT\uff1adpt.dex \u7f3a\u5931\uff0c\u8df3\u8fc7"

    invoke-interface {v4, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object v2

    :cond_1
    const/16 v6, 0x10

    .line 656
    new-array v7, v6, [B

    .line 657
    new-instance v8, Ljava/security/SecureRandom;

    invoke-direct {v8}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v8, v7}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 658
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v6, :cond_2

    .line 659
    aget-byte v11, v7, v10

    invoke-static {v11}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    const-string v12, "%02x"

    invoke-static {v12, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 660
    :cond_2
    invoke-static {v7}, Lcn/mhook/protect/ProtectEngine;->deriveDptKey([B)[B

    move-result-object v6

    .line 662
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v10, "L"

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v10, 0x2e

    const/16 v11, 0x2f

    move-object/from16 v12, p5

    invoke-virtual {v12, v10, v11}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, "/"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 663
    iget-object v10, v0, Lcn/mhook/protect/ProtectConfig;->choices:Ljava/util/LinkedHashMap;

    const-string v11, "obfScope"

    invoke-virtual {v10, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    const-string/jumbo v11, "\u5168\u90e8"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    .line 664
    iget-object v11, v0, Lcn/mhook/protect/ProtectConfig;->texts:Ljava/util/LinkedHashMap;

    const-string v12, "obfInclude"

    invoke-virtual {v11, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 665
    iget-object v0, v0, Lcn/mhook/protect/ProtectConfig;->texts:Ljava/util/LinkedHashMap;

    const-string v12, "exclude"

    invoke-virtual {v0, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz p6, :cond_3

    .line 669
    new-instance v0, Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda1;-><init>()V

    move-object v12, v0

    goto :goto_2

    .line 671
    :cond_3
    new-instance v12, Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda2;

    invoke-direct {v12, v7, v10, v11, v0}, Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 681
    :goto_2
    const-string v7, ""

    .line 682
    :try_start_1
    new-instance v10, Ljava/util/zip/ZipFile;

    invoke-direct {v10, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 683
    :try_start_2
    const-string v0, "AndroidManifest.xml"

    invoke-static {v10, v0}, Lcn/mhook/protect/ProtectEngine;->readEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_4

    .line 685
    invoke-static {v0}, Lcn/mhook/protect/AxmlLib;->getAppComponentFactory([B)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_4

    move-object v7, v0

    .line 688
    :cond_4
    :try_start_3
    invoke-virtual {v10}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v11, v0

    .line 682
    :try_start_4
    invoke-virtual {v10}, Ljava/util/zip/ZipFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    :try_start_5
    invoke-virtual {v11, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v11
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 691
    :catchall_3
    :goto_4
    new-instance v0, Ljava/io/File;

    const-string v10, "protect_dpt.apk"

    invoke-direct {v0, v3, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 693
    new-instance v10, Ljava/util/zip/ZipFile;

    invoke-direct {v10, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 694
    :try_start_6
    invoke-virtual {v10}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v11

    const/4 v14, 0x1

    :cond_5
    :goto_5
    invoke-interface {v11}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v15

    if-eqz v15, :cond_6

    .line 695
    invoke-interface {v11}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/zip/ZipEntry;

    invoke-virtual {v15}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v15
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_e

    if-le v15, v14, :cond_5

    move v14, v15

    goto :goto_5

    .line 698
    :cond_6
    invoke-virtual {v10}, Ljava/util/zip/ZipFile;->close()V

    .line 701
    new-instance v10, Ljava/util/zip/ZipFile;

    invoke-direct {v10, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 702
    :try_start_7
    new-instance v11, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;

    new-instance v15, Ljava/io/FileOutputStream;

    invoke-direct {v15, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v11, v15}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_c

    .line 703
    :try_start_8
    new-instance v15, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v15, v11}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_a

    const/16 p3, 0x1

    const/high16 v13, 0x10000

    .line 704
    :try_start_9
    new-array v13, v13, [B

    .line 705
    invoke-virtual {v10}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v16

    move-object/from16 p5, v0

    const/4 v0, 0x0

    const/4 v9, 0x0

    const/16 v17, 0x0

    :goto_6
    invoke-interface/range {v16 .. v16}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v18
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    const-string v2, ".dex"

    move-object/from16 p6, v11

    const-string v11, "classes.dex"

    if-eqz v18, :cond_10

    .line 706
    :try_start_a
    invoke-interface/range {v16 .. v16}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v18

    move/from16 v19, v14

    move-object/from16 v14, v18

    check-cast v14, Ljava/util/zip/ZipEntry;

    move/from16 v18, v0

    .line 707
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    .line 708
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 709
    const-string v1, "meta-inf/"

    invoke-virtual {v4, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, ".sf"

    invoke-virtual {v4, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, ".rsa"

    invoke-virtual {v4, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, ".dsa"

    .line 710
    invoke-virtual {v4, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, ".ec"

    invoke-virtual {v4, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    :cond_7
    move-object v4, v12

    const/4 v2, 0x0

    goto/16 :goto_a

    .line 713
    :cond_8
    invoke-static {v0}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_b

    .line 714
    invoke-static {v10, v14}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object v1

    .line 715
    invoke-static {v1, v12, v3}, Lcn/mhook/protect/DexClassSplit;->split([BLjava/util/function/Predicate;Ljava/io/File;)Lcn/mhook/protect/DexClassSplit$Result;

    move-result-object v4

    .line 716
    iget-object v14, v4, Lcn/mhook/protect/DexClassSplit$Result;->payload:[B

    if-eqz v14, :cond_a

    iget v14, v4, Lcn/mhook/protect/DexClassSplit$Result;->extracted:I

    if-lez v14, :cond_a

    .line 717
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "assets/mhook_protect/payload"

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v4, Lcn/mhook/protect/DexClassSplit$Result;->payload:[B

    invoke-static {v6, v2}, Lcn/mhook/protect/ProtectEngine;->encrypt([B[B)[B

    move-result-object v2

    invoke-static {v15, v1, v2}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    add-int/lit8 v9, v9, 0x1

    .line 719
    iget v1, v4, Lcn/mhook/protect/DexClassSplit$Result;->extracted:I

    add-int v1, v18, v1

    .line 720
    iget-object v2, v4, Lcn/mhook/protect/DexClassSplit$Result;->keep:[B

    if-eqz v2, :cond_9

    iget v2, v4, Lcn/mhook/protect/DexClassSplit$Result;->kept:I

    if-lez v2, :cond_9

    .line 721
    iget-object v2, v4, Lcn/mhook/protect/DexClassSplit$Result;->keep:[B

    invoke-static {v15, v0, v2}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    .line 722
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    move-object/from16 v2, p1

    move/from16 v17, p3

    goto :goto_7

    :cond_9
    move-object/from16 v2, p1

    :goto_7
    move-object/from16 v4, p4

    move-object/from16 v11, p6

    move v0, v1

    move/from16 v14, v19

    move-object/from16 v1, p0

    goto/16 :goto_6

    .line 728
    :cond_a
    invoke-static {v15, v0, v1}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    .line 729
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v17, p3

    move-object/from16 v4, p4

    move-object/from16 v11, p6

    move/from16 v0, v18

    move/from16 v14, v19

    goto/16 :goto_6

    .line 732
    :cond_b
    new-instance v1, Ljava/util/zip/ZipEntry;

    invoke-direct {v1, v0}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 733
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v2

    if-nez v2, :cond_c

    const/4 v2, 0x0

    .line 734
    invoke-virtual {v1, v2}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    move-object v4, v12

    .line 735
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v11

    invoke-virtual {v1, v11, v12}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 736
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v11

    invoke-virtual {v1, v11, v12}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 737
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v11

    invoke-virtual {v1, v11, v12}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_8

    :cond_c
    move-object v4, v12

    const/16 v2, 0x8

    .line 739
    invoke-virtual {v1, v2}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 741
    :goto_8
    invoke-virtual/range {p6 .. p6}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count()J

    move-result-wide v11

    invoke-static {v11, v12, v1, v0}, Lcn/mhook/protect/ProtectEngine;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 742
    invoke-virtual {v15, v1}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 743
    invoke-virtual {v10, v14}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 745
    :goto_9
    :try_start_b
    invoke-virtual {v1, v13}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_d

    const/4 v2, 0x0

    invoke-virtual {v15, v13, v2, v0}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_9

    :cond_d
    const/4 v2, 0x0

    if-eqz v1, :cond_e

    .line 746
    :try_start_c
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 747
    :cond_e
    invoke-virtual {v15}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    :goto_a
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v11, p6

    move-object v12, v4

    move/from16 v0, v18

    move/from16 v14, v19

    move-object/from16 v4, p4

    goto/16 :goto_6

    :catchall_4
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_f

    .line 743
    :try_start_d
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_b

    :catchall_5
    move-exception v0

    :try_start_e
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f
    :goto_b
    throw v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    :catchall_6
    move-exception v0

    goto/16 :goto_d

    :cond_10
    move/from16 v18, v0

    move/from16 v19, v14

    .line 749
    const-string/jumbo v0, "|"

    if-lez v9, :cond_13

    if-nez v17, :cond_11

    .line 752
    :try_start_f
    invoke-static {v15, v11, v5}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    goto :goto_c

    .line 754
    :cond_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "classes"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v14, v19, 0x1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v15, v1, v5}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    .line 756
    :goto_c
    const-string v1, "assets/mhook_protect/dpt.cfg"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "UTF-8"

    .line 757
    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    .line 756
    invoke-static {v15, v1, v2}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    .line 758
    new-instance v1, Ljava/io/File;

    const-string v2, "libdpt_arm64.so"

    invoke-direct {v1, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 759
    const-string v2, "protect/dpt/arm64-v8a/libdpt.so"

    move-object/from16 v4, p0

    invoke-static {v4, v2, v1}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 760
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_12

    const-string v2, "lib/arm64-v8a/libdpt.so"

    invoke-static {v1}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v1

    invoke-static {v15, v2, v1}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    .line 761
    :cond_12
    new-instance v1, Ljava/io/File;

    const-string v2, "libdpt_x86_64.so"

    invoke-direct {v1, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 762
    const-string v2, "protect/dpt/x86_64/libdpt.so"

    invoke-static {v4, v2, v1}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 763
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_13

    const-string v2, "lib/x86_64/libdpt.so"

    invoke-static {v1}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v1

    invoke-static {v15, v2, v1}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 765
    :cond_13
    :try_start_10
    invoke-virtual {v15}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    :try_start_11
    invoke-virtual/range {p6 .. p6}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_c

    invoke-virtual {v10}, Ljava/util/zip/ZipFile;->close()V

    if-nez v9, :cond_14

    .line 767
    invoke-virtual/range {p5 .. p5}, Ljava/io/File;->delete()Z

    .line 768
    const-string v0, "  DPT\uff1a\u65e0\u53ef\u62bd\u53d6\u7c7b\uff0c\u8df3\u8fc7"

    move-object/from16 v4, p4

    invoke-interface {v4, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object p1

    :cond_14
    move-object/from16 v4, p4

    .line 771
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/mhook/protect/ProtectEngine;->DPT_META:Ljava/lang/String;

    .line 772
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  \u62bd\u53d6 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u7c7b \u2192 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u52a0\u5bc6 payload\uff0c\u6ce8\u5165 dpt.dex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object p5

    :catchall_7
    move-exception v0

    move-object/from16 p6, v11

    :goto_d
    move-object v1, v0

    .line 701
    :try_start_12
    invoke-virtual {v15}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    goto :goto_e

    :catchall_8
    move-exception v0

    :try_start_13
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e
    throw v1
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    :catchall_9
    move-exception v0

    goto :goto_f

    :catchall_a
    move-exception v0

    move-object/from16 p6, v11

    :goto_f
    move-object v1, v0

    :try_start_14
    invoke-virtual/range {p6 .. p6}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_b

    goto :goto_10

    :catchall_b
    move-exception v0

    :try_start_15
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_10
    throw v1
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_c

    :catchall_c
    move-exception v0

    move-object v1, v0

    :try_start_16
    invoke-virtual {v10}, Ljava/util/zip/ZipFile;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_d

    goto :goto_11

    :catchall_d
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_11
    throw v1

    :catchall_e
    move-exception v0

    move-object v1, v0

    .line 693
    :try_start_17
    invoke-virtual {v10}, Ljava/util/zip/ZipFile;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_f

    goto :goto_12

    :catchall_f
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_12
    throw v1
.end method

.method private static eligible(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 1342
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-lt v0, v1, :cond_9

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x4c

    if-eq v0, v1, :cond_0

    goto :goto_1

    .line 1343
    :cond_0
    invoke-static {p0}, Lcn/mhook/protect/ProtectEngine;->isFrameworkType(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "Lcn/mhook/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 1344
    :cond_1
    invoke-static {p0}, Lcn/mhook/protect/ProtectEngine;->descToName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez p1, :cond_2

    .line 1345
    invoke-static {v0, p2}, Lcn/mhook/protect/ProtectEngine;->matchPrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    return v2

    .line 1346
    :cond_2
    invoke-static {v0, p3}, Lcn/mhook/protect/ProtectEngine;->matchPrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    return v2

    .line 1347
    :cond_3
    invoke-interface {p5, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    return v2

    .line 1348
    :cond_4
    invoke-interface {p6, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    return v2

    .line 1349
    :cond_5
    invoke-interface {p7, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    invoke-static {p0}, Lcn/mhook/protect/ProtectEngine;->simpleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p7, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_1

    .line 1350
    :cond_6
    invoke-interface {p4, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    move p1, v2

    :goto_0
    if-eqz p0, :cond_8

    add-int/lit8 p2, p1, 0x1

    const/16 p3, 0x28

    if-ge p1, p3, :cond_8

    .line 1353
    invoke-static {p0}, Lcn/mhook/protect/ProtectEngine;->isFrameworkType(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    return v2

    .line 1354
    :cond_7
    invoke-interface {p4, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    move p1, p2

    goto :goto_0

    :cond_8
    const/4 p0, 0x1

    return p0

    :cond_9
    :goto_1
    return v2
.end method

.method private static encrypt([B[B)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v0, 0x10

    .line 1360
    new-array v1, v0, [B

    .line 1361
    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v2, v1}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 1362
    const-string v2, "AES/CBC/PKCS5Padding"

    invoke-static {v2}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v2

    .line 1363
    new-instance v3, Ljavax/crypto/spec/SecretKeySpec;

    const-string v4, "AES"

    invoke-direct {v3, p0, v4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance p0, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {p0, v1}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    const/4 v4, 0x1

    invoke-virtual {v2, v4, v3, p0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 1365
    invoke-virtual {v2, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    .line 1366
    array-length p1, p0

    add-int/2addr p1, v0

    new-array p1, p1, [B

    const/4 v2, 0x0

    .line 1367
    invoke-static {v1, v2, p1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1368
    array-length v1, p0

    invoke-static {p0, v2, p1, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p1
.end method

.method static fixDexHeader([B)[B
    .locals 6

    if-eqz p0, :cond_1

    .line 1531
    array-length v0, p0

    const/16 v1, 0x20

    if-lt v0, v1, :cond_1

    const/4 v0, 0x0

    aget-byte v2, p0, v0

    const/16 v3, 0x64

    if-ne v2, v3, :cond_1

    const/4 v2, 0x1

    aget-byte v2, p0, v2

    const/16 v3, 0x65

    if-ne v2, v3, :cond_1

    const/4 v2, 0x2

    aget-byte v2, p0, v2

    const/16 v3, 0x78

    if-eq v2, v3, :cond_0

    goto :goto_0

    .line 1533
    :cond_0
    :try_start_0
    const-string v2, "SHA-1"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    .line 1534
    array-length v3, p0

    sub-int/2addr v3, v1

    invoke-virtual {v2, p0, v1, v3}, Ljava/security/MessageDigest;->update([BII)V

    .line 1535
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    const/16 v2, 0x14

    const/16 v3, 0xc

    .line 1536
    invoke-static {v1, v0, p0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1537
    new-instance v0, Ljava/util/zip/Adler32;

    invoke-direct {v0}, Ljava/util/zip/Adler32;-><init>()V

    .line 1538
    array-length v1, p0

    sub-int/2addr v1, v3

    invoke-virtual {v0, p0, v3, v1}, Ljava/util/zip/Adler32;->update([BII)V

    .line 1539
    invoke-virtual {v0}, Ljava/util/zip/Adler32;->getValue()J

    move-result-wide v0

    const-wide/16 v2, 0xff

    and-long v4, v0, v2

    long-to-int v4, v4

    int-to-byte v4, v4

    const/16 v5, 0x8

    .line 1540
    aput-byte v4, p0, v5

    ushr-long v4, v0, v5

    and-long/2addr v4, v2

    long-to-int v4, v4

    int-to-byte v4, v4

    const/16 v5, 0x9

    .line 1541
    aput-byte v4, p0, v5

    const/16 v4, 0x10

    ushr-long v4, v0, v4

    and-long/2addr v4, v2

    long-to-int v4, v4

    int-to-byte v4, v4

    const/16 v5, 0xa

    .line 1542
    aput-byte v4, p0, v5

    const/16 v4, 0x18

    ushr-long/2addr v0, v4

    and-long/2addr v0, v2

    long-to-int v0, v0

    int-to-byte v0, v0

    const/16 v1, 0xb

    .line 1543
    aput-byte v0, p0, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-object p0
.end method

.method private static implemented(Ljava/lang/String;)Z
    .locals 4

    .line 65
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string/jumbo v0, "stripdbg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v3, 0x22

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "data_enc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v3, 0x21

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "crashlog"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v3, 0x20

    goto/16 :goto_0

    :sswitch_3
    const-string/jumbo v0, "slimupdate"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v3, 0x1f

    goto/16 :goto_0

    :sswitch_4
    const-string v0, "integrity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v3, 0x1e

    goto/16 :goto_0

    :sswitch_5
    const-string v0, "frida"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v3, 0x1d

    goto/16 :goto_0

    :sswitch_6
    const-string v0, "dedup"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto/16 :goto_0

    :cond_6
    const/16 v3, 0x1c

    goto/16 :goto_0

    :sswitch_7
    const-string v0, "arith"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto/16 :goto_0

    :cond_7
    const/16 v3, 0x1b

    goto/16 :goto_0

    :sswitch_8
    const-string v0, "accel"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto/16 :goto_0

    :cond_8
    const/16 v3, 0x1a

    goto/16 :goto_0

    :sswitch_9
    const-string v0, "abi64"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto/16 :goto_0

    :cond_9
    const/16 v3, 0x19

    goto/16 :goto_0

    :sswitch_a
    const-string v0, "root"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    goto/16 :goto_0

    :cond_a
    const/16 v3, 0x18

    goto/16 :goto_0

    :sswitch_b
    const-string v0, "rasp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    goto/16 :goto_0

    :cond_b
    const/16 v3, 0x17

    goto/16 :goto_0

    :sswitch_c
    const-string v0, "clip"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    goto/16 :goto_0

    :cond_c
    const/16 v3, 0x16

    goto/16 :goto_0

    :sswitch_d
    const-string v0, "a11y"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d

    goto/16 :goto_0

    :cond_d
    const/16 v3, 0x15

    goto/16 :goto_0

    :sswitch_e
    const-string/jumbo v0, "wbc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    goto/16 :goto_0

    :cond_e
    const/16 v3, 0x14

    goto/16 :goto_0

    :sswitch_f
    const-string/jumbo v0, "vmp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f

    goto/16 :goto_0

    :cond_f
    const/16 v3, 0x13

    goto/16 :goto_0

    :sswitch_10
    const-string/jumbo v0, "str"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_10

    goto/16 :goto_0

    :cond_10
    const/16 v3, 0x12

    goto/16 :goto_0

    :sswitch_11
    const-string/jumbo v0, "sig"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_11

    goto/16 :goto_0

    :cond_11
    const/16 v3, 0x11

    goto/16 :goto_0

    :sswitch_12
    const-string v0, "res"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    goto/16 :goto_0

    :cond_12
    const/16 v3, 0x10

    goto/16 :goto_0

    :sswitch_13
    const-string v0, "mem"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_13

    goto/16 :goto_0

    :cond_13
    const/16 v3, 0xf

    goto/16 :goto_0

    :sswitch_14
    const-string v0, "emu"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_14

    goto/16 :goto_0

    :cond_14
    const/16 v3, 0xe

    goto/16 :goto_0

    :sswitch_15
    const-string v0, "dpt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    goto/16 :goto_0

    :cond_15
    const/16 v3, 0xd

    goto/16 :goto_0

    :sswitch_16
    const-string v0, "cfg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_16

    goto/16 :goto_0

    :cond_16
    const/16 v3, 0xc

    goto/16 :goto_0

    :sswitch_17
    const-string v0, "aes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_17

    goto/16 :goto_0

    :cond_17
    const/16 v3, 0xb

    goto/16 :goto_0

    :sswitch_18
    const-string v0, "antihook"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_18

    goto/16 :goto_0

    :cond_18
    const/16 v3, 0xa

    goto/16 :goto_0

    :sswitch_19
    const-string v0, "fullmem"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_19

    goto/16 :goto_0

    :cond_19
    const/16 v3, 0x9

    goto/16 :goto_0

    :sswitch_1a
    const-string v0, "antidbg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1a

    goto/16 :goto_0

    :cond_1a
    const/16 v3, 0x8

    goto/16 :goto_0

    :sswitch_1b
    const-string/jumbo v0, "sslpin"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1b

    goto :goto_0

    :cond_1b
    const/4 v3, 0x7

    goto :goto_0

    :sswitch_1c
    const-string/jumbo v0, "so_sig"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1c

    goto :goto_0

    :cond_1c
    const/4 v3, 0x6

    goto :goto_0

    :sswitch_1d
    const-string/jumbo v0, "so_obf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1d

    goto :goto_0

    :cond_1d
    const/4 v3, 0x5

    goto :goto_0

    :sswitch_1e
    const-string/jumbo v0, "so_enc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1e

    goto :goto_0

    :cond_1e
    const/4 v3, 0x4

    goto :goto_0

    :sswitch_1f
    const-string v0, "secure"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1f

    goto :goto_0

    :cond_1f
    const/4 v3, 0x3

    goto :goto_0

    :sswitch_20
    const-string v0, "rename"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_20

    goto :goto_0

    :cond_20
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_21
    const-string v0, "noleak"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_21

    goto :goto_0

    :cond_21
    move v3, v1

    goto :goto_0

    :sswitch_22
    const-string v0, "multiopen"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_22

    goto :goto_0

    :cond_22
    move v3, v2

    :goto_0
    packed-switch v3, :pswitch_data_0

    return v2

    :pswitch_0
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x47e448fd -> :sswitch_22
        -0x3dfc1b5c -> :sswitch_21
        -0x37b4c8c2 -> :sswitch_20
        -0x3604a489 -> :sswitch_1f
        -0x3579c789 -> :sswitch_1e
        -0x3579a370 -> :sswitch_1d
        -0x35799392 -> :sswitch_1c
        -0x353b57f7 -> :sswitch_1b
        -0x327a92f9 -> :sswitch_1a
        -0x1e78bb1a -> :sswitch_19
        -0x1cd5c87b -> :sswitch_18
        0x178cf -> :sswitch_17
        0x18064 -> :sswitch_16
        0x18568 -> :sswitch_15
        0x188cd -> :sswitch_14
        0x1a5d5 -> :sswitch_13
        0x1b8a0 -> :sswitch_12
        0x1bcd1 -> :sswitch_11
        0x1be31 -> :sswitch_10
        0x1c899 -> :sswitch_f
        0x1caf8 -> :sswitch_e
        0x2cd658 -> :sswitch_d
        0x2ea350 -> :sswitch_c
        0x354ccc -> :sswitch_b
        0x3580e2 -> :sswitch_a
        0x5850526 -> :sswitch_9
        0x58568e8 -> :sswitch_8
        0x58c52cc -> :sswitch_7
        0x5b09dde -> :sswitch_6
        0x5d2c65a -> :sswitch_5
        0x1d5fff4d -> :sswitch_4
        0x393f8046 -> :sswitch_3
        0x66a64a3d -> :sswitch_2
        0x6aa7c2c5 -> :sswitch_1
        0x6afe8991 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static injectSoLoader(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/IProgress;)Ljava/io/File;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    .line 1106
    new-instance v3, Ljava/io/File;

    const-string/jumbo v4, "soloader.dex"

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1107
    const-string v4, "protect/soloader.dex"

    move-object/from16 v5, p0

    invoke-static {v5, v4, v3}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 1109
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_0

    .line 1111
    :try_start_0
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 1112
    const-string v5, "Lcn/mhook/protect/rt/SoLoader;"

    sget-object v6, Lcn/mhook/protect/ProtectEngine;->N_SOLOADER:Ljava/lang/String;

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1113
    invoke-static {v3}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v5

    invoke-static {v5, v4, v1}, Lcn/mhook/protect/DexRename;->rename([BLjava/util/Map;Ljava/io/File;)[B

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1115
    :catchall_0
    invoke-static {v3}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-nez v3, :cond_1

    .line 1119
    const-string v1, "  SoLoader \u7f3a\u5931\uff0c\u8df3\u8fc7"

    invoke-interface {v2, v1}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object v0

    .line 1122
    :cond_1
    new-instance v4, Ljava/io/File;

    const-string v5, "protect_soload.apk"

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1124
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 1125
    :try_start_1
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v5

    const/4 v7, 0x1

    :cond_2
    :goto_1
    invoke-interface {v5}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 1126
    invoke-interface {v5}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/zip/ZipEntry;

    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_b

    if-le v8, v7, :cond_2

    move v7, v8

    goto :goto_1

    .line 1129
    :cond_3
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    .line 1131
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 1132
    :try_start_2
    new-instance v5, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v5, v0}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    .line 1133
    :try_start_3
    new-instance v8, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v8, v5}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    const/high16 v0, 0x10000

    .line 1134
    :try_start_4
    new-array v9, v0, [B

    .line 1135
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v10

    const/4 v11, 0x0

    move v12, v11

    :goto_2
    invoke-interface {v10}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1136
    invoke-interface {v10}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    .line 1137
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v13

    .line 1138
    invoke-virtual {v13}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v14

    .line 1139
    const-string v15, "meta-inf/"

    invoke-virtual {v14, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_5

    const-string v15, ".sf"

    invoke-virtual {v14, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_4

    const-string v15, ".rsa"

    invoke-virtual {v14, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_4

    const-string v15, ".dsa"

    .line 1140
    invoke-virtual {v14, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_4

    const-string v15, ".ec"

    invoke-virtual {v14, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_5

    :cond_4
    const/16 p0, 0x1

    goto :goto_2

    .line 1143
    :cond_5
    invoke-static {v13}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v14

    if-lez v14, :cond_7

    .line 1144
    invoke-static {v1, v0}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object v15
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 1146
    :try_start_5
    filled-new-array {v11}, [I

    move-result-object v20

    .line 1147
    const-string v16, "Ljava/lang/System;"

    const-string v17, "loadLibrary"

    sget-object v18, Lcn/mhook/protect/ProtectEngine;->N_SOLOADER:Ljava/lang/String;

    const-string v19, "load"

    invoke-static/range {v15 .. v20}, Lcn/mhook/protect/DexInvokeRedirect;->rewriteDex([BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[I)[B

    move-result-object v14
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz v14, :cond_6

    .line 1149
    :try_start_6
    aget v0, v20, v11
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    add-int/2addr v12, v0

    move-object v15, v14

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v15, v14

    goto :goto_4

    :cond_6
    :goto_3
    const/16 p0, 0x1

    goto :goto_5

    :catchall_2
    move-exception v0

    .line 1151
    :goto_4
    :try_start_7
    const-string v14, "ProtectEngine"

    const/16 p0, 0x1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "soload "

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v14, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1153
    :goto_5
    invoke-static {v8, v13, v15}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    const/4 v11, 0x0

    goto/16 :goto_2

    :cond_7
    const/16 p0, 0x1

    .line 1156
    new-instance v6, Ljava/util/zip/ZipEntry;

    invoke-direct {v6, v13}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 1157
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v11

    if-nez v11, :cond_8

    const/4 v11, 0x0

    .line 1158
    invoke-virtual {v6, v11}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 1159
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v14

    invoke-virtual {v6, v14, v15}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 1160
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v14

    invoke-virtual {v6, v14, v15}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 1161
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v14

    invoke-virtual {v6, v14, v15}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_6

    :cond_8
    const/16 v11, 0x8

    .line 1163
    invoke-virtual {v6, v11}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 1165
    :goto_6
    invoke-virtual {v5}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count()J

    move-result-wide v14

    invoke-static {v14, v15, v6, v13}, Lcn/mhook/protect/ProtectEngine;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 1166
    invoke-virtual {v8, v6}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 1167
    invoke-virtual {v1, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 1169
    :goto_7
    :try_start_8
    invoke-virtual {v6, v9}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v11, -0x1

    if-eq v0, v11, :cond_9

    const/4 v11, 0x0

    invoke-virtual {v8, v9, v11, v0}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_7

    :cond_9
    const/4 v11, 0x0

    if-eqz v6, :cond_a

    .line 1170
    :try_start_9
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 1171
    :cond_a
    invoke-virtual {v8}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto/16 :goto_2

    :catchall_3
    move-exception v0

    move-object v2, v0

    if-eqz v6, :cond_b

    .line 1167
    :try_start_a
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception v0

    :try_start_b
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_8
    throw v2

    :cond_c
    const/16 p0, 0x1

    if-lez v12, :cond_d

    .line 1173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "classes"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ".dex"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0, v3}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 1174
    :cond_d
    :try_start_c
    invoke-virtual {v8}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    :try_start_d
    invoke-virtual {v5}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_9

    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    .line 1175
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  \u91cd\u5b9a\u5411 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5904 loadLibrary\uff08\u6ce8\u5165 SoLoader\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object v4

    :catchall_5
    move-exception v0

    move-object v2, v0

    .line 1131
    :try_start_e
    invoke-virtual {v8}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    goto :goto_9

    :catchall_6
    move-exception v0

    :try_start_f
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw v2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    :catchall_7
    move-exception v0

    move-object v2, v0

    :try_start_10
    invoke-virtual {v5}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    goto :goto_a

    :catchall_8
    move-exception v0

    :try_start_11
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_a
    throw v2
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    :catchall_9
    move-exception v0

    move-object v2, v0

    :try_start_12
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_a

    goto :goto_b

    :catchall_a
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b
    throw v2

    :catchall_b
    move-exception v0

    move-object v2, v0

    .line 1124
    :try_start_13
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_c

    goto :goto_c

    :catchall_c
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_c
    throw v2
.end method

.method private static isFrameworkType(Ljava/lang/String;)Z
    .locals 1

    .line 1181
    const-string v0, "Landroid/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Ljava/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Ldalvik/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Lorg/"

    .line 1182
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Lkotlin/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Lsun/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Ljavax/"

    .line 1183
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Lcom/android/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Landroidx/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$dptApk$3(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 669
    const-string v0, "L"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Lcn/mhook/protect/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$dptApk$4(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p4, :cond_4

    .line 672
    invoke-virtual {p4, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 673
    :cond_0
    const-string p0, "Lcn/mhook/protect/"

    invoke-virtual {p4, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    .line 674
    :cond_1
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v1, 0x1

    sub-int/2addr p0, v1

    invoke-virtual {p4, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const/16 p4, 0x2f

    const/16 v2, 0x2e

    invoke-virtual {p0, p4, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    if-nez p1, :cond_2

    .line 675
    invoke-static {p0, p2}, Lcn/mhook/protect/ProtectEngine;->matchPrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    return v0

    .line 676
    :cond_2
    invoke-static {p0, p3}, Lcn/mhook/protect/ProtectEngine;->matchPrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v0

    :cond_3
    return v1

    :cond_4
    :goto_0
    return v0
.end method

.method static synthetic lambda$process$0(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$process$1([B)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 116
    invoke-static {p0}, Lcn/mhook/npatch/AxmlPatch;->findPackageName([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$process$2([B)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 117
    invoke-static {p0}, Lcn/mhook/npatch/AxmlPatch;->findApplicationName([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$renameApk$5(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 1237
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static matchPrefix(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 1373
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 1374
    :cond_0
    const-string v1, "[,\\s;]+"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    .line 1375
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0
.end method

.method private static modeName(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 1591
    const-string/jumbo p0, "\u81ea\u6709 .jks"

    return-object p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string/jumbo p0, "\u81ea\u6709 key/cert"

    return-object p0

    :cond_1
    const-string/jumbo p0, "\u5185\u7f6e\u8bc1\u4e66"

    return-object p0
.end method

.method static normalizeHwidList(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    if-nez p0, :cond_0

    .line 542
    const-string p0, ""

    return-object p0

    .line 543
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 544
    const-string v1, "[,\\s;]+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p0, v2

    .line 545
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 546
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x40

    if-ne v4, v5, :cond_2

    const-string v4, "[0-9a-f]+"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 547
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_1

    const/16 v4, 0x2c

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 548
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 551
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static obfuscateApk(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/protect/ProtectConfig;Lcn/mhook/npatch/IProgress;)Ljava/io/File;
    .locals 41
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

    .line 335
    const-string/jumbo v5, "str"

    invoke-virtual {v3, v5}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v5

    .line 336
    const-string/jumbo v6, "stripdbg"

    invoke-virtual {v3, v6}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v6

    .line 337
    const-string v7, "noleak"

    invoke-virtual {v3, v7}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v7

    const-wide/16 v8, 0x0

    if-eqz v5, :cond_1

    .line 340
    new-instance v11, Ljava/io/File;

    const-string/jumbo v12, "strdec.dex"

    invoke-direct {v11, v2, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 341
    const-string v12, "protect/strdec.dex"

    invoke-static {v0, v12, v11}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 342
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v12

    if-eqz v12, :cond_0

    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v12

    cmp-long v12, v12, v8

    if-lez v12, :cond_0

    .line 344
    :try_start_0
    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    .line 345
    const-string v13, "Lcn/mhook/protect/rt/StrDec;"

    sget-object v14, Lcn/mhook/protect/ProtectEngine;->N_STRDEC:Ljava/lang/String;

    invoke-interface {v12, v13, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    invoke-static {v11}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v13

    invoke-static {v13, v12, v2}, Lcn/mhook/protect/DexRename;->rename([BLjava/util/Map;Ljava/io/File;)[B

    move-result-object v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 348
    :catchall_0
    invoke-static {v11}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v11

    goto :goto_0

    .line 350
    :cond_0
    const-string v11, "  \u89e3\u5bc6\u5668\u7f3a\u5931\uff08assets/protect/strdec.dex\uff09\uff0c\u5b57\u7b26\u4e32\u52a0\u5bc6\u8df3\u8fc7"

    invoke-interface {v4, v11}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    :cond_1
    const/4 v11, 0x0

    :goto_0
    if-eqz v6, :cond_3

    .line 353
    new-instance v12, Ljava/io/File;

    const-string v13, "logkill.dex"

    invoke-direct {v12, v2, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 354
    const-string v13, "protect/logkill.dex"

    invoke-static {v0, v13, v12}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 355
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v13

    if-eqz v13, :cond_2

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v13

    cmp-long v13, v13, v8

    if-lez v13, :cond_2

    .line 357
    :try_start_1
    new-instance v13, Ljava/util/HashMap;

    invoke-direct {v13}, Ljava/util/HashMap;-><init>()V

    .line 358
    const-string v14, "Lcn/mhook/protect/rt/LogKill;"

    sget-object v15, Lcn/mhook/protect/ProtectEngine;->N_LOGKILL:Ljava/lang/String;

    invoke-interface {v13, v14, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 359
    invoke-static {v12}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v14

    invoke-static {v14, v13, v2}, Lcn/mhook/protect/DexRename;->rename([BLjava/util/Map;Ljava/io/File;)[B

    move-result-object v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 361
    :catchall_1
    invoke-static {v12}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v12

    goto :goto_1

    .line 363
    :cond_2
    const-string v12, "  \u7a7a\u65e5\u5fd7\u7c7b\u7f3a\u5931\uff08assets/protect/logkill.dex\uff09\uff0c\u79fb\u9664\u65e5\u5fd7\u8df3\u8fc7"

    invoke-interface {v4, v12}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    :cond_3
    const/4 v12, 0x0

    :goto_1
    if-eqz v7, :cond_5

    .line 366
    new-instance v13, Ljava/io/File;

    const-string v14, "noleak.dex"

    invoke-direct {v13, v2, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 367
    const-string v14, "protect/noleak.dex"

    invoke-static {v0, v14, v13}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 368
    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v13}, Ljava/io/File;->length()J

    move-result-wide v14

    cmp-long v0, v14, v8

    if-lez v0, :cond_4

    .line 370
    :try_start_2
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 371
    const-string v8, "Lcn/mhook/protect/rt/NoLeak;"

    sget-object v9, Lcn/mhook/protect/ProtectEngine;->N_NOLEAK:Ljava/lang/String;

    invoke-interface {v0, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 372
    invoke-static {v13}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v8

    invoke-static {v8, v0, v2}, Lcn/mhook/protect/DexRename;->rename([BLjava/util/Map;Ljava/io/File;)[B

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 374
    :catchall_2
    invoke-static {v13}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v0

    :goto_2
    move-object v8, v0

    goto :goto_3

    .line 376
    :cond_4
    const-string v0, "  \u9632\u6cc4\u6f0f\u7c7b\u7f3a\u5931\uff08assets/protect/noleak.dex\uff09\uff0c\u65e5\u5fd7\u9632\u6cc4\u6f0f\u8df3\u8fc7"

    invoke-interface {v4, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    :cond_5
    const/4 v8, 0x0

    .line 378
    :goto_3
    new-instance v9, Ljava/io/File;

    const-string v0, "protect_obf.apk"

    invoke-direct {v9, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 380
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 381
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 382
    :try_start_3
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v13

    const/4 v15, 0x1

    :cond_6
    :goto_4
    invoke-interface {v13}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v16

    if-eqz v16, :cond_7

    .line 383
    invoke-interface {v13}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/util/zip/ZipEntry;

    invoke-virtual/range {v16 .. v16}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v10

    .line 384
    invoke-interface {v0, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 385
    invoke-static {v10}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1a

    if-le v10, v15, :cond_6

    move v15, v10

    goto :goto_4

    .line 388
    :cond_7
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V

    .line 392
    const-string v2, "res"

    invoke-virtual {v3, v2}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v10

    const-string v13, "resources.arsc"

    const/16 p0, 0x1

    if-eqz v10, :cond_9

    .line 393
    :try_start_4
    new-instance v10, Ljava/util/zip/ZipFile;

    invoke-direct {v10, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_8

    const/16 p2, 0x0

    .line 394
    :try_start_5
    invoke-static {v10, v13}, Lcn/mhook/protect/ProtectEngine;->readEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B

    move-result-object v14

    if-eqz v14, :cond_8

    .line 396
    invoke-static {v14, v0}, Lcn/mhook/protect/ResObfuscate;->process([BLjava/util/Set;)Lcn/mhook/protect/ResObfuscate$Result;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 398
    iget-object v14, v0, Lcn/mhook/protect/ResObfuscate$Result;->arsc:[B
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    move/from16 v16, v7

    .line 399
    :try_start_6
    iget-object v7, v0, Lcn/mhook/protect/ResObfuscate$Result;->rename:Ljava/util/Map;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 400
    :try_start_7
    iget-object v0, v0, Lcn/mhook/protect/ResObfuscate$Result;->rename:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object/from16 v17, v14

    move-object v14, v7

    move-object v7, v0

    goto :goto_6

    :catchall_4
    move-exception v0

    move-object v7, v0

    move-object/from16 v17, v14

    const/4 v14, 0x0

    goto :goto_6

    :cond_8
    move/from16 v16, v7

    move/from16 v0, p2

    const/4 v7, 0x0

    const/4 v14, 0x0

    .line 403
    :goto_5
    :try_start_8
    invoke-virtual {v10}, Ljava/util/zip/ZipFile;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    goto :goto_8

    :catchall_5
    move-exception v0

    move/from16 v16, v7

    move-object v7, v0

    const/4 v14, 0x0

    const/16 v17, 0x0

    .line 393
    :goto_6
    :try_start_9
    invoke-virtual {v10}, Ljava/util/zip/ZipFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception v0

    :try_start_a
    invoke-virtual {v7, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw v7
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    :catchall_7
    move/from16 v0, p2

    move-object v7, v14

    move-object/from16 v14, v17

    goto :goto_8

    :catchall_8
    move/from16 v16, v7

    const/16 p2, 0x0

    move/from16 v0, p2

    const/4 v7, 0x0

    const/4 v14, 0x0

    :catchall_9
    :goto_8
    move-object v10, v7

    move-object/from16 v17, v14

    move v7, v0

    goto :goto_9

    :cond_9
    move/from16 v16, v7

    const/16 p2, 0x0

    move/from16 v7, p2

    const/4 v10, 0x0

    const/16 v17, 0x0

    .line 406
    :goto_9
    new-instance v14, Ljava/util/zip/ZipFile;

    invoke-direct {v14, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 407
    :try_start_b
    new-instance v1, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v0}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_18

    move-object/from16 v18, v9

    .line 408
    :try_start_c
    new-instance v9, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v9, v1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_16

    const/high16 v0, 0x10000

    move-object/from16 p1, v1

    .line 409
    :try_start_d
    new-array v1, v0, [B

    .line 410
    invoke-virtual {v14}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v19

    move/from16 v22, p2

    move/from16 v23, v22

    move/from16 v21, v7

    move/from16 v20, v15

    move/from16 v7, v23

    move v15, v7

    :goto_a
    invoke-interface/range {v19 .. v19}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_13

    move/from16 v24, v7

    const-string v7, "cfg"

    move/from16 v25, v15

    const-string v15, "ProtectEngine"

    if-eqz v0, :cond_1e

    .line 411
    :try_start_e
    invoke-interface/range {v19 .. v19}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v26, v2

    move-object v2, v0

    check-cast v2, Ljava/util/zip/ZipEntry;

    move/from16 v27, v6

    .line 412
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    .line 413
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    move/from16 v28, v5

    .line 414
    const-string v5, "meta-inf/"

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b

    const-string v5, ".sf"

    invoke-virtual {v0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_a

    const-string v5, ".rsa"

    invoke-virtual {v0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_a

    const-string v5, ".dsa"

    .line 415
    invoke-virtual {v0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_a

    const-string v5, ".ec"

    invoke-virtual {v0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_a
    move/from16 v7, v24

    move/from16 v15, v25

    move-object/from16 v2, v26

    move/from16 v6, v27

    move/from16 v5, v28

    goto :goto_a

    .line 419
    :cond_b
    invoke-static {v6}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_13

    .line 420
    invoke-static {v14, v2}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object v5
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_13

    move-object/from16 v29, v12

    .line 423
    const-string v12, "): "

    if-eqz v27, :cond_d

    if-eqz v29, :cond_d

    .line 425
    :try_start_f
    filled-new-array/range {p2 .. p2}, [I

    move-result-object v0

    .line 426
    invoke-static {v5, v0}, Lcn/mhook/protect/DexLogKill;->rewriteDex([B[I)[B

    move-result-object v30
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_b

    if-eqz v30, :cond_c

    .line 427
    :try_start_10
    aget v0, v0, p2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    add-int v0, v23, v0

    move/from16 v23, v0

    move-object/from16 v5, v30

    move/from16 v0, p0

    goto :goto_b

    :catchall_a
    move-exception v0

    goto :goto_c

    :cond_c
    move/from16 v0, p2

    :goto_b
    move-object/from16 v31, v8

    move-object v8, v5

    move v5, v0

    goto :goto_d

    :catchall_b
    move-exception v0

    move-object/from16 v30, v5

    .line 429
    :goto_c
    :try_start_11
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v31, v8

    const-string v8, "  \u79fb\u9664\u65e5\u5fd7\u5931\u8d25("

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    .line 430
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "logkill "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v15, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_13

    move/from16 v5, p2

    move-object/from16 v8, v30

    goto :goto_d

    :cond_d
    move-object/from16 v31, v8

    move-object v8, v5

    move/from16 v5, p2

    :goto_d
    if-eqz v16, :cond_f

    if-eqz v31, :cond_f

    .line 436
    :try_start_12
    filled-new-array/range {p2 .. p2}, [I

    move-result-object v0

    .line 437
    invoke-static {v8, v0}, Lcn/mhook/protect/DexNoLeak;->rewriteDex([B[I)[B

    move-result-object v30
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_d

    if-eqz v30, :cond_e

    .line 438
    :try_start_13
    aget v0, v0, p2
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_c

    add-int v22, v22, v0

    move/from16 v5, p0

    move-object/from16 v8, v30

    goto :goto_e

    :catchall_c
    move-exception v0

    move-object/from16 v8, v30

    goto :goto_f

    :cond_e
    :goto_e
    move-object/from16 v32, v8

    goto :goto_11

    :catchall_d
    move-exception v0

    :goto_f
    move/from16 v30, v5

    .line 440
    :try_start_14
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v32, v8

    const-string v8, "noleak "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v15, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_13

    goto :goto_10

    :cond_f
    move/from16 v30, v5

    move-object/from16 v32, v8

    :goto_10
    move/from16 v5, v30

    :goto_11
    if-eqz v28, :cond_10

    if-eqz v11, :cond_10

    move/from16 v33, p0

    goto :goto_12

    :cond_10
    move/from16 v33, p2

    .line 445
    :goto_12
    const-string v0, "arith"

    if-nez v33, :cond_12

    :try_start_15
    invoke-virtual {v3, v7}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_12

    invoke-virtual {v3, v0}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v8
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_13

    if-eqz v8, :cond_11

    goto :goto_14

    :cond_11
    :goto_13
    move/from16 v7, v24

    move/from16 v15, v25

    goto/16 :goto_16

    .line 447
    :cond_12
    :goto_14
    :try_start_16
    filled-new-array/range {p2 .. p2}, [I

    move-result-object v39

    filled-new-array/range {p2 .. p2}, [I

    move-result-object v40

    .line 448
    invoke-virtual {v3, v7}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v34

    invoke-virtual {v3, v0}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v35

    const-string/jumbo v0, "\u5168\u90e8"

    iget-object v7, v3, Lcn/mhook/protect/ProtectConfig;->choices:Ljava/util/LinkedHashMap;

    const-string v8, "obfScope"

    .line 449
    invoke-virtual {v7, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v36

    iget-object v0, v3, Lcn/mhook/protect/ProtectConfig;->texts:Ljava/util/LinkedHashMap;

    const-string v7, "obfInclude"

    .line 450
    invoke-virtual {v0, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v37, v0

    check-cast v37, Ljava/lang/String;

    iget-object v0, v3, Lcn/mhook/protect/ProtectConfig;->texts:Ljava/util/LinkedHashMap;

    const-string v7, "exclude"

    invoke-virtual {v0, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v38, v0

    check-cast v38, Ljava/lang/String;

    .line 448
    invoke-static/range {v32 .. v40}, Lcn/mhook/protect/DexStringEncrypt;->obfuscateDex([BZZZZLjava/lang/String;Ljava/lang/String;[I[I)[B

    move-result-object v7
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_10

    if-eqz v7, :cond_11

    .line 451
    :try_start_17
    aget v0, v39, p2
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_f

    add-int v8, v25, v0

    :try_start_18
    aget v0, v40, p2
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_e

    add-int v0, v24, v0

    move/from16 v5, p0

    move-object/from16 v32, v7

    move v15, v8

    move v7, v0

    goto :goto_16

    :catchall_e
    move-exception v0

    move-object/from16 v32, v7

    move/from16 v25, v8

    goto :goto_15

    :catchall_f
    move-exception v0

    move-object/from16 v32, v7

    goto :goto_15

    :catchall_10
    move-exception v0

    .line 453
    :goto_15
    :try_start_19
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "  \u5b57\u7b26\u4e32/\u63a7\u5236\u6d41\u6df7\u6dc6\u5931\u8d25("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    .line 454
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "obf "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v15, v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_13

    :goto_16
    if-eqz v5, :cond_14

    goto :goto_17

    :cond_13
    move-object/from16 v31, v8

    move-object/from16 v29, v12

    move/from16 v7, v24

    move/from16 v15, v25

    :cond_14
    const/16 v32, 0x0

    .line 459
    :goto_17
    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    if-eqz v17, :cond_15

    move-object/from16 v5, v17

    goto :goto_18

    :cond_15
    move-object/from16 v5, v32

    :goto_18
    if-eqz v10, :cond_16

    .line 461
    invoke-interface {v10, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_16

    invoke-interface {v10, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    goto :goto_19

    :cond_16
    move-object v8, v6

    .line 462
    :goto_19
    new-instance v12, Ljava/util/zip/ZipEntry;

    invoke-direct {v12, v8}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    if-eqz v0, :cond_17

    if-eqz v5, :cond_17

    move/from16 v8, p2

    .line 464
    invoke-virtual {v12, v8}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 465
    array-length v0, v5

    move/from16 v24, v7

    int-to-long v7, v0

    invoke-virtual {v12, v7, v8}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 466
    array-length v0, v5

    int-to-long v7, v0

    invoke-virtual {v12, v7, v8}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 467
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    .line 468
    invoke-virtual {v0, v5}, Ljava/util/zip/CRC32;->update([B)V

    .line 469
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v7

    invoke-virtual {v12, v7, v8}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_1a

    :cond_17
    move/from16 v24, v7

    const/16 v0, 0x8

    if-eqz v5, :cond_18

    .line 471
    invoke-virtual {v12, v0}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    goto :goto_1a

    .line 472
    :cond_18
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v7

    if-nez v7, :cond_19

    const/4 v8, 0x0

    .line 473
    invoke-virtual {v12, v8}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 474
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v7

    invoke-virtual {v12, v7, v8}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 475
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v7

    invoke-virtual {v12, v7, v8}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 476
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v7

    invoke-virtual {v12, v7, v8}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_1a

    .line 478
    :cond_19
    invoke-virtual {v12, v0}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 480
    :goto_1a
    invoke-virtual/range {p1 .. p1}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count()J

    move-result-wide v7

    invoke-static {v7, v8, v12, v6}, Lcn/mhook/protect/ProtectEngine;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 481
    invoke-virtual {v9, v12}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    if-eqz v5, :cond_1a

    .line 483
    invoke-virtual {v9, v5}, Ljava/util/zip/ZipOutputStream;->write([B)V

    const/4 v8, 0x0

    goto :goto_1c

    .line 485
    :cond_1a
    invoke-virtual {v14, v2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_13

    .line 487
    :goto_1b
    :try_start_1a
    invoke-virtual {v2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v5, -0x1

    if-eq v0, v5, :cond_1b

    const/4 v8, 0x0

    invoke-virtual {v9, v1, v8, v0}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_11

    goto :goto_1b

    :cond_1b
    const/4 v8, 0x0

    if-eqz v2, :cond_1c

    .line 488
    :try_start_1b
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 490
    :cond_1c
    :goto_1c
    invoke-virtual {v9}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_13

    move/from16 p2, v8

    move/from16 v7, v24

    move-object/from16 v2, v26

    move/from16 v6, v27

    move/from16 v5, v28

    move-object/from16 v12, v29

    move-object/from16 v8, v31

    goto/16 :goto_a

    :catchall_11
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_1d

    .line 485
    :try_start_1c
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_12

    goto :goto_1d

    :catchall_12
    move-exception v0

    :try_start_1d
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1d
    :goto_1d
    throw v1
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_13

    :cond_1e
    move-object/from16 v26, v2

    move/from16 v28, v5

    move/from16 v27, v6

    move-object/from16 v31, v8

    move-object/from16 v29, v12

    move/from16 v8, p2

    .line 492
    const-string v0, " KB)"

    const-string v1, " ("

    const-string v2, ".dex"

    const-string v5, "classes"

    if-eqz v11, :cond_1f

    if-lez v25, :cond_1f

    .line 493
    :try_start_1e
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    add-int/lit8 v10, v20, 0x1

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 494
    invoke-static {v9, v6, v11}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    .line 495
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "  \u6ce8\u5165\u89e3\u5bc6\u5668 "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    array-length v12, v11

    div-int/lit16 v12, v12, 0x400

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    move/from16 v20, v10

    :cond_1f
    if-eqz v31, :cond_21

    if-lez v22, :cond_21

    .line 498
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    add-int/lit8 v10, v20, 0x1

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v12, v31

    .line 499
    invoke-static {v9, v6, v12}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    if-eqz v4, :cond_20

    .line 500
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "  \u6ce8\u5165\u9632\u6cc4\u6f0f\u7c7b "

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    array-length v8, v12

    div-int/lit16 v8, v8, 0x400

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    :cond_20
    move/from16 v20, v10

    :cond_21
    if-eqz v29, :cond_22

    if-lez v23, :cond_22

    .line 503
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, v20, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v12, v29

    .line 504
    invoke-static {v9, v2, v12}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    .line 505
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  \u6ce8\u5165\u7a7a\u65e5\u5fd7\u7c7b "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, v12

    div-int/lit16 v2, v2, 0x400

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_13

    goto :goto_1e

    :cond_22
    move-object/from16 v12, v29

    .line 507
    :goto_1e
    :try_start_1f
    invoke-virtual {v9}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_15

    :try_start_20
    invoke-virtual/range {p1 .. p1}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_18

    invoke-virtual {v14}, Ljava/util/zip/ZipFile;->close()V

    .line 508
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "obf flags: str="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v1, v28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " strDec="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v11, :cond_23

    move/from16 v8, p0

    goto :goto_1f

    :cond_23
    const/4 v8, 0x0

    :goto_1f
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " stripdbg="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v2, v27

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " logKill="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v12, :cond_24

    move/from16 v14, p0

    goto :goto_20

    :cond_24
    const/4 v14, 0x0

    :goto_20
    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " cfg="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 510
    invoke-virtual {v3, v7}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " res="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v5, v26

    invoke-virtual {v3, v5}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " => encCount="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v6, v25

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " logCount="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v8, v23

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, " cfCount="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v9, v24

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " resCount="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v10, v21

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 508
    invoke-static {v15, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v4, :cond_28

    if-eqz v1, :cond_25

    .line 513
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  \u5b57\u7b26\u4e32\u52a0\u5bc6\uff1a\u5171 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5904\u5e38\u91cf"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    :cond_25
    if-eqz v2, :cond_26

    .line 514
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  \u79fb\u9664\u65e5\u5fd7\uff1a\u91cd\u5b9a\u5411 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5904\u5f15\u7528"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    .line 515
    :cond_26
    invoke-virtual {v3, v7}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  \u63a7\u5236\u6d41\u6df7\u6dc6\uff1a\u5904\u7406 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u65b9\u6cd5"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    .line 516
    :cond_27
    invoke-virtual {v3, v5}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  \u8d44\u6e90\u6df7\u6dc6\uff1a\u91cd\u547d\u540d "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u8d44\u6e90\u6587\u4ef6"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    :cond_28
    return-object v18

    :catchall_13
    move-exception v0

    move-object v1, v0

    .line 406
    :try_start_21
    invoke-virtual {v9}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_14

    goto :goto_21

    :catchall_14
    move-exception v0

    :try_start_22
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_21
    throw v1
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_15

    :catchall_15
    move-exception v0

    goto :goto_22

    :catchall_16
    move-exception v0

    move-object/from16 p1, v1

    :goto_22
    move-object v1, v0

    :try_start_23
    invoke-virtual/range {p1 .. p1}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_17

    goto :goto_23

    :catchall_17
    move-exception v0

    :try_start_24
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_23
    throw v1
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_18

    :catchall_18
    move-exception v0

    move-object v1, v0

    :try_start_25
    invoke-virtual {v14}, Ljava/util/zip/ZipFile;->close()V
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_19

    goto :goto_24

    :catchall_19
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_24
    throw v1

    :catchall_1a
    move-exception v0

    move-object v1, v0

    .line 381
    :try_start_26
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_1b

    goto :goto_25

    :catchall_1b
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_25
    throw v1
.end method

.method private static outputFile(Landroid/content/Context;Lcn/mhook/protect/ProtectConfig;Ljava/lang/String;)Ljava/io/File;
    .locals 1

    .line 1606
    iget-object p0, p1, Lcn/mhook/protect/ProtectConfig;->texts:Ljava/util/LinkedHashMap;

    const-string p1, "outDir"

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    .line 1608
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1609
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Download/"

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1610
    new-instance p1, Ljava/io/File;

    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    .line 1612
    :cond_0
    new-instance p1, Ljava/io/File;

    sget-object p0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {p0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const-string v0, "mhook_dump"

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1614
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    const/16 p0, 0x2e

    .line 1616
    invoke-virtual {p2, p0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p0

    if-lez p0, :cond_1

    const/4 v0, 0x0

    .line 1617
    invoke-virtual {p2, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 1618
    :cond_1
    new-instance p0, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "_protect.apk"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0
.end method

.method public static process(Landroid/content/Context;Ljava/io/File;Lcn/mhook/protect/ProtectConfig;Lcn/mhook/npatch/IProgress;)Ljava/io/File;
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v4, p2

    .line 81
    const-string v8, "AndroidManifest.xml"

    .line 0
    const-string v0, "  Application: "

    const-string v1, "  \u5305\u540d: "

    .line 81
    new-instance v3, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v5, "protect"

    invoke-direct {v3, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 82
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    const/4 v9, 0x0

    .line 83
    sput-object v9, Lcn/mhook/protect/ProtectEngine;->DPT_META:Ljava/lang/String;

    .line 85
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "L"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v10, "/"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 86
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ";"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcn/mhook/protect/ProtectEngine;->N_STRDEC:Ljava/lang/String;

    .line 87
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcn/mhook/protect/ProtectEngine;->N_LOGKILL:Ljava/lang/String;

    .line 88
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcn/mhook/protect/ProtectEngine;->N_FACTORY:Ljava/lang/String;

    .line 89
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcn/mhook/protect/ProtectEngine;->N_CLOADER:Ljava/lang/String;

    .line 90
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcn/mhook/protect/ProtectEngine;->N_DPT:Ljava/lang/String;

    .line 91
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcn/mhook/protect/ProtectEngine;->N_GUARD:Ljava/lang/String;

    .line 92
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcn/mhook/protect/ProtectEngine;->N_NOLEAK:Ljava/lang/String;

    .line 93
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcn/mhook/protect/ProtectEngine;->N_SOLOADER:Ljava/lang/String;

    .line 94
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcn/mhook/protect/ProtectEngine;->N_DATALOADER:Ljava/lang/String;

    .line 95
    sput-object v2, Lcn/mhook/protect/DexAssetOpen;->LOADER_CLASS:Ljava/lang/String;

    .line 96
    sget-object v2, Lcn/mhook/protect/ProtectEngine;->N_STRDEC:Ljava/lang/String;

    sput-object v2, Lcn/mhook/protect/DexStringEncrypt;->STRDEC_CLASS:Ljava/lang/String;

    .line 97
    sget-object v2, Lcn/mhook/protect/ProtectEngine;->N_LOGKILL:Ljava/lang/String;

    sput-object v2, Lcn/mhook/protect/DexLogKill;->KILL_CLASS:Ljava/lang/String;

    .line 98
    sget-object v2, Lcn/mhook/protect/ProtectEngine;->N_NOLEAK:Ljava/lang/String;

    sput-object v2, Lcn/mhook/protect/DexNoLeak;->NOLEAK_CLASS:Ljava/lang/String;

    .line 100
    invoke-static {}, Lcn/mhook/protect/DexStringEncrypt;->resetKey()V

    .line 101
    sput-object v9, Lcn/mhook/protect/ProtectEngine;->WBC_KEY:[B

    .line 102
    const-string/jumbo v2, "wbc"

    invoke-virtual {v4, v2}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x20

    .line 103
    new-array v2, v2, [B

    .line 104
    new-instance v5, Ljava/security/SecureRandom;

    invoke-direct {v5}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v5, v2}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 105
    invoke-static {v2}, Lcn/mhook/protect/DexStringEncrypt;->setKey([B)V

    .line 106
    sput-object v2, Lcn/mhook/protect/ProtectEngine;->WBC_KEY:[B

    :cond_0
    if-nez p3, :cond_1

    .line 108
    new-instance v2, Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda3;-><init>()V

    move-object v5, v2

    goto :goto_0

    :cond_1
    move-object/from16 v5, p3

    .line 111
    :goto_0
    const-string/jumbo v2, "\u2460 \u89e3\u6790 APK ..."

    invoke-interface {v5, v2}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    .line 113
    new-instance v2, Ljava/util/zip/ZipFile;

    move-object/from16 v6, p1

    invoke-direct {v2, v6}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 114
    :try_start_0
    invoke-static {v2, v8}, Lcn/mhook/protect/ProtectEngine;->readEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_b

    .line 115
    const-string v11, ""

    const-string v12, "app"

    if-eqz v7, :cond_4

    .line 116
    :try_start_1
    new-instance v13, Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda4;

    invoke-direct {v13, v7}, Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda4;-><init>([B)V

    invoke-static {v13}, Lcn/mhook/protect/ProtectEngine;->safe(Lcn/mhook/protect/ProtectEngine$Throwing;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 117
    new-instance v14, Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda5;

    invoke-direct {v14, v7}, Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda5;-><init>([B)V

    invoke-static {v14}, Lcn/mhook/protect/ProtectEngine;->safe(Lcn/mhook/protect/ProtectEngine$Throwing;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-eqz v13, :cond_2

    .line 118
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_2

    move-object v12, v13

    .line 119
    :cond_2
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v7, :cond_3

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    move-object v0, v11

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_b

    .line 121
    :cond_4
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V

    const/4 v0, 0x6

    .line 123
    new-array v1, v0, [[Ljava/lang/String;

    const/4 v2, 0x2

    new-array v7, v2, [Ljava/lang/String;

    const-string/jumbo v13, "\u2461 \u4ee3\u7801\u6df7\u6dc6"

    const/4 v14, 0x0

    aput-object v13, v7, v14

    const-string/jumbo v13, "str,cfg,rename,res,arith,stripdbg"

    const/4 v15, 0x1

    aput-object v13, v7, v15

    aput-object v7, v1, v14

    new-array v7, v2, [Ljava/lang/String;

    const-string/jumbo v13, "\u2462 \u62bd\u53d6 / \u52a0\u5bc6"

    aput-object v13, v7, v14

    const-string v13, "dpt,aes"

    aput-object v13, v7, v15

    aput-object v7, v1, v15

    new-array v7, v2, [Ljava/lang/String;

    const-string/jumbo v13, "\u2463 VMP \u865a\u62df\u5316"

    aput-object v13, v7, v14

    const-string/jumbo v13, "vmp"

    aput-object v13, v7, v15

    aput-object v7, v1, v2

    new-array v7, v2, [Ljava/lang/String;

    const-string/jumbo v16, "\u2464 SO \u52a0\u56fa"

    aput-object v16, v7, v14

    const-string/jumbo v16, "so_enc,so_obf,so_sig"

    aput-object v16, v7, v15

    const/16 v16, 0x3

    aput-object v7, v1, v16

    new-array v7, v2, [Ljava/lang/String;

    const-string/jumbo v16, "\u2465 \u8fd0\u884c\u65f6\u9632\u62a4"

    aput-object v16, v7, v14

    const-string v16, "antidbg,rasp,root,emu,frida,antihook,multiopen,accel,a11y,mem,fullmem,sig,integrity,secure"

    aput-object v16, v7, v15

    const/16 v16, 0x4

    aput-object v7, v1, v16

    new-array v2, v2, [Ljava/lang/String;

    const-string/jumbo v7, "\u2466 \u6570\u636e / \u901a\u4fe1"

    aput-object v7, v2, v14

    const-string v7, "data_enc,noleak,sslpin,wbc,clip"

    aput-object v7, v2, v15

    const/4 v7, 0x5

    aput-object v2, v1, v7

    move v2, v14

    move v7, v2

    move v9, v7

    :goto_2
    if-ge v2, v0, :cond_9

    .line 132
    aget-object v17, v1, v2

    .line 134
    aget-object v0, v17, v15

    move/from16 v18, v15

    const-string v15, ","

    invoke-virtual {v0, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v15, v0

    move-object/from16 v20, v0

    move-object/from16 v21, v1

    move v0, v14

    move v1, v0

    move/from16 v19, v1

    :goto_3
    if-ge v14, v15, :cond_6

    move/from16 v22, v2

    aget-object v2, v20, v14

    invoke-virtual {v4, v2}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v23

    if-eqz v23, :cond_5

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v7, v7, 0x1

    .line 137
    invoke-static {v2}, Lcn/mhook/protect/ProtectEngine;->implemented(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v1, v1, 0x1

    :cond_5
    add-int/lit8 v14, v14, 0x1

    move/from16 v2, v22

    goto :goto_3

    :cond_6
    move/from16 v22, v2

    if-lez v0, :cond_8

    .line 142
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v14, v17, v19

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v14, "\uff1a\u542f\u7528 "

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u9879"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-lez v1, :cond_7

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v14, "\uff08"

    invoke-direct {v2, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u9879\u5f15\u64ce\u672a\u63a5\u5165\uff0c\u8df3\u8fc7\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_7
    move-object v1, v11

    :goto_4
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    :cond_8
    add-int/lit8 v2, v22, 0x1

    move/from16 v15, v18

    move/from16 v14, v19

    move-object/from16 v1, v21

    const/4 v0, 0x6

    goto/16 :goto_2

    :cond_9
    move/from16 v19, v14

    move/from16 v18, v15

    .line 148
    const-string v0, "rename"

    invoke-virtual {v4, v0}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 149
    const-string/jumbo v0, "\u2460 \u7c7b\u540d/\u65b9\u6cd5/\u5b57\u6bb5\u6df7\u6dc6\uff08rename\uff09..."

    invoke-interface {v5, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    move-object/from16 v1, p0

    move-object v2, v6

    move-object v6, v12

    .line 150
    invoke-static/range {v1 .. v6}, Lcn/mhook/protect/ProtectEngine;->renameApk(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/protect/ProtectConfig;Lcn/mhook/npatch/IProgress;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    goto :goto_5

    :cond_a
    move-object/from16 v1, p0

    move-object v6, v12

    move-object/from16 v0, p1

    .line 154
    :goto_5
    const-string/jumbo v2, "so_enc"

    invoke-virtual {v4, v2}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v2

    const-string v12, "dpt"

    const-string v14, "aes"

    if-eqz v2, :cond_b

    .line 155
    const-string/jumbo v2, "\u2461 SO \u52a0\u58f3\uff08so_enc\uff09..."

    invoke-interface {v5, v2}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    .line 156
    invoke-static {v1, v0, v3, v4, v5}, Lcn/mhook/protect/ProtectEngine;->soEncApk(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/protect/ProtectConfig;Lcn/mhook/npatch/IProgress;)Ljava/io/File;

    move-result-object v0

    goto :goto_6

    .line 157
    :cond_b
    invoke-virtual {v4, v12}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c

    invoke-virtual {v4, v14}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 159
    :cond_c
    const-string/jumbo v2, "\u2461 \u5185\u5b58\u52a0\u8f7d\u5668 native \u652f\u6301\uff08loadLibrary \u91cd\u5b9a\u5411\uff09..."

    invoke-interface {v5, v2}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    .line 160
    invoke-static {v1, v0, v3, v5}, Lcn/mhook/protect/ProtectEngine;->injectSoLoader(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/IProgress;)Ljava/io/File;

    move-result-object v0

    .line 164
    :cond_d
    :goto_6
    const-string/jumbo v2, "str"

    invoke-virtual {v4, v2}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    move-object/from16 p3, v6

    const-string v6, "res"

    move/from16 v17, v7

    const-string v7, "cfg"

    move-object/from16 v20, v11

    const-string/jumbo v11, "stripdbg"

    if-nez v15, :cond_f

    invoke-virtual {v4, v11}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_f

    invoke-virtual {v4, v7}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_f

    invoke-virtual {v4, v6}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_e

    goto :goto_7

    :cond_e
    move-object/from16 v23, v10

    goto :goto_c

    .line 165
    :cond_f
    :goto_7
    new-instance v15, Ljava/lang/StringBuilder;

    move-object/from16 v23, v10

    const-string/jumbo v10, "\u2462 \u4ee3\u7801\u6df7\u6dc6\uff1a"

    invoke-direct {v15, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v11}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_10

    const-string/jumbo v10, "\u79fb\u9664\u65e5\u5fd7 "

    goto :goto_8

    :cond_10
    move-object/from16 v10, v20

    :goto_8
    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 166
    invoke-virtual {v4, v2}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    const-string/jumbo v2, "\u5b57\u7b26\u4e32\u52a0\u5bc6 "

    goto :goto_9

    :cond_11
    move-object/from16 v2, v20

    :goto_9
    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v4, v7}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_12

    const-string/jumbo v7, "\u63a7\u5236\u6d41\u6df7\u6dc6 "

    goto :goto_a

    :cond_12
    move-object/from16 v7, v20

    :goto_a
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 167
    invoke-virtual {v4, v6}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_13

    const-string/jumbo v6, "\u8d44\u6e90\u6df7\u6dc6 "

    goto :goto_b

    :cond_13
    move-object/from16 v6, v20

    :goto_b
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 165
    invoke-interface {v5, v2}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    .line 168
    invoke-static {v1, v0, v3, v4, v5}, Lcn/mhook/protect/ProtectEngine;->obfuscateApk(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/protect/ProtectConfig;Lcn/mhook/npatch/IProgress;)Ljava/io/File;

    move-result-object v0

    .line 172
    :goto_c
    const-string v2, "data_enc"

    invoke-virtual {v4, v2}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 173
    const-string/jumbo v2, "\u2463 \u8d44\u6e90\u52a0\u5bc6\uff08data_enc\uff09..."

    invoke-interface {v5, v2}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    .line 174
    invoke-static {v1, v0, v3, v4, v5}, Lcn/mhook/protect/ProtectEngine;->dataEncApk(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/protect/ProtectConfig;Lcn/mhook/npatch/IProgress;)Ljava/io/File;

    move-result-object v0

    .line 178
    :cond_14
    invoke-virtual {v4, v13}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 179
    const-string/jumbo v2, "\u2464 \u865a\u62df\u5316\uff08vmp\uff09..."

    invoke-interface {v5, v2}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    .line 180
    invoke-static {v1, v0, v3, v4, v5}, Lcn/mhook/protect/ProtectEngine;->vmpApk(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/protect/ProtectConfig;Lcn/mhook/npatch/IProgress;)Ljava/io/File;

    move-result-object v0

    :cond_15
    move-object v2, v0

    .line 184
    invoke-virtual {v4, v12}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_17

    invoke-virtual {v4, v14}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_e

    :cond_16
    move-object/from16 v6, p3

    move/from16 v10, v17

    :goto_d
    move-object v11, v2

    goto :goto_10

    .line 185
    :cond_17
    :goto_e
    invoke-virtual {v4, v14}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    const-string/jumbo v0, "\u2465 \u6574\u5305 DEX \u52a0\u5bc6\uff08AES\uff09..."

    goto :goto_f

    :cond_18
    const-string/jumbo v0, "\u2465 \u65b9\u6cd5\u62bd\u53d6\uff08DPT\uff09..."

    :goto_f
    invoke-interface {v5, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    .line 186
    invoke-virtual {v4, v14}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v7

    move-object/from16 v6, p3

    move/from16 v10, v17

    invoke-static/range {v1 .. v7}, Lcn/mhook/protect/ProtectEngine;->dptApk(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/protect/ProtectConfig;Lcn/mhook/npatch/IProgress;Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v2

    goto :goto_d

    .line 190
    :goto_10
    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v7, "mhook_cert.der"

    invoke-direct {v2, v0, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 191
    new-instance v13, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v15, "mhook_key.pk8"

    invoke-direct {v13, v0, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 192
    iget-object v0, v4, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    iget v0, v0, Lcn/mhook/protect/SignConfig;->mode:I

    if-nez v0, :cond_1a

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 193
    :cond_19
    invoke-static {v1, v7, v2}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 194
    invoke-static {v1, v15, v13}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 198
    :cond_1a
    :try_start_2
    iget-object v0, v4, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    invoke-virtual {v0, v2, v13}, Lcn/mhook/protect/SignConfig;->buildKey(Ljava/io/File;Ljava/io/File;)Lbin/mt/apksign/key/SignatureKey;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v7, v0

    goto :goto_11

    :catchall_0
    move-exception v0

    .line 200
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v15, "  \u6784\u5efa\u7b7e\u540d\u5bc6\u94a5\u5931\u8d25: "

    invoke-direct {v7, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    const/4 v7, 0x0

    .line 208
    :goto_11
    const-string v0, "antidbg"

    invoke-virtual {v4, v0}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const/16 v0, 0x8

    goto :goto_12

    :cond_1b
    move/from16 v0, v19

    .line 209
    :goto_12
    const-string v15, "root"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_1c

    or-int/lit8 v0, v0, 0x1

    .line 210
    :cond_1c
    const-string v15, "emu"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_1d

    or-int/lit8 v0, v0, 0x2

    .line 211
    :cond_1d
    const-string v15, "frida"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_1e

    or-int/lit8 v0, v0, 0x4

    .line 212
    :cond_1e
    const-string v15, "rasp"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_1f

    const/16 v0, 0xf

    .line 213
    :cond_1f
    const-string v15, "integrity"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_20

    or-int/lit8 v0, v0, 0x10

    .line 214
    :cond_20
    const-string v15, "secure"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_21

    or-int/lit8 v0, v0, 0x20

    .line 215
    :cond_21
    const-string/jumbo v15, "sig"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_22

    or-int/lit8 v0, v0, 0x40

    .line 216
    :cond_22
    const-string v15, "multiopen"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_23

    or-int/lit16 v0, v0, 0x80

    .line 217
    :cond_23
    const-string v15, "a11y"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_24

    or-int/lit16 v0, v0, 0x100

    .line 218
    :cond_24
    const-string v15, "clip"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_25

    or-int/lit16 v0, v0, 0x200

    .line 219
    :cond_25
    const-string/jumbo v15, "sslpin"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_26

    or-int/lit16 v0, v0, 0x400

    .line 220
    :cond_26
    const-string v15, "accel"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_27

    or-int/lit16 v0, v0, 0x800

    .line 221
    :cond_27
    const-string v15, "crashlog"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_28

    or-int/lit16 v0, v0, 0x1000

    .line 222
    :cond_28
    const-string v15, "mem"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_29

    or-int/lit16 v0, v0, 0x2000

    .line 223
    :cond_29
    const-string v15, "antihook"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_2a

    or-int/lit16 v0, v0, 0x4000

    .line 224
    :cond_2a
    const-string/jumbo v15, "so_sig"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_2b

    const/high16 v15, 0x10000

    or-int/2addr v0, v15

    .line 225
    :cond_2b
    const-string v15, "fullmem"

    invoke-virtual {v4, v15}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_2c

    const/high16 v15, 0x20000

    or-int/2addr v0, v15

    :cond_2c
    move v15, v0

    .line 232
    invoke-virtual {v4, v12}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2d

    invoke-virtual {v4, v14}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2e

    :cond_2d
    sget-object v0, Lcn/mhook/protect/ProtectEngine;->DPT_META:Ljava/lang/String;

    if-eqz v0, :cond_2e

    move/from16 v12, v18

    goto :goto_13

    :cond_2e
    move/from16 v12, v19

    :goto_13
    if-nez v15, :cond_30

    if-eqz v12, :cond_2f

    goto :goto_14

    :cond_2f
    move-object/from16 v24, v7

    move/from16 v25, v10

    move-object/from16 v20, v13

    move/from16 v10, v19

    goto/16 :goto_1d

    .line 234
    :cond_30
    :goto_14
    new-instance v0, Ljava/io/File;

    const-string v14, "guard.dex"

    invoke-direct {v0, v3, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 235
    const-string v14, "protect/guard.dex"

    invoke-static {v1, v14, v0}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 236
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v14

    if-eqz v14, :cond_37

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v21

    const-wide/16 v24, 0x0

    cmp-long v14, v21, v24

    if-lez v14, :cond_37

    .line 238
    :try_start_3
    new-instance v14, Ljava/util/HashMap;

    invoke-direct {v14}, Ljava/util/HashMap;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object/from16 p3, v0

    .line 239
    :try_start_4
    const-string v0, "Lcn/mhook/protect/rt/GuardProvider;"
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    move-object/from16 v24, v7

    :try_start_5
    sget-object v7, Lcn/mhook/protect/ProtectEngine;->N_GUARD:Ljava/lang/String;

    invoke-interface {v14, v0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    invoke-static/range {p3 .. p3}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v0

    invoke-static {v0, v14, v3}, Lcn/mhook/protect/DexRename;->rename([BLjava/util/Map;Ljava/io/File;)[B

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_15

    :catchall_1
    move-object/from16 p3, v0

    :catchall_2
    move-object/from16 v24, v7

    .line 242
    :catchall_3
    invoke-static/range {p3 .. p3}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v0

    :goto_15
    move-object v7, v0

    and-int/lit8 v0, v15, 0x40

    if-eqz v0, :cond_31

    if-eqz v24, :cond_31

    .line 247
    :try_start_6
    invoke-interface/range {v24 .. v24}, Lbin/mt/apksign/key/SignatureKey;->getCertificate()Ljava/security/cert/X509Certificate;

    move-result-object v0

    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/protect/ProtectEngine;->sha256Hex([B)Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    move-object v14, v0

    goto :goto_16

    :catchall_4
    :cond_31
    move-object/from16 v14, v20

    :goto_16
    move-object/from16 p3, v7

    .line 252
    :try_start_7
    new-instance v7, Ljava/util/zip/ZipFile;

    invoke-direct {v7, v11}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    .line 253
    :try_start_8
    const-string v0, "classes.dex"

    invoke-static {v7, v0}, Lcn/mhook/protect/ProtectEngine;->readEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_32

    .line 254
    invoke-static {v0}, Lcn/mhook/protect/ProtectEngine;->sha256Hex([B)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto :goto_17

    :cond_32
    move-object/from16 v0, v20

    .line 255
    :goto_17
    :try_start_9
    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_1a

    :catchall_5
    move-object/from16 v20, v0

    goto :goto_19

    :catchall_6
    move-exception v0

    move-object/from16 v17, v7

    move-object v7, v0

    .line 252
    :try_start_a
    invoke-virtual/range {v17 .. v17}, Ljava/util/zip/ZipFile;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    goto :goto_18

    :catchall_7
    move-exception v0

    :try_start_b
    invoke-virtual {v7, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_18
    throw v7
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    :catchall_8
    :goto_19
    move-object/from16 v0, v20

    .line 257
    :goto_1a
    iget-object v7, v4, Lcn/mhook/protect/ProtectConfig;->choices:Ljava/util/LinkedHashMap;

    move/from16 v17, v12

    const-string v12, "onHit"

    invoke-virtual {v7, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    const-string/jumbo v12, "\u9000\u51fa"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    xor-int/lit8 v7, v7, 0x1

    .line 258
    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v20, v13

    .line 259
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    move/from16 v25, v10

    const-string v10, ":"

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v7, "UTF-8"

    .line 260
    invoke-virtual {v0, v7}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 259
    const-string v7, "assets/mhook_protect/guard.cfg"

    invoke-interface {v12, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v15, :cond_34

    .line 262
    new-instance v0, Ljava/io/File;

    const-string v7, "librasp_arm64.so"

    invoke-direct {v0, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 263
    const-string v7, "protect/rasp/arm64-v8a/librasp.so"

    invoke-static {v1, v7, v0}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 264
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_33

    const-string v7, "lib/arm64-v8a/librasp.so"

    invoke-static {v0}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v0

    invoke-interface {v12, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    :cond_33
    new-instance v0, Ljava/io/File;

    const-string v7, "librasp_x86_64.so"

    invoke-direct {v0, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 266
    const-string v7, "protect/rasp/x86_64/librasp.so"

    invoke-static {v1, v7, v0}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 267
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_34

    const-string v7, "lib/x86_64/librasp.so"

    invoke-static {v0}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v0

    invoke-interface {v12, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    :cond_34
    new-instance v7, Ljava/util/zip/ZipFile;

    invoke-direct {v7, v11}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 273
    :try_start_c
    invoke-static {v7, v8}, Lcn/mhook/protect/ProtectEngine;->readEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_36

    if-eqz v17, :cond_35

    .line 276
    sget-object v8, Lcn/mhook/protect/ProtectEngine;->N_FACTORY:Ljava/lang/String;

    invoke-static {v8}, Lcn/mhook/protect/ProtectEngine;->descToName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcn/mhook/protect/AxmlLib;->setAppComponentFactory([BLjava/lang/String;)[B

    move-result-object v0

    .line 278
    :cond_35
    sget-object v8, Lcn/mhook/protect/ProtectEngine;->N_GUARD:Ljava/lang/String;

    invoke-static {v8}, Lcn/mhook/protect/ProtectEngine;->descToName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v10, ".mhook.guard"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move/from16 v10, v19

    invoke-static {v0, v8, v6, v10}, Lcn/mhook/protect/AxmlLib;->addProvider([BLjava/lang/String;Ljava/lang/String;Z)[B

    move-result-object v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    move-object/from16 v16, v0

    goto :goto_1b

    :cond_36
    move/from16 v10, v19

    const/16 v16, 0x0

    .line 281
    :goto_1b
    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->close()V

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u2466 \u8fd0\u884c\u65f6\u9632\u62a4\uff1a\u6ce8\u5165 Guard\uff08flags="

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v6, "\uff09"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    move-object/from16 v14, p3

    move-object/from16 v13, v16

    goto :goto_1e

    :catchall_9
    move-exception v0

    move-object v1, v0

    .line 272
    :try_start_d
    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    goto :goto_1c

    :catchall_a
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1c
    throw v1

    :cond_37
    move-object/from16 v24, v7

    move/from16 v25, v10

    move-object/from16 v20, v13

    move/from16 v10, v19

    .line 284
    const-string v0, "  \u8fd0\u884c\u65f6\u9632\u62a4\uff1aguard.dex \u7f3a\u5931\uff0c\u8df3\u8fc7"

    invoke-interface {v5, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    :goto_1d
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 289
    :goto_1e
    sget-object v0, Lcn/mhook/protect/ProtectEngine;->WBC_KEY:[B

    if-eqz v0, :cond_3a

    if-nez v12, :cond_38

    .line 290
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v12, v0

    .line 291
    :cond_38
    sget-object v0, Lcn/mhook/protect/ProtectEngine;->WBC_KEY:[B

    array-length v0, v0

    new-array v6, v0, [B

    :goto_1f
    if-ge v10, v0, :cond_39

    .line 292
    sget-object v7, Lcn/mhook/protect/ProtectEngine;->WBC_KEY:[B

    aget-byte v7, v7, v10

    xor-int/lit8 v7, v7, 0x5a

    int-to-byte v7, v7

    aput-byte v7, v6, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_1f

    .line 293
    :cond_39
    const-string v0, "assets/mhook_protect/str.key"

    invoke-interface {v12, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3a
    move-object v15, v12

    .line 296
    const-string/jumbo v0, "\u2467 \u91cd\u6253\u5305 / \u5bf9\u9f50 ..."

    invoke-interface {v5, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    .line 297
    new-instance v12, Ljava/io/File;

    const-string v0, "protect_unsigned.apk"

    invoke-direct {v12, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 298
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 299
    :cond_3b
    const-string v0, "abi64"

    .line 300
    invoke-virtual {v4, v0}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v16

    const-string v0, "dedup"

    invoke-virtual {v4, v0}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v17

    const-string v0, "mem"

    invoke-virtual {v4, v0}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v0

    const-string/jumbo v3, "so_obf"

    invoke-virtual {v4, v3}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v19

    const-string/jumbo v3, "so_sig"

    invoke-virtual {v4, v3}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v3

    const-string/jumbo v6, "slimupdate"

    .line 301
    invoke-virtual {v4, v6}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v21

    move-object/from16 v22, v20

    move/from16 v20, v3

    move-object/from16 v3, v22

    move-object/from16 v22, v5

    move/from16 v5, v18

    move/from16 v18, v0

    .line 299
    invoke-static/range {v11 .. v22}, Lcn/mhook/protect/ProtectEngine;->repackAndAlign(Ljava/io/File;Ljava/io/File;[B[BLjava/util/Map;ZZZZZZLcn/mhook/npatch/IProgress;)V

    move-object/from16 v6, v22

    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "  \u5bf9\u9f50\u5b8c\u6210: "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v10, 0x400

    div-long/2addr v7, v10

    div-long/2addr v7, v10

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " MB"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v6, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    .line 304
    const-string/jumbo v0, "\u2468 \u7b7e\u540d ..."

    invoke-interface {v6, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    .line 305
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v4, v0}, Lcn/mhook/protect/ProtectEngine;->outputFile(Landroid/content/Context;Lcn/mhook/protect/ProtectConfig;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 306
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v7, "  \u7b7e\u540d\u65b9\u5f0f: "

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v4, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    iget v7, v7, Lcn/mhook/protect/SignConfig;->mode:I

    invoke-static {v7}, Lcn/mhook/protect/ProtectEngine;->modeName(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, "  \u65b9\u6848: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v7, v4, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    invoke-static {v7}, Lcn/mhook/protect/ProtectEngine;->schemeName(Lcn/mhook/protect/SignConfig;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v6, v1}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    if-nez v24, :cond_3c

    .line 308
    iget-object v1, v4, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    invoke-virtual {v1, v2, v3}, Lcn/mhook/protect/SignConfig;->buildKey(Ljava/io/File;Ljava/io/File;)Lbin/mt/apksign/key/SignatureKey;

    move-result-object v7

    goto :goto_20

    :cond_3c
    move-object/from16 v7, v24

    .line 310
    :goto_20
    invoke-static {v12, v0}, Lcn/mhook/protect/ProtectEngine;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 311
    invoke-static {v0, v7, v5, v5}, Lbin/mt/apksign/V2V3SchemeSigner;->sign(Ljava/io/File;Lbin/mt/apksign/key/SignatureKey;ZZ)V

    .line 312
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 314
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5b8c\u6210: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    div-long/2addr v2, v10

    div-long/2addr v2, v10

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " MB)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v6, v1}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    if-lez v9, :cond_3d

    .line 316
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u63d0\u793a: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v23

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v10, v25

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u9879\u9632\u62a4\u5f15\u64ce\u5c1a\u672a\u63a5\u5165\uff0c\u672c\u6b21\u4ec5\u5b8c\u6210\u91cd\u6253\u5305+\u7b7e\u540d\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v6, v1}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    :cond_3d
    return-object v0

    :catchall_b
    move-exception v0

    move-object v1, v0

    .line 113
    :try_start_e
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_c

    goto :goto_21

    :catchall_c
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_21
    throw v1
.end method

.method private static randSeg()Ljava/lang/String;
    .locals 5

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 53
    sget-object v1, Lcn/mhook/protect/ProtectEngine;->RND:Ljava/util/Random;

    const/16 v2, 0x1a

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    const-string v3, "abcdefghijklmnopqrstuvwxyz"

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    :goto_0
    const/4 v4, 0x7

    if-ge v1, v4, :cond_0

    .line 54
    sget-object v4, Lcn/mhook/protect/ProtectEngine;->RND:Ljava/util/Random;

    invoke-virtual {v4, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 55
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1576
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0

    .line 1577
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v0, 0x10000

    .line 1578
    new-array v0, v0, [B

    .line 1580
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1581
    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    .line 1582
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_1
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    .line 1576
    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
.end method

.method private static readEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1586
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1587
    :cond_0
    invoke-static {p0, p1}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object p0

    return-object p0
.end method

.method private static readFile(Ljava/io/File;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 626
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 627
    :try_start_0
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 628
    new-array v1, v1, [B

    .line 630
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 631
    :cond_0
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 632
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 626
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method private static releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V
    .locals 2

    .line 1622
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 p2, 0x10000

    .line 1623
    :try_start_2
    new-array p2, p2, [B

    .line 1625
    :goto_0
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v0}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 1626
    :cond_0
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p0, :cond_2

    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    return-void

    :catchall_0
    move-exception p2

    .line 1622
    :try_start_5
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_1

    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    :try_start_8
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_2
    throw p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    :cond_2
    return-void
.end method

.method private static renameApk(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/protect/ProtectConfig;Lcn/mhook/npatch/IProgress;Ljava/lang/String;)Ljava/io/File;
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    .line 1191
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 1192
    new-instance v3, Ljava/util/zip/ZipFile;

    invoke-direct {v3, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 1193
    :try_start_0
    const-string v4, "AndroidManifest.xml"

    invoke-static {v3, v4}, Lcn/mhook/protect/ProtectEngine;->readEntry(Ljava/util/zip/ZipFile;Ljava/lang/String;)[B

    move-result-object v4

    if-eqz v4, :cond_0

    .line 1194
    invoke-static {v4}, Lcn/mhook/protect/AxmlLib;->listAndroidNames([B)Ljava/util/Set;

    move-result-object v4

    invoke-interface {v9, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_b

    .line 1195
    :cond_0
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V

    .line 1196
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 1197
    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    .line 1198
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    .line 1199
    new-instance v12, Ljava/util/HashSet;

    invoke-direct {v12}, Ljava/util/HashSet;-><init>()V

    .line 1200
    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 1201
    new-instance v13, Ljava/util/HashMap;

    invoke-direct {v13}, Ljava/util/HashMap;-><init>()V

    .line 1202
    new-instance v14, Ljava/util/HashMap;

    invoke-direct {v14}, Ljava/util/HashMap;-><init>()V

    .line 1203
    new-instance v3, Ljava/util/zip/ZipFile;

    invoke-direct {v3, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 1204
    :try_start_1
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 1205
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/zip/ZipEntry;

    .line 1206
    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v6

    if-nez v6, :cond_1

    goto :goto_0

    .line 1207
    :cond_1
    new-instance v6, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 1208
    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v15

    invoke-static {v3, v5}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object v5

    invoke-direct {v6, v15, v5}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V

    .line 1209
    invoke-virtual {v6}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_9

    move-object/from16 p0, v3

    .line 1210
    :try_start_2
    invoke-virtual {v15}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getType()Ljava/lang/String;

    move-result-object v3

    move-object/from16 p5, v4

    invoke-virtual {v15}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getSuperclass()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v7, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1211
    invoke-virtual {v15}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getType()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    move-object/from16 v16, v5

    invoke-virtual {v15}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getInterfaces()Ljava/util/List;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v11, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1212
    invoke-virtual {v15}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getAccessFlags()I

    move-result v3

    sget-object v4, Lorg/jf/dexlib2/AccessFlags;->ENUM:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v4}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v4

    and-int/2addr v3, v4

    if-eqz v3, :cond_2

    invoke-virtual {v15}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v12, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1213
    :cond_2
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1214
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1215
    invoke-virtual {v15}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lorg/jf/dexlib2/iface/Method;

    .line 1216
    invoke-interface/range {v17 .. v17}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v18

    sget-object v19, Lorg/jf/dexlib2/AccessFlags;->NATIVE:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual/range {v19 .. v19}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v19

    and-int v18, v18, v19

    if-eqz v18, :cond_3

    move-object/from16 v18, v5

    .line 1217
    invoke-virtual {v15}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v8, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_3
    move-object/from16 v18, v5

    .line 1218
    :goto_3
    invoke-interface/range {v17 .. v17}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v5, v18

    goto :goto_2

    .line 1220
    :cond_4
    invoke-virtual {v15}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getFields()Ljava/lang/Iterable;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lorg/jf/dexlib2/iface/Field;

    move-object/from16 v18, v5

    invoke-interface/range {v17 .. v17}, Lorg/jf/dexlib2/iface/Field;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v5, v18

    goto :goto_4

    .line 1221
    :cond_5
    invoke-virtual {v15}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v13, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1222
    invoke-virtual {v15}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v14, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v3, p0

    move-object/from16 v4, p5

    move-object/from16 v5, v16

    goto/16 :goto_1

    :cond_6
    move-object/from16 p0, v3

    move-object/from16 p5, v4

    .line 1224
    invoke-virtual {v6}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getStringReferences()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/dexbacked/reference/DexBackedStringReference;

    .line 1225
    invoke-virtual {v4}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedStringReference;->getString()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 1226
    invoke-interface {v10, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_5

    :cond_8
    move-object/from16 v3, p0

    move-object/from16 v4, p5

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_1c

    :cond_9
    move-object/from16 p0, v3

    .line 1229
    invoke-virtual/range {p0 .. p0}, Ljava/util/zip/ZipFile;->close()V

    .line 1230
    iget-object v3, v1, Lcn/mhook/protect/ProtectConfig;->choices:Ljava/util/LinkedHashMap;

    const-string v4, "obfScope"

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string/jumbo v4, "\u5168\u90e8"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 1231
    iget-object v3, v1, Lcn/mhook/protect/ProtectConfig;->texts:Ljava/util/LinkedHashMap;

    const-string v5, "obfInclude"

    invoke-virtual {v3, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Ljava/lang/String;

    .line 1232
    iget-object v1, v1, Lcn/mhook/protect/ProtectConfig;->texts:Ljava/util/LinkedHashMap;

    const-string v3, "exclude"

    invoke-virtual {v1, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Ljava/lang/String;

    .line 1233
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 1234
    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    move/from16 p0, v15

    if-eqz p0, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v15, v16

    check-cast v15, Ljava/lang/String;

    move-object/from16 p3, v3

    const/16 v3, 0x2f

    .line 1235
    invoke-virtual {v15, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    move/from16 p5, v4

    if-lez v3, :cond_a

    const/4 v4, 0x0

    .line 1236
    invoke-virtual {v15, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_7

    :cond_a
    const-string v3, ""

    .line 1237
    :goto_7
    new-instance v4, Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcn/mhook/protect/ProtectEngine$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v3, p3

    move/from16 v4, p5

    goto :goto_6

    :cond_b
    move/from16 p5, v4

    .line 1239
    new-instance v15, Ljava/util/HashMap;

    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    .line 1240
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v16, v3

    check-cast v16, Ljava/util/Map$Entry;

    .line 1241
    invoke-interface/range {v16 .. v16}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    xor-int/lit8 v17, v3, 0x1

    .line 1242
    invoke-interface/range {v16 .. v16}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_9
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    move/from16 v4, p5

    .line 1243
    invoke-static/range {v3 .. v10}, Lcn/mhook/protect/ProtectEngine;->eligible(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)Z

    move-result v3

    move-object/from16 v19, v6

    move-object v6, v5

    move v5, v4

    if-nez v3, :cond_c

    const/16 v17, 0x0

    goto :goto_a

    :cond_c
    move/from16 p5, v5

    move-object v5, v6

    move-object/from16 v6, v19

    goto :goto_9

    :cond_d
    move-object/from16 v19, v6

    move-object v6, v5

    move/from16 v5, p5

    :goto_a
    if-nez v17, :cond_e

    :goto_b
    move/from16 p5, v5

    move-object v5, v6

    move-object/from16 v6, v19

    goto :goto_8

    .line 1249
    :cond_e
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "L"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 p3, v1

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1250
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 1251
    invoke-interface/range {v16 .. v16}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_10

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 p5, v4

    move-object/from16 v4, v16

    check-cast v4, Ljava/lang/String;

    move/from16 v16, v5

    .line 1254
    :cond_f
    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v5

    .line 1255
    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_f

    move-object/from16 v17, v3

    .line 1256
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ";"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v15, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v4, p5

    move/from16 v5, v16

    move-object/from16 v3, v17

    goto :goto_c

    :cond_10
    move-object/from16 v1, p3

    goto :goto_b

    .line 1259
    :cond_11
    invoke-interface {v15}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 1260
    const-string v1, "  \u91cd\u547d\u540d\uff1a\u65e0\u7b26\u5408\u6761\u4ef6\u7684\u7c7b\uff0c\u8df3\u8fc7"

    invoke-interface {v2, v1}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object v0

    .line 1264
    :cond_12
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1265
    invoke-interface {v15}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1266
    invoke-interface {v12, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_13

    goto :goto_d

    .line 1268
    :cond_13
    invoke-interface {v7, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move-object v8, v6

    const/4 v6, 0x0

    :goto_e
    if-eqz v8, :cond_15

    add-int/lit8 v9, v6, 0x1

    const/16 v4, 0x3c

    if-ge v6, v4, :cond_15

    .line 1271
    invoke-interface {v15, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    const/4 v4, 0x0

    goto :goto_f

    .line 1272
    :cond_14
    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v8, v4

    check-cast v8, Ljava/lang/String;

    move v6, v9

    const/4 v4, 0x1

    goto :goto_e

    :cond_15
    const/4 v4, 0x1

    :goto_f
    if-eqz v4, :cond_18

    .line 1275
    new-instance v6, Ljava/util/ArrayDeque;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v8

    invoke-interface {v11, v5, v8}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Collection;

    invoke-direct {v6, v8}, Ljava/util/ArrayDeque;-><init>(Ljava/util/Collection;)V

    .line 1276
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    .line 1277
    :goto_10
    invoke-interface {v6}, Ljava/util/Deque;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_18

    .line 1278
    invoke-interface {v6}, Ljava/util/Deque;->poll()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 1279
    invoke-interface {v8, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_16

    goto :goto_10

    .line 1280
    :cond_16
    invoke-interface {v15, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_17

    move-object/from16 p5, v3

    const/4 v4, 0x0

    goto :goto_11

    :cond_17
    move-object/from16 p5, v3

    .line 1281
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v11, v9, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v6, v3}, Ljava/util/Deque;->addAll(Ljava/util/Collection;)Z

    move-object/from16 v3, p5

    goto :goto_10

    :cond_18
    move-object/from16 p5, v3

    :goto_11
    if-eqz v4, :cond_19

    .line 1284
    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_19
    move-object/from16 v3, p5

    const/4 v4, 0x1

    goto/16 :goto_d

    .line 1286
    :cond_1a
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 1287
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 1288
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_21

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 1289
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    invoke-interface {v13, v6, v7}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1c
    :goto_12
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1e

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-eqz v8, :cond_1c

    .line 1290
    const-string v9, "<"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1c

    invoke-interface {v10, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1d

    goto :goto_12

    .line 1291
    :cond_1d
    invoke-interface {v3, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1c

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v3, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    .line 1293
    :cond_1e
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    invoke-interface {v14, v6, v7}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1f
    :goto_13
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-eqz v7, :cond_1f

    .line 1294
    invoke-interface {v10, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_20

    goto :goto_13

    .line 1295
    :cond_20
    invoke-interface {v4, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1f

    invoke-static {}, Lcn/mhook/protect/ProtectEngine;->randSeg()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_13

    .line 1298
    :cond_21
    new-instance v5, Ljava/io/File;

    const-string v6, "protect_rename.apk"

    move-object/from16 v7, p2

    invoke-direct {v5, v7, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1299
    new-instance v6, Ljava/util/zip/ZipFile;

    invoke-direct {v6, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 1300
    :try_start_3
    new-instance v8, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v8, v0}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    .line 1301
    :try_start_4
    new-instance v9, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v9, v8}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    const/high16 v0, 0x10000

    .line 1302
    :try_start_5
    new-array v0, v0, [B

    .line 1303
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v10

    :cond_22
    :goto_14
    invoke-interface {v10}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v11

    if-eqz v11, :cond_29

    .line 1304
    invoke-interface {v10}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/zip/ZipEntry;

    .line 1305
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v12

    .line 1306
    invoke-virtual {v12}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v13

    .line 1307
    const-string v14, "meta-inf/"

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_23

    const-string v14, ".sf"

    invoke-virtual {v13, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_22

    const-string v14, ".rsa"

    invoke-virtual {v13, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_22

    const-string v14, ".dsa"

    .line 1308
    invoke-virtual {v13, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_22

    const-string v14, ".ec"

    invoke-virtual {v13, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_23

    goto :goto_14

    .line 1311
    :cond_23
    invoke-static {v12}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v13

    if-lez v13, :cond_24

    .line 1312
    invoke-static {v6, v11}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object v16

    move-object/from16 v18, v1

    move-object/from16 v19, v3

    move-object/from16 v20, v4

    move-object/from16 v21, v7

    move-object/from16 v17, v15

    invoke-static/range {v16 .. v21}, Lcn/mhook/protect/DexRename;->rename([BLjava/util/Map;Ljava/util/Set;Ljava/util/Map;Ljava/util/Map;Ljava/io/File;)[B

    move-result-object v1

    invoke-static {v9, v12, v1}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    :goto_15
    move-object/from16 v7, p2

    move-object/from16 v15, v17

    move-object/from16 v1, v18

    move-object/from16 v3, v19

    move-object/from16 v4, v20

    goto :goto_14

    :cond_24
    move-object/from16 v18, v1

    move-object/from16 v19, v3

    move-object/from16 v20, v4

    move-object/from16 v17, v15

    .line 1316
    new-instance v1, Ljava/util/zip/ZipEntry;

    invoke-direct {v1, v12}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 1317
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v3

    if-nez v3, :cond_25

    const/4 v4, 0x0

    .line 1318
    invoke-virtual {v1, v4}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 1319
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 1320
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 1321
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_16

    :cond_25
    const/16 v3, 0x8

    .line 1323
    invoke-virtual {v1, v3}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 1325
    :goto_16
    invoke-virtual {v8}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count()J

    move-result-wide v3

    invoke-static {v3, v4, v1, v12}, Lcn/mhook/protect/ProtectEngine;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 1326
    invoke-virtual {v9, v1}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 1327
    invoke-virtual {v6, v11}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 1329
    :goto_17
    :try_start_6
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_26

    const/4 v4, 0x0

    invoke-virtual {v9, v0, v4, v3}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_17

    :cond_26
    const/4 v4, 0x0

    if-eqz v1, :cond_27

    .line 1330
    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 1331
    :cond_27
    invoke-virtual {v9}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_15

    :catchall_1
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_28

    .line 1327
    :try_start_8
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto :goto_18

    :catchall_2
    move-exception v0

    :try_start_9
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_28
    :goto_18
    throw v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :cond_29
    move-object/from16 v19, v3

    move-object/from16 v20, v4

    move-object/from16 v17, v15

    .line 1333
    :try_start_a
    invoke-virtual {v9}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    :try_start_b
    invoke-virtual {v8}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V

    .line 1334
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  \u91cd\u547d\u540d\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface/range {v17 .. v17}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u7c7b\uff0c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface/range {v19 .. v19}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u65b9\u6cd5\uff0c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1335
    invoke-interface/range {v20 .. v20}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u5b57\u6bb5"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1334
    invoke-interface {v2, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object v5

    :catchall_3
    move-exception v0

    move-object v1, v0

    .line 1299
    :try_start_c
    invoke-virtual {v9}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    goto :goto_19

    :catchall_4
    move-exception v0

    :try_start_d
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_19
    throw v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    :catchall_5
    move-exception v0

    move-object v1, v0

    :try_start_e
    invoke-virtual {v8}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    goto :goto_1a

    :catchall_6
    move-exception v0

    :try_start_f
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1a
    throw v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    :catchall_7
    move-exception v0

    move-object v1, v0

    :try_start_10
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    goto :goto_1b

    :catchall_8
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1b
    throw v1

    :catchall_9
    move-exception v0

    move-object/from16 p0, v3

    :goto_1c
    move-object v1, v0

    .line 1203
    :try_start_11
    invoke-virtual/range {p0 .. p0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_a

    goto :goto_1d

    :catchall_a
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1d
    throw v1

    :catchall_b
    move-exception v0

    move-object v1, v0

    .line 1192
    :try_start_12
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_c

    goto :goto_1e

    :catchall_c
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1e
    throw v1
.end method

.method private static repackAndAlign(Ljava/io/File;Ljava/io/File;[B[BLjava/util/Map;ZZZZZZLcn/mhook/npatch/IProgress;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "[B[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;ZZZZZZ",
            "Lcn/mhook/npatch/IProgress;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p3

    move-object/from16 v1, p11

    if-eqz p7, :cond_0

    .line 1385
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-eqz p9, :cond_1

    .line 1386
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    .line 1387
    :goto_1
    new-instance v5, Ljava/util/TreeMap;

    invoke-direct {v5}, Ljava/util/TreeMap;-><init>()V

    .line 1388
    new-instance v6, Ljava/util/zip/ZipFile;

    move-object/from16 v7, p0

    invoke-direct {v6, v7}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 1389
    :try_start_0
    new-instance v7, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;

    new-instance v8, Ljava/io/FileOutputStream;

    move-object/from16 v9, p1

    invoke-direct {v8, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v7, v8}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 1390
    :try_start_1
    new-instance v8, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v8, v7}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    if-eqz p6, :cond_2

    const/16 v9, 0x9

    .line 1391
    :try_start_2
    invoke-virtual {v8, v9}, Ljava/util/zip/ZipOutputStream;->setLevel(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object/from16 p7, v7

    goto/16 :goto_16

    :cond_2
    :goto_2
    const/high16 v9, 0x10000

    .line 1392
    :try_start_3
    new-array v9, v9, [B

    .line 1395
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v10

    const/4 v12, 0x0

    :goto_3
    invoke-interface {v10}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v13
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v13, :cond_3

    .line 1396
    :try_start_4
    invoke-interface {v10}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    .line 1400
    :cond_3
    :try_start_5
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v10

    const/4 v13, 0x0

    :goto_4
    invoke-interface {v10}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v14

    if-eqz v14, :cond_18

    .line 1401
    invoke-interface {v10}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/zip/ZipEntry;

    .line 1402
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v15

    .line 1403
    invoke-virtual {v15}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 1405
    const-string v11, "meta-inf/"

    invoke-virtual {v2, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz v11, :cond_5

    :try_start_6
    const-string v11, ".sf"

    invoke-virtual {v2, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_4

    const-string v11, ".rsa"

    invoke-virtual {v2, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_4

    const-string v11, ".dsa"

    .line 1406
    invoke-virtual {v2, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_4

    const-string v11, ".ec"

    invoke-virtual {v2, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-eqz v2, :cond_5

    :cond_4
    move-object/from16 p7, v7

    move-object/from16 p1, v10

    :goto_5
    move/from16 p6, v13

    goto/16 :goto_9

    .line 1409
    :cond_5
    const-string v2, "/"

    const-string v11, "lib/"

    const/16 v16, 0x1

    if-eqz p5, :cond_6

    :try_start_7
    invoke-virtual {v15, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v17
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-eqz v17, :cond_6

    move-object/from16 p7, v7

    .line 1410
    :try_start_8
    invoke-virtual {v15, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    move-object/from16 p1, v10

    .line 1411
    array-length v10, v7

    move-object/from16 p6, v7

    const/4 v7, 0x3

    if-lt v10, v7, :cond_7

    const-string v7, "arm64-v8a"

    aget-object v10, p6, v16

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    goto :goto_5

    :cond_6
    move-object/from16 p7, v7

    move-object/from16 p1, v10

    :cond_7
    const/16 v7, 0x8

    if-nez p8, :cond_9

    if-eqz p9, :cond_8

    goto :goto_6

    :cond_8
    move/from16 p6, v13

    goto :goto_8

    .line 1413
    :cond_9
    :goto_6
    invoke-virtual {v15, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8

    const-string v10, ".so"

    invoke-virtual {v15, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 1414
    invoke-static {v6, v14}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object v2

    if-eqz p8, :cond_a

    .line 1415
    invoke-static {v2}, Lcn/mhook/protect/ElfStrip;->strip([B)[B

    move-result-object v2

    :cond_a
    if-eqz v4, :cond_b

    .line 1416
    invoke-static {v2}, Lcn/mhook/protect/ProtectEngine;->sha256Hex([B)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v4, v15, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1417
    :cond_b
    new-instance v10, Ljava/util/zip/ZipEntry;

    invoke-direct {v10, v15}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 1418
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v11

    if-nez v11, :cond_c

    const/4 v11, 0x0

    .line 1419
    invoke-virtual {v10, v11}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 1420
    array-length v7, v2

    move/from16 p6, v13

    int-to-long v13, v7

    invoke-virtual {v10, v13, v14}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 1421
    array-length v7, v2

    int-to-long v13, v7

    invoke-virtual {v10, v13, v14}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 1422
    new-instance v7, Ljava/util/zip/CRC32;

    invoke-direct {v7}, Ljava/util/zip/CRC32;-><init>()V

    .line 1423
    invoke-virtual {v7, v2}, Ljava/util/zip/CRC32;->update([B)V

    .line 1424
    invoke-virtual {v7}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v13

    invoke-virtual {v10, v13, v14}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_7

    :cond_c
    move/from16 p6, v13

    .line 1426
    invoke-virtual {v10, v7}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 1428
    :goto_7
    invoke-virtual/range {p7 .. p7}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count()J

    move-result-wide v13

    invoke-static {v13, v14, v10, v15}, Lcn/mhook/protect/ProtectEngine;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 1429
    invoke-virtual {v8, v10}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 1430
    invoke-virtual {v8, v2}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 1431
    invoke-virtual {v8}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    goto :goto_9

    :goto_8
    if-eqz v4, :cond_d

    .line 1434
    const-string v10, "assets/mhook_protect/so/"

    invoke-virtual {v15, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_d

    const-string v10, ".enc"

    invoke-virtual {v15, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_d

    .line 1435
    invoke-static {v6, v14}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object v2

    .line 1436
    invoke-static {v2}, Lcn/mhook/protect/ProtectEngine;->sha256Hex([B)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v15, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1437
    invoke-static {v8, v15, v2}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    goto :goto_9

    .line 1440
    :cond_d
    invoke-static {v15}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v10

    if-lez v10, :cond_e

    .line 1442
    invoke-static {v15}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v6, v14}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object v7

    invoke-static {v7}, Lcn/mhook/protect/ProtectEngine;->fixDexHeader([B)[B

    move-result-object v7

    invoke-virtual {v5, v2, v7}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_9
    move-object/from16 v10, p1

    move/from16 v13, p6

    :goto_a
    move-object/from16 v7, p7

    goto/16 :goto_4

    .line 1446
    :cond_e
    const-string v10, "AndroidManifest.xml"

    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_f

    if-eqz p2, :cond_f

    move-object/from16 v10, p2

    goto :goto_b

    :cond_f
    const/4 v10, 0x0

    .line 1449
    :goto_b
    new-instance v13, Ljava/util/zip/ZipEntry;

    invoke-direct {v13, v15}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 1450
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v17

    if-nez v17, :cond_10

    if-eqz p10, :cond_11

    const-string v7, "resources.arsc"

    .line 1451
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_11

    invoke-virtual {v15, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_10

    goto :goto_c

    :cond_10
    const/16 v16, 0x0

    :cond_11
    :goto_c
    if-eqz v10, :cond_12

    const/16 v7, 0x8

    .line 1453
    invoke-virtual {v13, v7}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    move-object v7, v4

    move-object v11, v5

    goto :goto_d

    :cond_12
    if-eqz v16, :cond_13

    const/4 v11, 0x0

    .line 1455
    invoke-virtual {v13, v11}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    move-object v7, v4

    move-object v11, v5

    .line 1456
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v4

    invoke-virtual {v13, v4, v5}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 1457
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v4

    invoke-virtual {v13, v4, v5}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 1458
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v4

    invoke-virtual {v13, v4, v5}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_d

    :cond_13
    move-object v7, v4

    move-object v11, v5

    const/16 v4, 0x8

    .line 1460
    invoke-virtual {v13, v4}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 1462
    :goto_d
    invoke-virtual/range {p7 .. p7}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count()J

    move-result-wide v4

    invoke-static {v4, v5, v13, v15}, Lcn/mhook/protect/ProtectEngine;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 1463
    invoke-virtual {v8, v13}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    if-eqz v10, :cond_14

    .line 1465
    invoke-virtual {v8, v10}, Ljava/util/zip/ZipOutputStream;->write([B)V

    const/4 v10, 0x0

    goto :goto_f

    .line 1467
    :cond_14
    invoke-virtual {v6, v14}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4

    .line 1469
    :goto_e
    invoke-virtual {v4, v9}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v10, -0x1

    if-eq v5, v10, :cond_15

    const/4 v10, 0x0

    invoke-virtual {v8, v9, v10, v5}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_e

    :cond_15
    const/4 v10, 0x0

    .line 1470
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 1472
    :goto_f
    invoke-virtual {v8}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    add-int/lit8 v13, p6, 0x1

    if-eqz v1, :cond_17

    .line 1474
    rem-int/lit16 v4, v13, 0x1f4

    if-eqz v4, :cond_16

    if-ne v13, v12, :cond_17

    :cond_16
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    \u5904\u7406 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    :cond_17
    move-object/from16 v10, p1

    move-object v4, v7

    move-object v5, v11

    goto/16 :goto_a

    :cond_18
    move-object v11, v5

    move-object/from16 p7, v7

    const/4 v10, 0x0

    move-object v7, v4

    .line 1477
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz v0, :cond_19

    .line 1478
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1480
    :cond_19
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v11, v10

    :cond_1a
    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    if-nez v11, :cond_1b

    .line 1481
    const-string v5, "classes.dex"

    goto :goto_11

    :cond_1b
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "classes"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v9, v11, 0x1

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, ".dex"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_11
    add-int/lit8 v11, v11, 0x1

    .line 1483
    invoke-static {v8, v5, v4}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    if-eqz v3, :cond_1a

    .line 1484
    invoke-static {v4}, Lcn/mhook/protect/ProtectEngine;->sha256Hex([B)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    :cond_1c
    if-eqz v0, :cond_1d

    if-eqz v1, :cond_1d

    .line 1487
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "  \u6ce8\u5165\u8fd0\u884c\u65f6\u9632\u62a4 ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v0, v0

    div-int/lit16 v0, v0, 0x400

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " KB)\uff0cdex \u91cd\u7f16\u53f7\u4e3a "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    :cond_1d
    if-eqz p4, :cond_1e

    .line 1490
    invoke-interface/range {p4 .. p4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1491
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v8, v2, v1}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_12

    :cond_1e
    const/16 v0, 0xa

    const/16 v1, 0x3a

    .line 1494
    const-string v2, "UTF-8"

    if-eqz v3, :cond_20

    :try_start_9
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_20

    .line 1495
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 1496
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 1497
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_13

    .line 1499
    :cond_1f
    const-string v3, "assets/mhook_protect/dexhash.cfg"

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-static {v8, v3, v4}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    :cond_20
    if-eqz v7, :cond_22

    .line 1501
    invoke-interface {v7}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_22

    .line 1502
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1503
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_14
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_21

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 1504
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_14

    .line 1506
    :cond_21
    const-string v0, "assets/mhook_protect/sohash.cfg"

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v8, v0, v1}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 1508
    :cond_22
    :try_start_a
    invoke-virtual {v8}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :try_start_b
    invoke-virtual/range {p7 .. p7}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V

    return-void

    :catchall_1
    move-exception v0

    goto :goto_15

    :catchall_2
    move-exception v0

    move-object/from16 p7, v7

    :goto_15
    move-object v1, v0

    .line 1388
    :goto_16
    :try_start_c
    invoke-virtual {v8}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    goto :goto_17

    :catchall_3
    move-exception v0

    :try_start_d
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_17
    throw v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    :catchall_4
    move-exception v0

    goto :goto_18

    :catchall_5
    move-exception v0

    move-object/from16 p7, v7

    :goto_18
    move-object v1, v0

    :try_start_e
    invoke-virtual/range {p7 .. p7}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    goto :goto_19

    :catchall_6
    move-exception v0

    :try_start_f
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_19
    throw v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    :catchall_7
    move-exception v0

    move-object v1, v0

    :try_start_10
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    goto :goto_1a

    :catchall_8
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1a
    throw v1
.end method

.method private static safe(Lcn/mhook/protect/ProtectEngine$Throwing;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/mhook/protect/ProtectEngine$Throwing<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 327
    :try_start_0
    invoke-interface {p0}, Lcn/mhook/protect/ProtectEngine$Throwing;->get()Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static schemeName(Lcn/mhook/protect/SignConfig;)Ljava/lang/String;
    .locals 2

    .line 1595
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1596
    iget-boolean v1, p0, Lcn/mhook/protect/SignConfig;->v1:Z

    if-eqz v1, :cond_0

    const-string v1, "V1+"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1597
    :cond_0
    iget-boolean v1, p0, Lcn/mhook/protect/SignConfig;->v2:Z

    if-eqz v1, :cond_1

    const-string v1, "V2+"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1598
    :cond_1
    iget-boolean v1, p0, Lcn/mhook/protect/SignConfig;->v3:Z

    if-eqz v1, :cond_2

    const-string v1, "V3+"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1599
    :cond_2
    iget-boolean v1, p0, Lcn/mhook/protect/SignConfig;->v4:Z

    if-eqz v1, :cond_3

    const-string v1, "V4+"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1600
    :cond_3
    iget-boolean p0, p0, Lcn/mhook/protect/SignConfig;->zipalign:Z

    if-eqz p0, :cond_4

    const-string/jumbo p0, "\u5bf9\u9f50"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1601
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1602
    const-string v0, "+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_5
    return-object p0
.end method

.method private static sha256Hex([B)Ljava/lang/String;
    .locals 6

    .line 616
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 617
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 618
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    shr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    and-int/lit8 v3, v3, 0xf

    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 619
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 621
    :catch_0
    const-string p0, ""

    return-object p0
.end method

.method private static simpleName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2f

    .line 1187
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static soEncApk(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/protect/ProtectConfig;Lcn/mhook/npatch/IProgress;)Ljava/io/File;
    .locals 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    .line 975
    const-string v3, "/"

    new-instance v4, Ljava/io/File;

    const-string/jumbo v5, "soloader.dex"

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 976
    const-string v5, "protect/soloader.dex"

    move-object/from16 v6, p0

    invoke-static {v6, v5, v4}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 978
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-lez v5, :cond_0

    .line 980
    :try_start_0
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 981
    const-string v6, "Lcn/mhook/protect/rt/SoLoader;"

    sget-object v7, Lcn/mhook/protect/ProtectEngine;->N_SOLOADER:Ljava/lang/String;

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 982
    invoke-static {v4}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v6

    invoke-static {v6, v5, v1}, Lcn/mhook/protect/DexRename;->rename([BLjava/util/Map;Ljava/io/File;)[B

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 984
    :catchall_0
    invoke-static {v4}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v4

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-nez v4, :cond_1

    .line 988
    const-string v1, "  SO \u52a0\u58f3\uff1asoloader.dex \u7f3a\u5931\uff0c\u8df3\u8fc7"

    invoke-interface {v2, v1}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object v0

    .line 991
    :cond_1
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 992
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 993
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 994
    new-instance v8, Ljava/util/zip/ZipFile;

    invoke-direct {v8, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 995
    :try_start_1
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v9

    :cond_2
    invoke-interface {v9}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v10

    if-eqz v10, :cond_3

    .line 996
    invoke-interface {v9}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/zip/ZipEntry;

    .line 997
    invoke-virtual {v10}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    .line 998
    const-string v12, "lib/"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_2

    const-string v12, ".so"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 999
    invoke-static {v8, v10}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object v10

    .line 1000
    invoke-interface {v5, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1001
    invoke-static {v10}, Lcn/mhook/protect/ElfStrip;->needed([B)Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-interface {v6, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_10

    goto :goto_1

    .line 1004
    :cond_3
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->close()V

    .line 1005
    new-instance v8, Ljava/util/zip/ZipFile;

    invoke-direct {v8, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 1006
    :try_start_2
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v9

    :catchall_1
    :cond_4
    :goto_2
    invoke-interface {v9}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v10

    if-eqz v10, :cond_7

    .line 1007
    invoke-interface {v9}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/zip/ZipEntry;

    .line 1008
    invoke-virtual {v10}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_e

    if-nez v11, :cond_5

    goto :goto_2

    .line 1010
    :cond_5
    :try_start_3
    new-instance v11, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 1011
    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v12

    invoke-static {v8, v10}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object v10

    invoke-direct {v11, v12, v10}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V

    .line 1012
    invoke-virtual {v11}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getStringReferences()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_6
    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/dexlib2/dexbacked/reference/DexBackedStringReference;

    .line 1013
    invoke-virtual {v11}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedStringReference;->getString()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_6

    invoke-virtual {v11}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedStringReference;->getString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v7, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    .line 1018
    :cond_7
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->close()V

    .line 1019
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1020
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/16 v10, 0x2f

    const/4 v11, 0x1

    if-eqz v9, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .line 1021
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v13, v10}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v10

    add-int/2addr v10, v11

    invoke-virtual {v12, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    .line 1022
    invoke-interface {v6, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    goto :goto_4

    .line 1023
    :cond_8
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    const/4 v12, 0x3

    sub-int/2addr v11, v12

    invoke-virtual {v10, v12, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    .line 1024
    invoke-interface {v7, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_9

    invoke-interface {v7, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_9

    goto :goto_4

    .line 1025
    :cond_9
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    invoke-interface {v8, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 1027
    :cond_a
    invoke-interface {v8}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_b

    .line 1028
    const-string v1, "  SO \u52a0\u58f3\uff1a\u65e0\u53ef\u52a0\u5bc6\u7684\u53f6\u5b50\u5e93\uff0c\u8df3\u8fc7"

    invoke-interface {v2, v1}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object v0

    :cond_b
    const/16 v5, 0x10

    .line 1031
    new-array v6, v5, [B

    .line 1032
    new-instance v7, Ljava/security/SecureRandom;

    invoke-direct {v7}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v7, v6}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 1033
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v12, 0x0

    :goto_5
    if-ge v12, v5, :cond_c

    .line 1034
    aget-byte v13, v6, v12

    invoke-static {v13}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v13

    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v13

    const-string v14, "%02x"

    invoke-static {v14, v13}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 1036
    :cond_c
    new-instance v5, Ljava/io/File;

    const-string v12, "protect_so.apk"

    invoke-direct {v5, v1, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1038
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 1039
    :try_start_4
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v12

    move v13, v11

    :cond_d
    :goto_6
    invoke-interface {v12}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v14

    if-eqz v14, :cond_e

    .line 1040
    invoke-interface {v12}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/zip/ZipEntry;

    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v14
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_c

    if-le v14, v13, :cond_d

    move v13, v14

    goto :goto_6

    .line 1043
    :cond_e
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    .line 1045
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 1046
    :try_start_5
    new-instance v12, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v12, v0}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_a

    .line 1047
    :try_start_6
    new-instance v14, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v14, v12}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    const/high16 v0, 0x10000

    .line 1048
    :try_start_7
    new-array v15, v0, [B

    .line 1049
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v16

    move/from16 p0, v11

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/16 v17, 0x0

    :goto_7
    invoke-interface/range {v16 .. v16}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 1050
    invoke-interface/range {v16 .. v16}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    .line 1051
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v18, v5

    .line 1052
    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v19, v7

    .line 1053
    const-string v7, "meta-inf/"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_10

    const-string v7, ".sf"

    invoke-virtual {v5, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_f

    const-string v7, ".rsa"

    invoke-virtual {v5, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_f

    const-string v7, ".dsa"

    .line 1054
    invoke-virtual {v5, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_f

    const-string v7, ".ec"

    invoke-virtual {v5, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_10

    :cond_f
    move-object/from16 v22, v3

    move-object v7, v6

    move-object/from16 v20, v8

    move/from16 v5, v17

    move-object/from16 v8, p3

    goto/16 :goto_e

    .line 1057
    :cond_10
    invoke-interface {v8, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 1058
    invoke-virtual {v10, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/16 v5, 0x2f

    .line 1059
    invoke-virtual {v10, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v10, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 1060
    invoke-interface {v8, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    .line 1061
    const-string/jumbo v5, "so_obf"

    move-object/from16 v20, v8

    move-object/from16 v8, p3

    invoke-virtual {v8, v5}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_11

    invoke-static {v10}, Lcn/mhook/protect/ElfStrip;->strip([B)[B

    move-result-object v10

    .line 1062
    :cond_11
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p1, v0

    const-string v0, "assets/mhook_protect/so/"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v5, p1, p0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ".enc"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1063
    invoke-static {v6, v10}, Lcn/mhook/protect/ProtectEngine;->encrypt([B[B)[B

    move-result-object v5

    .line 1062
    invoke-static {v14, v0, v5}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v5, v18

    move-object/from16 v7, v19

    move-object/from16 v8, v20

    goto/16 :goto_10

    :cond_12
    move-object/from16 v20, v8

    move-object/from16 v8, p3

    .line 1067
    invoke-static {v10}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_14

    .line 1068
    invoke-static {v1, v0}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object v21
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 1070
    :try_start_8
    filled-new-array/range {v17 .. v17}, [I

    move-result-object v26

    .line 1071
    const-string v22, "Ljava/lang/System;"

    const-string v23, "loadLibrary"

    sget-object v24, Lcn/mhook/protect/ProtectEngine;->N_SOLOADER:Ljava/lang/String;

    const-string v25, "load"

    invoke-static/range {v21 .. v26}, Lcn/mhook/protect/DexInvokeRedirect;->rewriteDex([BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[I)[B

    move-result-object v5
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    if-eqz v5, :cond_13

    .line 1073
    :try_start_9
    aget v0, v26, v17
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    add-int/2addr v11, v0

    move-object/from16 v21, v5

    goto :goto_8

    :catchall_2
    move-exception v0

    move-object/from16 v21, v5

    goto :goto_a

    :cond_13
    :goto_8
    move-object/from16 v22, v3

    :goto_9
    move-object/from16 v0, v21

    goto :goto_b

    :catchall_3
    move-exception v0

    .line 1075
    :goto_a
    :try_start_a
    const-string v5, "ProtectEngine"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v3

    const-string/jumbo v3, "soload "

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_9

    .line 1077
    :goto_b
    invoke-static {v14, v10, v0}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    goto :goto_f

    :cond_14
    move-object/from16 v22, v3

    .line 1080
    new-instance v3, Ljava/util/zip/ZipEntry;

    invoke-direct {v3, v10}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 1081
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v5

    if-nez v5, :cond_15

    move/from16 v5, v17

    .line 1082
    invoke-virtual {v3, v5}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    move-object v7, v6

    .line 1083
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 1084
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 1085
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_c

    :cond_15
    move-object v7, v6

    const/16 v5, 0x8

    .line 1087
    invoke-virtual {v3, v5}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 1089
    :goto_c
    invoke-virtual {v12}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count()J

    move-result-wide v5

    invoke-static {v5, v6, v3, v10}, Lcn/mhook/protect/ProtectEngine;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 1090
    invoke-virtual {v14, v3}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 1091
    invoke-virtual {v1, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 1093
    :goto_d
    :try_start_b
    invoke-virtual {v3, v15}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v5, -0x1

    if-eq v0, v5, :cond_16

    const/4 v5, 0x0

    invoke-virtual {v14, v15, v5, v0}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_d

    :cond_16
    const/4 v5, 0x0

    if-eqz v3, :cond_17

    .line 1094
    :try_start_c
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 1095
    :cond_17
    invoke-virtual {v14}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    :goto_e
    move/from16 v17, v5

    move-object v6, v7

    :goto_f
    move-object/from16 v5, v18

    move-object/from16 v7, v19

    move-object/from16 v8, v20

    move-object/from16 v3, v22

    :goto_10
    const/16 v10, 0x2f

    goto/16 :goto_7

    :catchall_4
    move-exception v0

    move-object v2, v0

    if-eqz v3, :cond_18

    .line 1091
    :try_start_d
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_11

    :catchall_5
    move-exception v0

    :try_start_e
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_18
    :goto_11
    throw v2

    :cond_19
    move-object/from16 v18, v5

    move-object/from16 v19, v7

    .line 1097
    const-string v0, "assets/mhook_protect/so.cfg"

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "UTF-8"

    invoke-virtual {v3, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-static {v14, v0, v3}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    if-lez v11, :cond_1a

    .line 1098
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "classes"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v13, v13, 0x1

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ".dex"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0, v4}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 1099
    :cond_1a
    :try_start_f
    invoke-virtual {v14}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    :try_start_10
    invoke-virtual {v12}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    .line 1100
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  SO \u52a0\u58f3\uff1a\u52a0\u5bc6 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u5e93\uff0c\u91cd\u5b9a\u5411 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5904 loadLibrary"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object v18

    :catchall_6
    move-exception v0

    move-object v2, v0

    .line 1045
    :try_start_11
    invoke-virtual {v14}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    goto :goto_12

    :catchall_7
    move-exception v0

    :try_start_12
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_12
    throw v2
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    :catchall_8
    move-exception v0

    move-object v2, v0

    :try_start_13
    invoke-virtual {v12}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    goto :goto_13

    :catchall_9
    move-exception v0

    :try_start_14
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_13
    throw v2
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_a

    :catchall_a
    move-exception v0

    move-object v2, v0

    :try_start_15
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_b

    goto :goto_14

    :catchall_b
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_14
    throw v2

    :catchall_c
    move-exception v0

    move-object v2, v0

    .line 1038
    :try_start_16
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_d

    goto :goto_15

    :catchall_d
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_15
    throw v2

    :catchall_e
    move-exception v0

    move-object v1, v0

    .line 1005
    :try_start_17
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_f

    goto :goto_16

    :catchall_f
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_16
    throw v1

    :catchall_10
    move-exception v0

    move-object v1, v0

    .line 994
    :try_start_18
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->close()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_11

    goto :goto_17

    :catchall_11
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_17
    throw v1
.end method

.method private static vmpApk(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/protect/ProtectConfig;Lcn/mhook/npatch/IProgress;)Ljava/io/File;
    .locals 24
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

    .line 778
    new-instance v5, Ljava/io/File;

    const-string/jumbo v6, "vmp.dex"

    invoke-direct {v5, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 779
    const-string v6, "protect/vmp.dex"

    invoke-static {v0, v6, v5}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 780
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_11

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-nez v6, :cond_0

    goto/16 :goto_17

    .line 784
    :cond_0
    invoke-static {v5}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v5

    .line 786
    new-instance v6, Ljava/io/File;

    const-string v7, "libvmp_arm64.so"

    invoke-direct {v6, v2, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 787
    const-string v7, "protect/vmp/arm64-v8a/libvmp.so"

    invoke-static {v0, v7, v6}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 788
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_1

    invoke-static {v6}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v6

    goto :goto_0

    :cond_1
    move-object v6, v8

    .line 789
    :goto_0
    new-instance v7, Ljava/io/File;

    const-string v9, "libvmp_x86_64.so"

    invoke-direct {v7, v2, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 790
    const-string v9, "protect/vmp/x86_64/libvmp.so"

    invoke-static {v0, v9, v7}, Lcn/mhook/protect/ProtectEngine;->releaseAsset(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    .line 791
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {v7}, Lcn/mhook/protect/ProtectEngine;->readFile(Ljava/io/File;)[B

    move-result-object v8

    .line 793
    :cond_2
    iget-object v0, v3, Lcn/mhook/protect/ProtectConfig;->choices:Ljava/util/LinkedHashMap;

    const-string v7, "obfScope"

    invoke-virtual {v0, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string/jumbo v7, "\u5168\u90e8"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    .line 794
    iget-object v0, v3, Lcn/mhook/protect/ProtectConfig;->texts:Ljava/util/LinkedHashMap;

    const-string v7, "obfInclude"

    invoke-virtual {v0, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Ljava/lang/String;

    .line 795
    iget-object v0, v3, Lcn/mhook/protect/ProtectConfig;->texts:Ljava/util/LinkedHashMap;

    const-string v7, "exclude"

    invoke-virtual {v0, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/lang/String;

    .line 796
    new-instance v7, Ljava/io/File;

    const-string v0, "protect_vmp.apk"

    invoke-direct {v7, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 798
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 799
    :try_start_0
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v0

    const/4 v9, 0x1

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v13

    if-eqz v13, :cond_4

    .line 800
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/zip/ZipEntry;

    invoke-virtual {v13}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_12

    if-le v13, v9, :cond_3

    move v9, v13

    goto :goto_1

    .line 803
    :cond_4
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V

    .line 805
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 806
    :try_start_1
    new-instance v13, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v13, v0}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_10

    .line 807
    :try_start_2
    new-instance v14, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v14, v13}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_e

    const/high16 v0, 0x10000

    const/16 p0, 0x1

    .line 808
    :try_start_3
    new-array v15, v0, [B

    .line 809
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v16

    const/16 p2, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-interface/range {v16 .. v16}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 810
    invoke-interface/range {v16 .. v16}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    move-object/from16 v17, v7

    .line 811
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v7

    move/from16 v18, v9

    .line 812
    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    move/from16 v19, v10

    .line 813
    const-string v10, "meta-inf/"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_b

    if-eqz v10, :cond_6

    :try_start_4
    const-string v10, ".sf"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5

    const-string v10, ".rsa"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5

    const-string v10, ".dsa"

    .line 814
    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5

    const-string v10, ".ec"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v9, :cond_6

    :cond_5
    move/from16 v10, p2

    move/from16 v20, v1

    move-object/from16 v23, v11

    move-object v1, v14

    move/from16 v22, v19

    move/from16 v19, v18

    move-object/from16 v18, v13

    goto/16 :goto_c

    :catchall_0
    move-exception v0

    move-object v3, v0

    move-object/from16 v18, v13

    move-object v1, v14

    goto/16 :goto_11

    .line 817
    :cond_6
    :try_start_5
    invoke-static {v7}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v9

    if-lez v9, :cond_8

    .line 818
    invoke-static {v2, v0}, Lcn/mhook/protect/ProtectEngine;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object v9
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_b

    move-object v10, v14

    .line 820
    :try_start_6
    filled-new-array/range {p2 .. p2}, [I

    move-result-object v14

    .line 821
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    move-object/from16 v20, v9

    :try_start_7
    const-string v9, "b"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v7}, Lcn/mhook/protect/ProtectEngine;->dexClassIndex(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    move-object/from16 v9, v20

    move/from16 v20, v1

    move-object v1, v10

    move/from16 v10, v19

    move/from16 v19, v18

    move-object/from16 v18, v13

    move-object v13, v0

    .line 822
    :try_start_8
    invoke-static/range {v9 .. v14}, Lcn/mhook/protect/DexVmp;->rewriteDex([BZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;[I)Lcn/mhook/protect/DexVmp$Result;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 823
    iget v14, v0, Lcn/mhook/protect/DexVmp$Result;->count:I

    if-lez v14, :cond_7

    .line 824
    iget-object v9, v0, Lcn/mhook/protect/DexVmp$Result;->dex:[B
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 825
    :try_start_9
    iget v14, v0, Lcn/mhook/protect/DexVmp$Result;->count:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    add-int v14, v20, v14

    move-object/from16 v21, v9

    const/16 v9, 0x10

    .line 826
    :try_start_a
    new-array v9, v9, [B
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    move/from16 v22, v10

    .line 827
    :try_start_b
    new-instance v10, Ljava/security/SecureRandom;

    invoke-direct {v10}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v10, v9}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 828
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    move-object/from16 v23, v11

    :try_start_c
    const-string v11, "assets/mhook_protect/vmp/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    iget-object v0, v0, Lcn/mhook/protect/DexVmp$Result;->bundle:[B

    invoke-static {v9, v0}, Lcn/mhook/protect/ProtectEngine;->vmpEncrypt([B[B)[B

    move-result-object v0

    invoke-static {v1, v10, v0}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    move-object/from16 v9, v21

    goto :goto_9

    :catchall_1
    move-exception v0

    goto :goto_4

    :catchall_2
    move-exception v0

    goto :goto_3

    :catchall_3
    move-exception v0

    move/from16 v22, v10

    :goto_3
    move-object/from16 v23, v11

    :goto_4
    move-object/from16 v9, v21

    goto :goto_8

    :catchall_4
    move-exception v0

    move-object/from16 v21, v9

    goto :goto_5

    :cond_7
    move/from16 v22, v10

    move-object/from16 v23, v11

    move/from16 v14, v20

    goto :goto_9

    :catchall_5
    move-exception v0

    :goto_5
    move/from16 v22, v10

    move-object/from16 v23, v11

    goto :goto_7

    :catchall_6
    move-exception v0

    move-object/from16 v23, v11

    move/from16 v22, v19

    move-object/from16 v9, v20

    move/from16 v20, v1

    move-object v1, v10

    goto :goto_6

    :catchall_7
    move-exception v0

    move/from16 v20, v1

    move-object v1, v10

    move-object/from16 v23, v11

    move/from16 v22, v19

    :goto_6
    move/from16 v19, v18

    move-object/from16 v18, v13

    :goto_7
    move/from16 v14, v20

    .line 831
    :goto_8
    :try_start_d
    const-string v10, "ProtectEngine"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "vmp "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 833
    :goto_9
    invoke-static {v1, v7, v9}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    move v7, v14

    move-object v14, v1

    move v1, v7

    move-object/from16 v7, v17

    move-object/from16 v13, v18

    move/from16 v9, v19

    goto :goto_d

    :cond_8
    move/from16 v20, v1

    move-object/from16 v23, v11

    move-object v1, v14

    move/from16 v22, v19

    move/from16 v19, v18

    move-object/from16 v18, v13

    .line 836
    new-instance v9, Ljava/util/zip/ZipEntry;

    invoke-direct {v9, v7}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 837
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v10

    if-nez v10, :cond_9

    move/from16 v10, p2

    .line 838
    invoke-virtual {v9, v10}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 839
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 840
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 841
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_a

    :cond_9
    const/16 v10, 0x8

    .line 843
    invoke-virtual {v9, v10}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 845
    :goto_a
    invoke-virtual/range {v18 .. v18}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count()J

    move-result-wide v10

    invoke-static {v10, v11, v9, v7}, Lcn/mhook/protect/ProtectEngine;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 846
    invoke-virtual {v1, v9}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 847
    invoke-virtual {v2, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v7
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    .line 849
    :goto_b
    :try_start_e
    invoke-virtual {v7, v15}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v9, -0x1

    if-eq v0, v9, :cond_a

    const/4 v10, 0x0

    invoke-virtual {v1, v15, v10, v0}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    goto :goto_b

    :cond_a
    const/4 v10, 0x0

    if-eqz v7, :cond_b

    .line 850
    :try_start_f
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    .line 851
    :cond_b
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    :goto_c
    move-object v14, v1

    move/from16 p2, v10

    move-object/from16 v7, v17

    move-object/from16 v13, v18

    move/from16 v9, v19

    move/from16 v1, v20

    :goto_d
    move/from16 v10, v22

    move-object/from16 v11, v23

    goto/16 :goto_2

    :catchall_8
    move-exception v0

    move-object v3, v0

    if-eqz v7, :cond_c

    .line 847
    :try_start_10
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    goto :goto_e

    :catchall_9
    move-exception v0

    :try_start_11
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_e
    throw v3

    :cond_d
    move/from16 v20, v1

    move-object/from16 v17, v7

    move/from16 v19, v9

    move-object/from16 v18, v13

    move-object v1, v14

    if-lez v20, :cond_f

    .line 854
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "classes"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v9, v19, 0x1

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ".dex"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v5}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    if-eqz v6, :cond_e

    .line 855
    const-string v0, "lib/arm64-v8a/libvmp.so"

    invoke-static {v1, v0, v6}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V

    :cond_e
    if-eqz v8, :cond_f

    .line 856
    const-string v0, "abi64"

    invoke-virtual {v3, v0}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "lib/x86_64/libvmp.so"

    invoke-static {v1, v0, v8}, Lcn/mhook/protect/ProtectEngine;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_a

    goto :goto_f

    :catchall_a
    move-exception v0

    goto :goto_10

    .line 858
    :cond_f
    :goto_f
    :try_start_12
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_d

    :try_start_13
    invoke-virtual/range {v18 .. v18}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_10

    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V

    if-nez v20, :cond_10

    .line 860
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->delete()Z

    .line 861
    const-string v0, "  vmp\uff1a\u65e0\u53ef\u865a\u62df\u5316\u65b9\u6cd5\uff0c\u8df3\u8fc7"

    invoke-interface {v4, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object p1

    .line 864
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  vmp\uff1a\u865a\u62df\u5316 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v14, v20

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u65b9\u6cd5\uff0c\u6ce8\u5165 libvmp.so"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object v17

    :catchall_b
    move-exception v0

    move-object/from16 v18, v13

    move-object v1, v14

    :goto_10
    move-object v3, v0

    .line 805
    :goto_11
    :try_start_14
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_c

    goto :goto_12

    :catchall_c
    move-exception v0

    :try_start_15
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_12
    throw v3
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_d

    :catchall_d
    move-exception v0

    goto :goto_13

    :catchall_e
    move-exception v0

    move-object/from16 v18, v13

    :goto_13
    move-object v1, v0

    :try_start_16
    invoke-virtual/range {v18 .. v18}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_f

    goto :goto_14

    :catchall_f
    move-exception v0

    :try_start_17
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_14
    throw v1
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_10

    :catchall_10
    move-exception v0

    move-object v1, v0

    :try_start_18
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_11

    goto :goto_15

    :catchall_11
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_15
    throw v1

    :catchall_12
    move-exception v0

    move-object v1, v0

    .line 798
    :try_start_19
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_13

    goto :goto_16

    :catchall_13
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_16
    throw v1

    .line 781
    :cond_11
    :goto_17
    const-string v0, "  vmp\uff1avmp.dex \u7f3a\u5931\uff0c\u8df3\u8fc7"

    invoke-interface {v4, v0}, Lcn/mhook/npatch/IProgress;->log(Ljava/lang/String;)V

    return-object p1
.end method

.method static vmpEncrypt([B[B)[B
    .locals 13

    const/16 v0, 0x10

    const/4 v1, 0x0

    .line 579
    :try_start_0
    invoke-static {p0}, Lcn/mhook/protect/ProtectEngine;->deriveDptKey([B)[B

    move-result-object v2

    .line 580
    array-length v3, p1

    add-int/2addr v3, v0

    new-array v3, v3, [B

    .line 581
    invoke-static {p0, v1, v3, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 582
    const-string v4, "SHA-256"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    move v5, v1

    move v6, v5

    .line 584
    :goto_0
    array-length v7, p1

    if-ge v5, v7, :cond_1

    .line 585
    invoke-virtual {v4}, Ljava/security/MessageDigest;->reset()V

    .line 586
    invoke-virtual {v4, v2}, Ljava/security/MessageDigest;->update([B)V

    int-to-byte v7, v6

    shr-int/lit8 v8, v6, 0x8

    int-to-byte v8, v8

    shr-int/lit8 v9, v6, 0x10

    int-to-byte v9, v9

    shr-int/lit8 v10, v6, 0x18

    int-to-byte v10, v10

    const/4 v11, 0x4

    .line 587
    new-array v11, v11, [B

    aput-byte v7, v11, v1

    const/4 v7, 0x1

    aput-byte v8, v11, v7

    const/4 v7, 0x2

    aput-byte v9, v11, v7

    const/4 v7, 0x3

    aput-byte v10, v11, v7

    invoke-virtual {v4, v11}, Ljava/security/MessageDigest;->update([B)V

    .line 588
    invoke-virtual {v4}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v7

    .line 589
    array-length v8, p1

    sub-int/2addr v8, v5

    const/16 v9, 0x20

    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    move v9, v1

    :goto_1
    if-ge v9, v8, :cond_0

    add-int/lit8 v10, v5, 0x10

    add-int/2addr v10, v9

    add-int v11, v5, v9

    .line 590
    aget-byte v11, p1, v11

    aget-byte v12, v7, v9

    xor-int/2addr v11, v12

    int-to-byte v11, v11

    aput-byte v11, v3, v10
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_0
    add-int/2addr v5, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    return-object v3

    .line 596
    :catch_0
    array-length v2, p1

    add-int/2addr v2, v0

    new-array v2, v2, [B

    .line 597
    invoke-static {p0, v1, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 598
    array-length p0, p1

    invoke-static {p1, v1, v2, v0, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

.method private static writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 522
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x8

    .line 523
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 524
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 525
    invoke-virtual {p0, p2}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 526
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    return-void
.end method
