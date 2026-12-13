.class public final Lcn/mhook/protect/ElfStrip;
.super Ljava/lang/Object;
.source "ElfStrip.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static needed([B)Ljava/util/List;
    .locals 36
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 54
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz v0, :cond_1c

    .line 56
    :try_start_0
    array-length v2, v0

    const/16 v3, 0x40

    if-ge v2, v3, :cond_0

    goto/16 :goto_11

    :cond_0
    const/4 v2, 0x0

    .line 57
    aget-byte v3, v0, v2

    const/16 v4, 0x7f

    if-ne v3, v4, :cond_1c

    const/4 v3, 0x1

    aget-byte v4, v0, v3

    const/16 v5, 0x45

    if-ne v4, v5, :cond_1c

    const/4 v4, 0x2

    aget-byte v5, v0, v4

    const/16 v6, 0x4c

    if-ne v5, v6, :cond_1c

    const/4 v5, 0x3

    aget-byte v6, v0, v5

    const/16 v7, 0x46

    if-eq v6, v7, :cond_1

    goto/16 :goto_11

    :cond_1
    const/4 v6, 0x4

    .line 58
    aget-byte v7, v0, v6

    if-ne v7, v4, :cond_2

    move v7, v3

    goto :goto_0

    :cond_2
    move v7, v2

    :goto_0
    const-wide v8, 0xffffffffL

    if-eqz v7, :cond_3

    const/16 v10, 0x20

    .line 59
    invoke-static {v0, v10}, Lcn/mhook/protect/ElfStrip;->u64([BI)J

    move-result-wide v10

    goto :goto_1

    :cond_3
    const/16 v10, 0x1c

    invoke-static {v0, v10}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide v10

    and-long/2addr v10, v8

    :goto_1
    if-eqz v7, :cond_4

    const/16 v12, 0x36

    .line 60
    invoke-static {v0, v12}, Lcn/mhook/protect/ElfStrip;->u16([BI)I

    move-result v12

    goto :goto_2

    :cond_4
    const/16 v12, 0x2a

    invoke-static {v0, v12}, Lcn/mhook/protect/ElfStrip;->u16([BI)I

    move-result v12

    :goto_2
    if-eqz v7, :cond_5

    const/16 v13, 0x38

    .line 61
    invoke-static {v0, v13}, Lcn/mhook/protect/ElfStrip;->u16([BI)I

    move-result v13

    goto :goto_3

    :cond_5
    const/16 v13, 0x2c

    invoke-static {v0, v13}, Lcn/mhook/protect/ElfStrip;->u16([BI)I

    move-result v13

    .line 63
    :goto_3
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v15, -0x1

    const-wide/16 v17, 0x0

    move/from16 v19, v2

    move/from16 v24, v3

    move/from16 v25, v4

    move-wide/from16 v20, v15

    move-wide/from16 v22, v17

    :goto_4
    const-wide/16 v3, 0x1

    move/from16 v26, v6

    move/from16 v27, v7

    if-ge v2, v13, :cond_c

    int-to-long v6, v2

    move-wide/from16 v28, v8

    int-to-long v8, v12

    mul-long/2addr v6, v8

    add-long/2addr v6, v10

    long-to-int v6, v6

    if-ltz v6, :cond_d

    add-int/lit8 v7, v6, 0x38

    .line 66
    array-length v8, v0

    if-le v7, v8, :cond_6

    goto :goto_8

    .line 67
    :cond_6
    invoke-static {v0, v6}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide v7

    if-eqz v27, :cond_7

    add-int/lit8 v9, v6, 0x8

    .line 68
    invoke-static {v0, v9}, Lcn/mhook/protect/ElfStrip;->u64([BI)J

    move-result-wide v30

    goto :goto_5

    :cond_7
    add-int/lit8 v9, v6, 0x4

    invoke-static {v0, v9}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide v30

    and-long v30, v30, v28

    :goto_5
    if-eqz v27, :cond_8

    add-int/lit8 v9, v6, 0x10

    .line 69
    invoke-static {v0, v9}, Lcn/mhook/protect/ElfStrip;->u64([BI)J

    move-result-wide v32

    goto :goto_6

    :cond_8
    add-int/lit8 v9, v6, 0x8

    invoke-static {v0, v9}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide v32

    and-long v32, v32, v28

    :goto_6
    if-eqz v27, :cond_9

    add-int/lit8 v6, v6, 0x20

    .line 70
    invoke-static {v0, v6}, Lcn/mhook/protect/ElfStrip;->u64([BI)J

    move-result-wide v34

    goto :goto_7

    :cond_9
    add-int/lit8 v6, v6, 0x10

    invoke-static {v0, v6}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide v34

    and-long v34, v34, v28

    :goto_7
    cmp-long v3, v7, v3

    if-nez v3, :cond_a

    .line 71
    new-array v3, v5, [J

    aput-wide v32, v3, v19

    aput-wide v30, v3, v24

    aput-wide v34, v3, v25

    invoke-interface {v14, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    const-wide/16 v3, 0x2

    cmp-long v3, v7, v3

    if-nez v3, :cond_b

    move-wide/from16 v20, v30

    move-wide/from16 v22, v34

    :cond_b
    add-int/lit8 v2, v2, 0x1

    move/from16 v6, v26

    move/from16 v7, v27

    move-wide/from16 v8, v28

    goto :goto_4

    :cond_c
    move-wide/from16 v28, v8

    :cond_d
    :goto_8
    cmp-long v2, v20, v17

    if-gez v2, :cond_e

    goto/16 :goto_11

    :cond_e
    const/16 v2, 0x8

    if-eqz v27, :cond_f

    const/16 v5, 0x10

    goto :goto_9

    :cond_f
    move v5, v2

    .line 80
    :goto_9
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move-wide/from16 v7, v20

    :goto_a
    int-to-long v9, v5

    add-long/2addr v9, v7

    add-long v11, v20, v22

    cmp-long v11, v9, v11

    if-gtz v11, :cond_15

    .line 81
    array-length v11, v0

    int-to-long v11, v11

    cmp-long v11, v9, v11

    if-gtz v11, :cond_15

    long-to-int v11, v7

    if-eqz v27, :cond_10

    .line 82
    invoke-static {v0, v11}, Lcn/mhook/protect/ElfStrip;->u64([BI)J

    move-result-wide v11

    goto :goto_b

    :cond_10
    invoke-static {v0, v11}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide v11

    and-long v11, v11, v28

    :goto_b
    long-to-int v7, v7

    if-eqz v27, :cond_11

    add-int/2addr v7, v2

    .line 83
    invoke-static {v0, v7}, Lcn/mhook/protect/ElfStrip;->u64([BI)J

    move-result-wide v7

    goto :goto_c

    :cond_11
    add-int/lit8 v7, v7, 0x4

    invoke-static {v0, v7}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide v7

    and-long v7, v7, v28

    :goto_c
    cmp-long v13, v11, v17

    if-nez v13, :cond_12

    goto :goto_e

    :cond_12
    cmp-long v13, v11, v3

    if-nez v13, :cond_13

    .line 85
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_13
    const-wide/16 v30, 0x5

    cmp-long v11, v11, v30

    if-nez v11, :cond_14

    move-wide v15, v7

    :cond_14
    :goto_d
    move-wide v7, v9

    goto :goto_a

    :cond_15
    :goto_e
    cmp-long v2, v15, v17

    if-gez v2, :cond_16

    goto :goto_11

    .line 90
    :cond_16
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_17
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_18

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [J

    .line 91
    aget-wide v7, v5, v19

    cmp-long v9, v15, v7

    if-ltz v9, :cond_17

    aget-wide v9, v5, v25

    invoke-static {v9, v10, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    add-long/2addr v7, v9

    cmp-long v7, v15, v7

    if-gez v7, :cond_17

    .line 92
    aget-wide v2, v5, v24

    aget-wide v4, v5, v19

    sub-long/2addr v15, v4

    add-long/2addr v15, v2

    .line 96
    :cond_18
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_19
    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    add-long/2addr v3, v15

    long-to-int v3, v3

    if-ltz v3, :cond_19

    .line 98
    array-length v4, v0

    if-lt v3, v4, :cond_1a

    goto :goto_f

    :cond_1a
    move v4, v3

    .line 100
    :goto_10
    array-length v5, v0

    if-ge v4, v5, :cond_1b

    aget-byte v5, v0, v4

    if-eqz v5, :cond_1b

    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    .line 101
    :cond_1b
    new-instance v5, Ljava/lang/String;

    sub-int/2addr v4, v3

    const-string v6, "UTF-8"

    invoke-direct {v5, v0, v3, v4, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_f

    :catchall_0
    :cond_1c
    :goto_11
    return-object v1
.end method

.method private static put16([BII)V
    .locals 1

    int-to-byte v0, p2

    .line 121
    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    .line 122
    aput-byte p2, p0, p1

    return-void
.end method

.method private static put32([BIJ)V
    .locals 3

    long-to-int v0, p2

    int-to-byte v0, v0

    .line 126
    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    const/16 v1, 0x8

    shr-long v1, p2, v1

    long-to-int v1, v1

    int-to-byte v1, v1

    .line 127
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    const/16 v1, 0x10

    shr-long v1, p2, v1

    long-to-int v1, v1

    int-to-byte v1, v1

    .line 128
    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    const/16 v0, 0x18

    shr-long/2addr p2, v0

    long-to-int p2, p2

    int-to-byte p2, p2

    .line 129
    aput-byte p2, p0, p1

    return-void
.end method

.method private static put64([BIJ)V
    .locals 4

    const-wide v0, 0xffffffffL

    and-long v2, p2, v0

    .line 133
    invoke-static {p0, p1, v2, v3}, Lcn/mhook/protect/ElfStrip;->put32([BIJ)V

    add-int/lit8 p1, p1, 0x4

    const/16 v2, 0x20

    ushr-long/2addr p2, v2

    and-long/2addr p2, v0

    .line 134
    invoke-static {p0, p1, p2, p3}, Lcn/mhook/protect/ElfStrip;->put32([BIJ)V

    return-void
.end method

.method public static strip([B)[B
    .locals 22

    move-object/from16 v0, p0

    if-eqz v0, :cond_10

    .line 14
    :try_start_0
    array-length v1, v0

    const/16 v2, 0x40

    if-ge v1, v2, :cond_0

    goto/16 :goto_9

    :cond_0
    const/4 v1, 0x0

    .line 15
    aget-byte v2, v0, v1

    const/16 v3, 0x7f

    if-ne v2, v3, :cond_10

    const/4 v2, 0x1

    aget-byte v3, v0, v2

    const/16 v4, 0x45

    if-ne v3, v4, :cond_10

    const/4 v3, 0x2

    aget-byte v4, v0, v3

    const/16 v5, 0x4c

    if-ne v4, v5, :cond_10

    const/4 v4, 0x3

    aget-byte v4, v0, v4

    const/16 v5, 0x46

    if-eq v4, v5, :cond_1

    goto/16 :goto_9

    :cond_1
    const/4 v4, 0x4

    .line 16
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    const/4 v5, 0x5

    .line 17
    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    if-eq v5, v2, :cond_2

    goto/16 :goto_9

    :cond_2
    if-ne v4, v3, :cond_3

    goto :goto_0

    :cond_3
    move v2, v1

    :goto_0
    if-eqz v2, :cond_4

    const/16 v3, 0x28

    .line 20
    invoke-static {v0, v3}, Lcn/mhook/protect/ElfStrip;->u64([BI)J

    move-result-wide v3

    goto :goto_1

    :cond_4
    const/16 v3, 0x20

    invoke-static {v0, v3}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide v3

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    :goto_1
    if-eqz v2, :cond_5

    const/16 v5, 0x3a

    .line 21
    invoke-static {v0, v5}, Lcn/mhook/protect/ElfStrip;->u16([BI)I

    move-result v5

    goto :goto_2

    :cond_5
    const/16 v5, 0x2e

    invoke-static {v0, v5}, Lcn/mhook/protect/ElfStrip;->u16([BI)I

    move-result v5

    :goto_2
    if-eqz v2, :cond_6

    const/16 v6, 0x3c

    .line 22
    invoke-static {v0, v6}, Lcn/mhook/protect/ElfStrip;->u16([BI)I

    move-result v6

    goto :goto_3

    :cond_6
    const/16 v6, 0x30

    invoke-static {v0, v6}, Lcn/mhook/protect/ElfStrip;->u16([BI)I

    move-result v6

    :goto_3
    if-eqz v2, :cond_7

    const/16 v7, 0x3e

    .line 23
    invoke-static {v0, v7}, Lcn/mhook/protect/ElfStrip;->u16([BI)I

    move-result v7

    goto :goto_4

    :cond_7
    const/16 v7, 0x32

    invoke-static {v0, v7}, Lcn/mhook/protect/ElfStrip;->u16([BI)I

    move-result v7

    :goto_4
    const-wide/16 v8, 0x0

    cmp-long v10, v3, v8

    if-lez v10, :cond_10

    if-lez v6, :cond_10

    if-gtz v5, :cond_8

    goto/16 :goto_9

    :cond_8
    move v10, v1

    :goto_5
    if-ge v10, v6, :cond_10

    int-to-long v11, v10

    int-to-long v13, v5

    mul-long/2addr v11, v13

    add-long/2addr v11, v3

    add-long/2addr v13, v11

    .line 27
    array-length v15, v0

    move/from16 v16, v1

    move/from16 v17, v2

    int-to-long v1, v15

    cmp-long v1, v13, v1

    if-lez v1, :cond_9

    goto/16 :goto_9

    :cond_9
    if-eqz v17, :cond_a

    long-to-int v1, v11

    add-int/lit8 v2, v1, 0x4

    .line 30
    invoke-static {v0, v2}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide v11

    add-int/lit8 v2, v1, 0x8

    .line 31
    invoke-static {v0, v2}, Lcn/mhook/protect/ElfStrip;->u64([BI)J

    move-result-wide v13

    add-int/lit8 v2, v1, 0x18

    .line 32
    invoke-static {v0, v2}, Lcn/mhook/protect/ElfStrip;->u64([BI)J

    move-result-wide v18

    add-int/lit8 v1, v1, 0x20

    .line 33
    invoke-static {v0, v1}, Lcn/mhook/protect/ElfStrip;->u64([BI)J

    move-result-wide v1

    goto :goto_6

    :cond_a
    long-to-int v1, v11

    add-int/lit8 v2, v1, 0x4

    .line 35
    invoke-static {v0, v2}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide v11

    add-int/lit8 v2, v1, 0x8

    .line 36
    invoke-static {v0, v2}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide v13

    add-int/lit8 v2, v1, 0x10

    .line 37
    invoke-static {v0, v2}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide v18

    add-int/lit8 v1, v1, 0x14

    .line 38
    invoke-static {v0, v1}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide v1

    :goto_6
    const-wide/16 v20, 0x2

    and-long v13, v13, v20

    cmp-long v13, v13, v8

    if-eqz v13, :cond_b

    goto :goto_8

    :cond_b
    const-wide/16 v13, 0x8

    cmp-long v11, v11, v13

    if-nez v11, :cond_c

    goto :goto_8

    :cond_c
    if-ne v10, v7, :cond_d

    goto :goto_8

    :cond_d
    cmp-long v11, v1, v8

    if-lez v11, :cond_f

    cmp-long v11, v18, v8

    if-ltz v11, :cond_f

    add-long v1, v18, v1

    .line 43
    array-length v11, v0

    int-to-long v11, v11

    cmp-long v11, v1, v11

    if-lez v11, :cond_e

    goto :goto_8

    :cond_e
    move-wide/from16 v11, v18

    :goto_7
    cmp-long v13, v11, v1

    if-gez v13, :cond_f

    long-to-int v13, v11

    .line 44
    aput-byte v16, v0, v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v13, 0x1

    add-long/2addr v11, v13

    goto :goto_7

    :cond_f
    :goto_8
    add-int/lit8 v10, v10, 0x1

    move/from16 v1, v16

    move/from16 v2, v17

    goto :goto_5

    :catchall_0
    :cond_10
    :goto_9
    return-object v0
.end method

.method private static u16([BI)I
    .locals 1

    .line 109
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32([BI)J
    .locals 7

    .line 113
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static u64([BI)J
    .locals 3

    .line 117
    invoke-static {p0, p1}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide v0

    add-int/lit8 p1, p1, 0x4

    invoke-static {p0, p1}, Lcn/mhook/protect/ElfStrip;->u32([BI)J

    move-result-wide p0

    const/16 v2, 0x20

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
