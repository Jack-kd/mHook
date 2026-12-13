.class public Lcn/mhook/npatch/NativeCheckPatch;
.super Ljava/lang/Object;
.source "NativeCheckPatch.java"


# static fields
.field private static final PATCH:[B

.field private static final SYM_MARKERS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x8

    .line 23
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcn/mhook/npatch/NativeCheckPatch;->PATCH:[B

    const/4 v0, 0x5

    .line 27
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "same"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string/jumbo v2, "signcheck"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "genuine"

    aput-object v2, v0, v1

    const-string v1, "isgenuine"

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const/4 v1, 0x4

    const-string v2, "check"

    aput-object v2, v0, v1

    sput-object v0, Lcn/mhook/npatch/NativeCheckPatch;->SYM_MARKERS:[Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        -0x80t
        0x52t
        -0x40t
        0x3t
        0x5ft
        -0x2at
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static le16([BI)I
    .locals 1

    .line 174
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static le32([BI)I
    .locals 2

    add-int/lit8 v0, p1, 0x4

    .line 178
    array-length v1, p0

    if-le v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 179
    :cond_0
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

.method private static looksLikeCheckFunc(Ljava/lang/String;)Z
    .locals 5

    .line 155
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 157
    const-string v0, "jni"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 158
    :cond_0
    sget-object v0, Lcn/mhook/npatch/NativeCheckPatch;->SYM_MARKERS:[Ljava/lang/String;

    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 159
    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public static patchApk(Ljava/io/File;Ljava/io/File;)I
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 36
    :try_start_0
    new-instance p0, Ljava/util/zip/ZipOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    const/high16 p1, 0x10000

    .line 37
    :try_start_1
    new-array p1, p1, [B

    .line 38
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_a

    .line 39
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/zip/ZipEntry;

    .line 40
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    .line 41
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 43
    const-string v7, "lib/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    const/4 v8, -0x1

    const/4 v9, 0x0

    if-eqz v7, :cond_3

    const-string v7, ".so"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 44
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 45
    invoke-virtual {v0, v4}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 47
    :goto_1
    :try_start_2
    invoke-virtual {v7, p1}, Ljava/io/InputStream;->read([B)I

    move-result v10

    if-eq v10, v8, :cond_0

    invoke-virtual {v6, p1, v2, v10}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :cond_0
    if-eqz v7, :cond_1

    .line 48
    :try_start_3
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    .line 50
    :cond_1
    :try_start_4
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    .line 51
    invoke-static {v6}, Lcn/mhook/npatch/NativeCheckPatch;->patchSo([B)I

    move-result v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-lez v7, :cond_3

    add-int/2addr v3, v7

    move-object v9, v6

    goto :goto_3

    :catchall_0
    move-exception p1

    if-eqz v7, :cond_2

    .line 45
    :try_start_5
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p1

    .line 60
    :catchall_2
    :cond_3
    :goto_3
    new-instance v6, Ljava/util/zip/ZipEntry;

    invoke-direct {v6, v5}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    const/16 v5, 0x8

    if-eqz v9, :cond_4

    .line 62
    invoke-virtual {v6, v5}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    goto :goto_4

    .line 63
    :cond_4
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v7

    if-nez v7, :cond_5

    .line 64
    invoke-virtual {v6, v2}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 65
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v10

    invoke-virtual {v6, v10, v11}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 66
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v10

    invoke-virtual {v6, v10, v11}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 67
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v10

    invoke-virtual {v6, v10, v11}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_4

    .line 69
    :cond_5
    invoke-virtual {v6, v5}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 71
    :goto_4
    invoke-virtual {p0, v6}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    if-eqz v9, :cond_6

    .line 73
    invoke-virtual {p0, v9}, Ljava/util/zip/ZipOutputStream;->write([B)V

    goto :goto_6

    .line 75
    :cond_6
    invoke-virtual {v0, v4}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 77
    :goto_5
    :try_start_7
    invoke-virtual {v4, p1}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-eq v5, v8, :cond_7

    invoke-virtual {p0, p1, v2, v5}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_5

    :cond_7
    if-eqz v4, :cond_8

    .line 78
    :try_start_8
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 80
    :cond_8
    :goto_6
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto/16 :goto_0

    :catchall_3
    move-exception p1

    if-eqz v4, :cond_9

    .line 75
    :try_start_9
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_7

    :catchall_4
    move-exception v1

    :try_start_a
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_7
    throw p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 82
    :cond_a
    :try_start_b
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    return v3

    :catchall_5
    move-exception p1

    .line 35
    :try_start_c
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_8

    :catchall_6
    move-exception p0

    :try_start_d
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8
    throw p1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    :catchall_7
    move-exception p0

    :try_start_e
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    goto :goto_9

    :catchall_8
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw p0
.end method

.method static patchSo([B)I
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 89
    array-length v1, v0

    const/4 v2, 0x0

    const/16 v3, 0x40

    if-ge v1, v3, :cond_0

    return v2

    .line 91
    :cond_0
    aget-byte v1, v0, v2

    const/16 v4, 0x7f

    if-ne v1, v4, :cond_16

    const/4 v1, 0x1

    aget-byte v4, v0, v1

    const/16 v5, 0x45

    if-ne v4, v5, :cond_16

    const/4 v4, 0x2

    aget-byte v5, v0, v4

    const/16 v6, 0x4c

    if-ne v5, v6, :cond_16

    const/4 v5, 0x3

    aget-byte v6, v0, v5

    const/16 v7, 0x46

    if-eq v6, v7, :cond_1

    goto/16 :goto_9

    :cond_1
    const/4 v6, 0x4

    .line 92
    aget-byte v6, v0, v6

    if-eq v6, v4, :cond_2

    return v2

    :cond_2
    const/16 v6, 0x28

    .line 93
    invoke-static {v0, v6}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v6

    const/16 v7, 0x2c

    invoke-static {v0, v7}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v7

    const/16 v8, 0x20

    shl-int/2addr v7, v8

    or-int/2addr v6, v7

    const/16 v7, 0x3a

    .line 94
    invoke-static {v0, v7}, Lcn/mhook/npatch/NativeCheckPatch;->le16([BI)I

    move-result v7

    const/16 v9, 0x3c

    .line 95
    invoke-static {v0, v9}, Lcn/mhook/npatch/NativeCheckPatch;->le16([BI)I

    move-result v9

    const/16 v10, 0x3e

    .line 96
    invoke-static {v0, v10}, Lcn/mhook/npatch/NativeCheckPatch;->le16([BI)I

    move-result v10

    if-lez v6, :cond_15

    if-lt v7, v3, :cond_15

    if-lez v9, :cond_15

    if-lt v10, v9, :cond_3

    goto/16 :goto_8

    .line 100
    :cond_3
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move v12, v2

    move v14, v12

    const/4 v13, -0x1

    :goto_0
    if-ge v12, v9, :cond_6

    mul-int v15, v12, v7

    add-int/2addr v15, v6

    move/from16 v16, v1

    add-int/lit8 v1, v15, 0x40

    move/from16 v17, v4

    .line 103
    array-length v4, v0

    if-le v1, v4, :cond_4

    goto :goto_1

    :cond_4
    add-int/lit8 v1, v15, 0x4

    .line 104
    invoke-static {v0, v1}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v1

    add-int/lit8 v4, v15, 0x18

    .line 105
    invoke-static {v0, v4}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v4

    move/from16 v18, v8

    add-int/lit8 v8, v15, 0x1c

    invoke-static {v0, v8}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v8

    shl-int/lit8 v8, v8, 0x20

    or-int/2addr v4, v8

    add-int/lit8 v8, v15, 0x20

    .line 106
    invoke-static {v0, v8}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v8

    add-int/lit8 v11, v15, 0x24

    invoke-static {v0, v11}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v11

    shl-int/lit8 v11, v11, 0x20

    or-int/2addr v8, v11

    add-int/lit8 v11, v15, 0x38

    .line 107
    invoke-static {v0, v11}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v11

    move/from16 v19, v2

    add-int/lit8 v2, v15, 0x3c

    invoke-static {v0, v2}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v2

    shl-int/lit8 v2, v2, 0x20

    or-int/2addr v2, v11

    add-int/lit8 v15, v15, 0x28

    .line 108
    invoke-static {v0, v15}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v11

    .line 109
    filled-new-array {v1, v4, v8, v2, v11}, [I

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-ne v12, v10, :cond_5

    move v13, v4

    move v14, v8

    :cond_5
    add-int/lit8 v12, v12, 0x1

    move/from16 v1, v16

    move/from16 v4, v17

    move/from16 v8, v18

    move/from16 v2, v19

    goto :goto_0

    :cond_6
    move/from16 v16, v1

    move/from16 v17, v4

    :goto_1
    move/from16 v19, v2

    move/from16 v18, v8

    if-gez v13, :cond_7

    return v19

    :cond_7
    move/from16 v2, v19

    const/4 v1, -0x1

    const/4 v11, -0x1

    .line 116
    :goto_2
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_a

    .line 117
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 118
    aget v4, v4, v19

    const/16 v8, 0xb

    if-ne v4, v8, :cond_8

    mul-int v4, v2, v7

    add-int/2addr v4, v6

    .line 120
    invoke-static {v0, v4}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v4

    add-int/2addr v4, v13

    add-int v8, v13, v14

    .line 121
    invoke-static {v0, v4, v8}, Lcn/mhook/npatch/NativeCheckPatch;->readCString([BII)Ljava/lang/String;

    move-result-object v4

    .line 122
    const-string v8, ".dynsym"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    move v11, v2

    goto :goto_3

    :cond_8
    if-ne v4, v5, :cond_9

    mul-int v4, v2, v7

    add-int/2addr v4, v6

    .line 124
    invoke-static {v0, v4}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v4

    add-int/2addr v4, v13

    add-int v8, v13, v14

    .line 125
    invoke-static {v0, v4, v8}, Lcn/mhook/npatch/NativeCheckPatch;->readCString([BII)Ljava/lang/String;

    move-result-object v4

    .line 126
    const-string v8, ".dynstr"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    move v1, v2

    :cond_9
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_a
    if-ltz v11, :cond_14

    if-gez v1, :cond_b

    goto/16 :goto_7

    .line 130
    :cond_b
    invoke-interface {v3, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 131
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 132
    aget v3, v2, v16

    aget v4, v2, v17

    aget v2, v2, v5

    .line 133
    aget v5, v1, v16

    aget v1, v1, v17

    const/16 v6, 0x18

    if-ge v2, v6, :cond_c

    move v2, v6

    .line 135
    :cond_c
    div-int/2addr v4, v2

    move/from16 v6, v19

    move v7, v6

    :goto_4
    if-ge v6, v4, :cond_13

    mul-int v8, v6, v2

    add-int/2addr v8, v3

    add-int/lit8 v9, v8, 0x18

    .line 138
    array-length v10, v0

    if-le v9, v10, :cond_d

    goto :goto_6

    .line 139
    :cond_d
    invoke-static {v0, v8}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v9

    add-int/lit8 v10, v8, 0x8

    .line 140
    invoke-static {v0, v10}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v10

    int-to-long v10, v10

    add-int/lit8 v12, v8, 0xc

    invoke-static {v0, v12}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    move-result v12

    int-to-long v12, v12

    shl-long v12, v12, v18

    or-long/2addr v10, v12

    add-int/lit8 v12, v8, 0x10

    .line 141
    invoke-static {v0, v12}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    add-int/lit8 v8, v8, 0x14

    invoke-static {v0, v8}, Lcn/mhook/npatch/NativeCheckPatch;->le32([BI)I

    if-lez v9, :cond_12

    if-lt v9, v1, :cond_e

    goto :goto_5

    :cond_e
    const-wide/16 v12, 0x0

    cmp-long v8, v10, v12

    if-lez v8, :cond_12

    .line 143
    sget-object v8, Lcn/mhook/npatch/NativeCheckPatch;->PATCH:[B

    array-length v12, v8

    int-to-long v12, v12

    add-long/2addr v12, v10

    array-length v14, v0

    int-to-long v14, v14

    cmp-long v12, v12, v14

    if-lez v12, :cond_f

    goto :goto_5

    :cond_f
    add-int/2addr v9, v5

    add-int v12, v5, v1

    .line 144
    invoke-static {v0, v9, v12}, Lcn/mhook/npatch/NativeCheckPatch;->readCString([BII)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_12

    .line 145
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_10

    goto :goto_5

    .line 146
    :cond_10
    invoke-static {v9}, Lcn/mhook/npatch/NativeCheckPatch;->looksLikeCheckFunc(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_11

    goto :goto_5

    :cond_11
    long-to-int v9, v10

    .line 148
    array-length v10, v8

    move/from16 v11, v19

    invoke-static {v8, v11, v0, v9, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v7, v7, 0x1

    :cond_12
    :goto_5
    add-int/lit8 v6, v6, 0x1

    const/16 v19, 0x0

    goto :goto_4

    :cond_13
    :goto_6
    return v7

    :cond_14
    const/16 v19, 0x0

    :goto_7
    return v19

    :cond_15
    :goto_8
    move/from16 v19, v2

    return v19

    :cond_16
    :goto_9
    move/from16 v19, v2

    return v19
.end method

.method private static readCString([BII)Ljava/lang/String;
    .locals 2

    if-ltz p1, :cond_4

    .line 165
    array-length v0, p0

    if-lt p1, v0, :cond_0

    goto :goto_2

    :cond_0
    move v0, p1

    :goto_0
    if-ge v0, p2, :cond_1

    .line 167
    array-length v1, p0

    if-ge v0, v1, :cond_1

    aget-byte v1, p0, v0

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    if-le v0, p2, :cond_2

    goto :goto_1

    :cond_2
    move p2, v0

    :goto_1
    if-gt p2, p1, :cond_3

    .line 169
    const-string p0, ""

    return-object p0

    .line 170
    :cond_3
    new-instance v0, Ljava/lang/String;

    sub-int/2addr p2, p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, p1, p2, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v0

    :cond_4
    :goto_2
    const/4 p0, 0x0

    return-object p0
.end method
