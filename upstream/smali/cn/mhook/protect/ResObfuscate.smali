.class public final Lcn/mhook/protect/ResObfuscate;
.super Ljava/lang/Object;
.source "ResObfuscate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/protect/ResObfuscate$Result;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static i32([BI)I
    .locals 2

    .line 120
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

.method private static isResPath(Ljava/lang/String;)Z
    .locals 3

    .line 91
    const-string v0, "res/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x5

    if-ge v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x2f

    .line 92
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p0

    const/4 v0, 0x4

    if-lt p0, v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    return v1
.end method

.method public static process([BLjava/util/Set;)Lcn/mhook/protect/ResObfuscate$Result;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Lcn/mhook/protect/ResObfuscate$Result;"
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    .line 27
    :try_start_0
    array-length v2, v0

    const/16 v3, 0xc

    if-ge v2, v3, :cond_0

    goto/16 :goto_b

    :cond_0
    const/4 v2, 0x0

    .line 28
    invoke-static {v0, v2}, Lcn/mhook/protect/ResObfuscate;->u16([BI)I

    move-result v4

    const/4 v5, 0x2

    if-eq v4, v5, :cond_1

    return-object v1

    .line 30
    :cond_1
    invoke-static {v0, v3}, Lcn/mhook/protect/ResObfuscate;->u16([BI)I

    move-result v4

    const/4 v6, 0x1

    if-eq v4, v6, :cond_2

    return-object v1

    :cond_2
    const/16 v4, 0xe

    .line 31
    invoke-static {v0, v4}, Lcn/mhook/protect/ResObfuscate;->u16([BI)I

    move-result v4

    const/16 v7, 0x14

    .line 32
    invoke-static {v0, v7}, Lcn/mhook/protect/ResObfuscate;->i32([BI)I

    move-result v7

    const/16 v8, 0x1c

    .line 33
    invoke-static {v0, v8}, Lcn/mhook/protect/ResObfuscate;->i32([BI)I

    move-result v8

    const/16 v9, 0x20

    .line 34
    invoke-static {v0, v9}, Lcn/mhook/protect/ResObfuscate;->i32([BI)I

    move-result v9

    and-int/lit16 v8, v8, 0x100

    if-eqz v8, :cond_3

    move v8, v6

    goto :goto_0

    :cond_3
    move v8, v2

    :goto_0
    add-int/2addr v4, v3

    int-to-long v10, v4

    int-to-long v3, v3

    int-to-long v12, v9

    add-long/2addr v3, v12

    int-to-long v12, v7

    const-wide/16 v14, 0x4

    mul-long/2addr v12, v14

    add-long/2addr v12, v10

    .line 38
    array-length v9, v0

    move/from16 v16, v5

    move/from16 v17, v6

    int-to-long v5, v9

    cmp-long v5, v12, v5

    if-lez v5, :cond_4

    return-object v1

    .line 40
    :cond_4
    new-instance v5, Lcn/mhook/protect/ResObfuscate$Result;

    invoke-direct {v5}, Lcn/mhook/protect/ResObfuscate$Result;-><init>()V

    .line 41
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    move v9, v2

    :goto_1
    if-ge v9, v7, :cond_15

    int-to-long v12, v9

    mul-long/2addr v12, v14

    add-long/2addr v12, v10

    long-to-int v12, v12

    .line 43
    invoke-static {v0, v12}, Lcn/mhook/protect/ResObfuscate;->i32([BI)I

    move-result v12

    int-to-long v12, v12

    add-long/2addr v12, v3

    long-to-int v12, v12

    if-ltz v12, :cond_13

    .line 45
    array-length v13, v0

    if-lt v12, v13, :cond_5

    goto/16 :goto_8

    :cond_5
    if-eqz v8, :cond_8

    .line 49
    invoke-static {v0, v12}, Lcn/mhook/protect/ResObfuscate;->uleb([BI)[I

    move-result-object v12

    .line 50
    aget v12, v12, v17

    invoke-static {v0, v12}, Lcn/mhook/protect/ResObfuscate;->uleb([BI)[I

    move-result-object v12

    .line 51
    aget v13, v12, v17

    .line 52
    aget v12, v12, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ltz v13, :cond_7

    if-ltz v12, :cond_7

    move-object/from16 v18, v1

    add-int v1, v13, v12

    .line 53
    :try_start_1
    array-length v14, v0

    if-le v1, v14, :cond_6

    goto/16 :goto_7

    .line 54
    :cond_6
    new-instance v1, Ljava/lang/String;

    sget-object v14, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v13, v12, v14}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    goto :goto_2

    :cond_7
    move-object/from16 v18, v1

    goto/16 :goto_7

    :cond_8
    move-object/from16 v18, v1

    .line 56
    invoke-static {v0, v12}, Lcn/mhook/protect/ResObfuscate;->uleb([BI)[I

    move-result-object v1

    .line 57
    aget v13, v1, v17

    .line 58
    aget v1, v1, v2

    mul-int/lit8 v12, v1, 0x2

    if-ltz v13, :cond_12

    if-ltz v12, :cond_12

    add-int v1, v13, v12

    .line 59
    array-length v14, v0

    if-le v1, v14, :cond_9

    goto/16 :goto_7

    .line 60
    :cond_9
    new-instance v1, Ljava/lang/String;

    sget-object v14, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v13, v12, v14}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 62
    :goto_2
    invoke-static {v1}, Lcn/mhook/protect/ResObfuscate;->isResPath(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_a

    goto/16 :goto_7

    :cond_a
    move-object/from16 v14, p1

    .line 63
    invoke-interface {v14, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_b

    :goto_3
    goto/16 :goto_9

    .line 64
    :cond_b
    invoke-static {v1}, Lcn/mhook/protect/ResObfuscate;->shortName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_14

    .line 65
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_c

    goto :goto_3

    .line 66
    :cond_c
    invoke-interface {v6, v15}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_d

    goto :goto_3

    :cond_d
    if-eqz v8, :cond_f

    .line 69
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v15, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    move-wide/from16 v20, v3

    .line 70
    array-length v3, v2

    if-eq v3, v12, :cond_e

    goto :goto_4

    .line 71
    :cond_e
    array-length v3, v2

    const/4 v4, 0x0

    invoke-static {v2, v4, v0, v13, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_6

    :cond_f
    move-wide/from16 v20, v3

    .line 73
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    if-eq v2, v12, :cond_10

    :goto_4
    const/16 v19, 0x0

    goto :goto_a

    :cond_10
    const/4 v4, 0x0

    .line 74
    :goto_5
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v4, v2, :cond_11

    mul-int/lit8 v2, v4, 0x2

    add-int/2addr v2, v13

    .line 75
    invoke-virtual {v15, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    const/16 v19, 0x0

    .line 76
    aput-byte v19, v0, v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_11
    :goto_6
    const/16 v19, 0x0

    .line 79
    invoke-interface {v6, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 80
    iget-object v2, v5, Lcn/mhook/protect/ResObfuscate$Result;->rename:Ljava/util/Map;

    invoke-interface {v2, v1, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_12
    :goto_7
    move-object/from16 v14, p1

    goto :goto_9

    :cond_13
    :goto_8
    move-object/from16 v14, p1

    move-object/from16 v18, v1

    :cond_14
    :goto_9
    move/from16 v19, v2

    move-wide/from16 v20, v3

    :goto_a
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, v18

    move/from16 v2, v19

    move-wide/from16 v3, v20

    const-wide/16 v14, 0x4

    goto/16 :goto_1

    :cond_15
    move-object/from16 v18, v1

    .line 82
    iget-object v1, v5, Lcn/mhook/protect/ResObfuscate$Result;->rename:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_16

    return-object v18

    .line 83
    :cond_16
    iput-object v0, v5, Lcn/mhook/protect/ResObfuscate$Result;->arsc:[B
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v5

    :catchall_0
    move-object/from16 v18, v1

    :catchall_1
    return-object v18

    :cond_17
    :goto_b
    move-object/from16 v18, v1

    return-object v18
.end method

.method private static shortName(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const/16 v0, 0x2f

    .line 98
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/16 v1, 0x2e

    .line 99
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-le v1, v0, :cond_0

    add-int/lit8 v2, v0, 0x1

    .line 102
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 103
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    add-int/lit8 v1, v0, 0x1

    .line 105
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 106
    const-string v1, ""

    .line 108
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    return-object v4

    :cond_1
    const/4 v3, 0x0

    move v5, v3

    .line 109
    :goto_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_3

    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x7f

    if-le v6, v7, :cond_2

    return-object v4

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 110
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move v5, v3

    .line 111
    :goto_2
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_4

    const/16 v6, 0x61

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 112
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static u16([BI)I
    .locals 1

    .line 116
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static uleb([BI)[I
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 127
    :goto_0
    aget-byte v2, p0, p1

    and-int/lit8 v3, v2, 0x7f

    shl-int/2addr v3, v1

    or-int/2addr v0, v3

    add-int/lit8 p1, p1, 0x1

    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_0

    .line 133
    filled-new-array {v0, p1}, [I

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v1, v1, 0x7

    goto :goto_0
.end method
