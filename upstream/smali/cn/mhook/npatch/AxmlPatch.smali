.class public Lcn/mhook/npatch/AxmlPatch;
.super Ljava/lang/Object;
.source "AxmlPatch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/npatch/AxmlPatch$ManifestInfo;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addProvider([BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;[Ljava/lang/String;)[B
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    .line 851
    new-instance v6, Ljava/util/LinkedHashSet;

    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    .line 852
    const-string v7, "provider"

    invoke-virtual {v6, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 853
    const-string v8, "meta-data"

    invoke-virtual {v6, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 854
    const-string v9, "http://schemas.android.com/apk/res/android"

    invoke-virtual {v6, v9}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 855
    const-string v10, "name"

    invoke-virtual {v6, v10}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 856
    const-string v11, "authorities"

    invoke-virtual {v6, v11}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 857
    const-string v12, "initOrder"

    invoke-virtual {v6, v12}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 858
    const-string v13, "exported"

    invoke-virtual {v6, v13}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 859
    const-string/jumbo v14, "value"

    invoke-virtual {v6, v14}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 860
    invoke-virtual {v6, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 861
    invoke-virtual {v6, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    if-eqz v3, :cond_0

    .line 862
    invoke-virtual {v6, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_0
    if-eqz v4, :cond_2

    const/4 v15, 0x0

    .line 864
    :goto_0
    array-length v3, v4

    if-ge v15, v3, :cond_2

    .line 865
    aget-object v3, v4, v15

    invoke-virtual {v6, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    if-eqz v5, :cond_1

    .line 866
    array-length v3, v5

    if-ge v15, v3, :cond_1

    .line 867
    aget-object v3, v5, v15

    invoke-virtual {v6, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    :cond_2
    const/16 v3, 0x8

    :goto_1
    add-int/lit8 v15, v3, 0x8

    move-object/from16 v16, v6

    .line 874
    array-length v6, v0

    const/4 v5, 0x1

    if-gt v15, v6, :cond_4

    .line 875
    invoke-static {v0, v3}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v6

    add-int/lit8 v15, v3, 0x4

    .line 876
    invoke-static {v0, v15}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v15

    if-ne v6, v5, :cond_3

    goto :goto_2

    :cond_3
    add-int/2addr v3, v15

    move-object/from16 v5, p6

    move-object/from16 v6, v16

    goto :goto_1

    :cond_4
    const/4 v3, -0x1

    const/4 v15, 0x0

    :goto_2
    if-gez v3, :cond_5

    goto/16 :goto_8

    :cond_5
    add-int/lit8 v6, v3, 0x8

    .line 887
    invoke-static {v0, v6}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v5

    move/from16 v18, v15

    add-int/lit8 v15, v3, 0xc

    .line 888
    invoke-static {v0, v15}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v4

    add-int/lit8 v2, v3, 0x10

    .line 889
    invoke-static {v0, v2}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v1

    move-object/from16 v19, v14

    add-int/lit8 v14, v3, 0x14

    move-object/from16 v20, v13

    .line 890
    invoke-static {v0, v14}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v13

    move-object/from16 v21, v12

    add-int/lit8 v12, v3, 0x18

    .line 891
    invoke-static {v0, v12}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v22

    move-object/from16 v23, v11

    and-int/lit16 v11, v1, 0x100

    if-eqz v11, :cond_6

    const/4 v11, 0x1

    goto :goto_3

    :cond_6
    const/4 v11, 0x0

    .line 893
    :goto_3
    invoke-static {v0, v3, v5, v13, v11}, Lcn/mhook/npatch/AxmlPatch;->readStrings([BIIIZ)[Ljava/lang/String;

    move-result-object v5

    if-lez v4, :cond_7

    add-int v13, v3, v22

    move-object/from16 v22, v5

    add-int v5, v3, v18

    .line 895
    invoke-static {v0, v13, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    goto :goto_4

    :cond_7
    move-object/from16 v22, v5

    const/4 v5, 0x0

    .line 896
    :goto_4
    new-instance v13, Ljava/util/ArrayList;

    move-object/from16 v24, v10

    invoke-static/range {v22 .. v22}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    invoke-direct {v13, v10}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 897
    invoke-virtual/range {v16 .. v16}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_a

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v22, v10

    move-object/from16 v10, v16

    check-cast v10, Ljava/lang/String;

    if-nez v10, :cond_8

    move-object/from16 v10, v22

    goto :goto_5

    :cond_8
    move-object/from16 v25, v8

    move-object/from16 v16, v9

    const/4 v9, 0x0

    .line 899
    new-array v8, v9, [Ljava/lang/String;

    invoke-virtual {v13, v8}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    invoke-static {v8, v10}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    if-gez v8, :cond_9

    .line 900
    invoke-virtual {v13, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    move-object/from16 v9, v16

    move-object/from16 v10, v22

    move-object/from16 v8, v25

    goto :goto_5

    :cond_a
    move-object/from16 v25, v8

    move-object/from16 v16, v9

    const/4 v9, 0x0

    .line 903
    new-array v8, v9, [Ljava/lang/String;

    invoke-virtual {v13, v8}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    .line 904
    array-length v9, v8

    const/4 v10, 0x4

    mul-int/2addr v9, v10

    mul-int/lit8 v13, v4, 0x4

    add-int/2addr v9, v13

    const/16 v10, 0x1c

    add-int/2addr v9, v10

    .line 906
    invoke-static {v8, v5, v11, v4}, Lcn/mhook/npatch/AxmlPatch;->buildPool([Ljava/lang/String;[BZI)[B

    move-result-object v5

    .line 907
    array-length v11, v5

    add-int/2addr v11, v10

    .line 908
    array-length v10, v0

    move/from16 v26, v10

    array-length v10, v5

    add-int/lit8 v27, v18, -0x1c

    sub-int v10, v10, v27

    add-int v10, v26, v10

    move/from16 v26, v13

    new-array v13, v10, [B

    move-object/from16 v27, v7

    const/4 v7, 0x0

    .line 909
    invoke-static {v0, v7, v13, v7, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v7, 0x1

    .line 910
    invoke-static {v13, v3, v7}, Lcn/mhook/npatch/AxmlPatch;->writeU16([BII)V

    add-int/lit8 v7, v3, 0x2

    move/from16 v17, v3

    const/16 v3, 0x1c

    .line 911
    invoke-static {v13, v7, v3}, Lcn/mhook/npatch/AxmlPatch;->writeU16([BII)V

    add-int/lit8 v3, v17, 0x4

    .line 912
    invoke-static {v13, v3, v11}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 913
    array-length v3, v8

    invoke-static {v13, v6, v3}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 914
    invoke-static {v13, v15, v4}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 915
    invoke-static {v13, v2, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 916
    invoke-static {v13, v14, v9}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 917
    array-length v1, v5

    sub-int v1, v1, v26

    add-int/2addr v9, v1

    invoke-static {v13, v12, v9}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    add-int/lit8 v3, v17, 0x1c

    .line 918
    array-length v1, v5

    const/4 v9, 0x0

    invoke-static {v5, v9, v13, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int v3, v17, v18

    add-int v1, v17, v11

    sub-int/2addr v1, v3

    add-int/2addr v1, v3

    .line 921
    array-length v2, v0

    sub-int/2addr v2, v3

    invoke-static {v0, v3, v13, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v1, 0x4

    .line 922
    invoke-static {v13, v1, v10}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    move-object/from16 v1, v27

    .line 924
    invoke-static {v8, v1}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    move-object/from16 v2, v25

    .line 925
    invoke-static {v8, v2}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    move-object/from16 v3, v16

    .line 926
    invoke-static {v8, v3}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    move-object/from16 v4, v24

    .line 927
    invoke-static {v8, v4}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    move-object/from16 v5, v23

    .line 928
    invoke-static {v8, v5}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    move-object/from16 v6, v21

    .line 929
    invoke-static {v8, v6}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    move-object/from16 v7, v20

    .line 930
    invoke-static {v8, v7}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    move-object/from16 v9, v19

    .line 931
    invoke-static {v8, v9}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    move-object/from16 v11, p1

    .line 932
    invoke-static {v8, v11}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    move-object/from16 v12, p2

    .line 933
    invoke-static {v8, v12}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    .line 936
    new-instance v14, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v14}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move/from16 v16, v10

    if-eqz p5, :cond_c

    const/4 v15, 0x0

    :goto_6
    move-object/from16 v0, p5

    .line 938
    array-length v10, v0

    if-ge v15, v10, :cond_c

    move-object/from16 v10, p6

    if-eqz p6, :cond_b

    .line 939
    array-length v0, v10

    if-ge v15, v0, :cond_b

    aget-object v0, v10, v15

    goto :goto_7

    :cond_b
    const-string v0, ""

    .line 940
    :goto_7
    aget-object v10, p5, v15

    invoke-static {v8, v10}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 941
    invoke-static {v8, v0}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    move-object/from16 v17, v8

    const/4 v8, 0x3

    .line 942
    filled-new-array {v3, v4, v10, v8, v10}, [I

    move-result-object v10

    filled-new-array {v3, v9, v0, v8, v0}, [I

    move-result-object v0

    filled-new-array {v10, v0}, [[I

    move-result-object v0

    invoke-static {v2, v0}, Lcn/mhook/npatch/AxmlPatch;->startElement(I[[I)[B

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 945
    invoke-static {v2}, Lcn/mhook/npatch/AxmlPatch;->endElement(I)[B

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v8, v17

    goto :goto_6

    :cond_c
    const/4 v8, 0x3

    .line 948
    filled-new-array {v3, v4, v11, v8, v11}, [I

    move-result-object v0

    filled-new-array {v3, v5, v12, v8, v12}, [I

    move-result-object v2

    const/16 v4, 0x64

    const/16 v5, 0x10

    const/4 v8, -0x1

    filled-new-array {v3, v6, v8, v5, v4}, [I

    move-result-object v4

    const/16 v5, 0x12

    move/from16 v6, p4

    .line 952
    filled-new-array {v3, v7, v8, v5, v6}, [I

    move-result-object v3

    filled-new-array {v0, v2, v4, v3}, [[I

    move-result-object v0

    .line 948
    invoke-static {v1, v0}, Lcn/mhook/npatch/AxmlPatch;->startElement(I[[I)[B

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 953
    invoke-static {v1}, Lcn/mhook/npatch/AxmlPatch;->endElement(I)[B

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 954
    invoke-virtual {v14}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 957
    const-string v1, "application"

    invoke-static {v13, v1}, Lcn/mhook/npatch/AxmlPatch;->findElement([BLjava/lang/String;)I

    move-result v1

    if-gez v1, :cond_d

    :goto_8
    return-object p0

    :cond_d
    add-int/lit8 v2, v1, 0x4

    .line 961
    invoke-static {v13, v2}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v2

    add-int/2addr v1, v2

    .line 963
    array-length v2, v0

    add-int v10, v16, v2

    new-array v2, v10, [B

    const/4 v9, 0x0

    .line 964
    invoke-static {v13, v9, v2, v9, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 965
    array-length v3, v0

    invoke-static {v0, v9, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 966
    array-length v0, v0

    add-int/2addr v0, v1

    sub-int v3, v16, v1

    invoke-static {v13, v1, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v1, 0x4

    .line 967
    invoke-static {v2, v1, v10}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    return-object v2
.end method

.method private static attrString([BI[Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 6

    add-int/lit8 v0, p1, 0x18

    .line 348
    invoke-static {p0, v0}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v0

    add-int/lit8 v1, p1, 0x1c

    .line 349
    invoke-static {p0, v1}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v1

    add-int/lit8 p1, p1, 0x10

    add-int/2addr p1, v0

    const/4 v0, 0x0

    :goto_0
    const/4 v2, 0x0

    if-ge v0, v1, :cond_4

    mul-int/lit8 v3, v0, 0x14

    add-int/2addr v3, p1

    add-int/lit8 v4, v3, 0x14

    .line 353
    array-length v5, p0

    if-le v4, v5, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v4, v3, 0x4

    .line 354
    invoke-static {p0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v4

    if-ltz v4, :cond_1

    if-ge v4, p3, :cond_1

    .line 355
    aget-object v4, p2, v4

    goto :goto_1

    :cond_1
    move-object v4, v2

    .line 356
    :goto_1
    invoke-virtual {p4, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 p1, v3, 0x8

    .line 357
    invoke-static {p0, p1}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result p1

    if-ltz p1, :cond_3

    if-ge p1, p3, :cond_3

    .line 358
    aget-object p0, p2, p1

    return-object p0

    :cond_3
    add-int/lit8 p1, v3, 0xf

    .line 359
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    add-int/lit8 v3, v3, 0x10

    .line 360
    invoke-static {p0, v3}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result p0

    const/4 p4, 0x3

    if-ne p1, p4, :cond_4

    if-ltz p0, :cond_4

    if-ge p0, p3, :cond_4

    .line 361
    aget-object p0, p2, p0

    return-object p0

    :cond_4
    :goto_2
    return-object v2
.end method

.method private static buildPool([Ljava/lang/String;[BZI)[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 503
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 504
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 505
    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, p0, v4

    .line 506
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v6

    invoke-static {v0, v6}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    if-eqz p2, :cond_0

    .line 508
    const-string v6, "UTF-8"

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v6

    .line 509
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-static {v1, v5}, Lcn/mhook/npatch/AxmlPatch;->writeUleb(Ljava/io/ByteArrayOutputStream;I)V

    .line 510
    array-length v5, v6

    invoke-static {v1, v5}, Lcn/mhook/npatch/AxmlPatch;->writeUleb(Ljava/io/ByteArrayOutputStream;I)V

    .line 511
    invoke-virtual {v1, v6}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 512
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1

    .line 514
    :cond_0
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    .line 515
    array-length v6, v5

    div-int/lit8 v6, v6, 0x2

    invoke-static {v1, v6}, Lcn/mhook/npatch/AxmlPatch;->writeU16(Ljava/io/ByteArrayOutputStream;I)V

    .line 516
    invoke-virtual {v1, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 517
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 518
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 521
    :cond_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 522
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    move p2, v3

    :goto_2
    if-ge p2, p3, :cond_2

    .line 524
    invoke-static {p0, v3}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 525
    :cond_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    if-eqz p1, :cond_3

    .line 526
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 527
    :cond_3
    :goto_3
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p1

    rem-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_4

    invoke-virtual {p0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_3

    .line 528
    :cond_4
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static endElement(I)[B
    .locals 2

    .line 1004
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x103

    .line 1005
    invoke-static {v0, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU16(Ljava/io/ByteArrayOutputStream;I)V

    const/16 v1, 0x10

    .line 1006
    invoke-static {v0, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU16(Ljava/io/ByteArrayOutputStream;I)V

    const/16 v1, 0x18

    .line 1007
    invoke-static {v0, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    const/4 v1, -0x1

    .line 1008
    invoke-static {v0, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    .line 1009
    invoke-static {v0, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    .line 1010
    invoke-static {v0, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    .line 1011
    invoke-static {v0, p0}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    .line 1012
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static ensureResourceMapEntry([BII)[B
    .locals 13

    const/16 v0, 0x8

    move v1, v0

    :goto_0
    add-int/lit8 v2, v1, 0x8

    .line 767
    array-length v3, p0

    const/16 v4, 0x180

    const/4 v5, 0x4

    const/4 v6, 0x0

    if-gt v2, v3, :cond_2

    .line 768
    invoke-static {p0, v1}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v2

    add-int/lit8 v3, v1, 0x4

    .line 769
    invoke-static {p0, v3}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v3

    if-gtz v3, :cond_0

    goto :goto_2

    :cond_0
    if-ne v2, v4, :cond_1

    add-int/lit8 v2, v3, -0x8

    .line 774
    div-int/2addr v2, v5

    goto :goto_1

    :cond_1
    add-int/2addr v1, v3

    goto :goto_0

    :cond_2
    const/4 v1, -0x1

    move v2, v6

    move v3, v2

    :goto_1
    if-gez v1, :cond_3

    goto :goto_2

    :cond_3
    if-ge p1, v2, :cond_4

    add-int/lit8 v7, v1, 0x8

    mul-int/lit8 v8, p1, 0x4

    add-int/2addr v7, v8

    .line 780
    invoke-static {p0, v7}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v7

    if-ne v7, p2, :cond_4

    :goto_2
    return-object p0

    :cond_4
    add-int/lit8 v7, p1, 0x1

    .line 783
    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    mul-int/lit8 v8, v7, 0x4

    add-int/2addr v8, v0

    sub-int v9, v8, v3

    .line 786
    array-length v10, p0

    add-int/2addr v10, v9

    new-array v9, v10, [B

    .line 787
    invoke-static {p0, v6, v9, v6, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 788
    invoke-static {v9, v1, v4}, Lcn/mhook/npatch/AxmlPatch;->writeU16([BII)V

    add-int/lit8 v4, v1, 0x2

    .line 789
    invoke-static {v9, v4, v0}, Lcn/mhook/npatch/AxmlPatch;->writeU16([BII)V

    add-int/lit8 v0, v1, 0x4

    .line 790
    invoke-static {v9, v0, v8}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    move v0, v6

    :goto_3
    if-ge v0, v7, :cond_7

    if-ge v0, v2, :cond_5

    add-int/lit8 v4, v1, 0x8

    mul-int/lit8 v11, v0, 0x4

    add-int/2addr v4, v11

    .line 792
    invoke-static {p0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v4

    goto :goto_4

    :cond_5
    move v4, v6

    :goto_4
    if-ne v0, p1, :cond_6

    move v4, p2

    :cond_6
    add-int/lit8 v11, v1, 0x8

    mul-int/lit8 v12, v0, 0x4

    add-int/2addr v11, v12

    .line 794
    invoke-static {v9, v11, v4}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_7
    add-int/2addr v3, v1

    add-int/2addr v1, v8

    .line 796
    array-length p1, p0

    sub-int/2addr p1, v3

    invoke-static {p0, v3, v9, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 798
    invoke-static {v9, v5, v10}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    return-object v9
.end method

.method public static findApplicationName([B)Ljava/lang/String;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    array-length v0, p0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-ge v0, v2, :cond_0

    return-object v1

    :cond_0
    move v0, v2

    :goto_0
    add-int/lit8 v3, v0, 0x8

    .line 112
    array-length v4, p0

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-gt v3, v4, :cond_2

    .line 113
    invoke-static {p0, v0}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v3

    add-int/lit8 v4, v0, 0x4

    .line 114
    invoke-static {p0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v4

    if-ne v3, v6, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr v0, v4

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    move v4, v5

    :goto_1
    if-gez v0, :cond_3

    return-object v1

    :cond_3
    add-int/lit8 v3, v0, 0x8

    .line 120
    invoke-static {p0, v3}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v3

    add-int/lit8 v7, v0, 0x10

    .line 121
    invoke-static {p0, v7}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v7

    add-int/lit8 v8, v0, 0x14

    .line 122
    invoke-static {p0, v8}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v8

    and-int/lit16 v7, v7, 0x100

    if-eqz v7, :cond_4

    move v7, v6

    goto :goto_2

    :cond_4
    move v7, v5

    .line 124
    :goto_2
    new-array v9, v3, [Ljava/lang/String;

    move v10, v5

    :goto_3
    if-ge v10, v3, :cond_7

    add-int/lit8 v11, v0, 0x1c

    mul-int/lit8 v12, v10, 0x4

    add-int/2addr v11, v12

    .line 126
    invoke-static {p0, v11}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v11

    add-int v12, v0, v8

    add-int/2addr v12, v11

    if-eqz v7, :cond_6

    .line 129
    invoke-static {p0, v12}, Lcn/mhook/npatch/AxmlPatch;->uleb([BI)[I

    move-result-object v11

    .line 130
    aget v11, v11, v6

    .line 131
    invoke-static {p0, v11}, Lcn/mhook/npatch/AxmlPatch;->uleb([BI)[I

    move-result-object v11

    .line 132
    aget v11, v11, v6

    move v12, v11

    .line 134
    :goto_4
    aget-byte v13, p0, v12

    if-eqz v13, :cond_5

    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    .line 135
    :cond_5
    new-instance v13, Ljava/lang/String;

    sub-int/2addr v12, v11

    const-string v14, "UTF-8"

    invoke-direct {v13, p0, v11, v12, v14}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v13, v9, v10

    goto :goto_5

    .line 137
    :cond_6
    invoke-static {p0, v12}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v11

    add-int/lit8 v12, v12, 0x2

    .line 139
    new-instance v13, Ljava/lang/String;

    mul-int/lit8 v11, v11, 0x2

    const-string v14, "UTF-16LE"

    invoke-direct {v13, p0, v12, v11, v14}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v13, v9, v10

    :goto_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_7
    add-int/2addr v0, v4

    :goto_6
    add-int/lit8 v4, v0, 0x8

    .line 143
    array-length v6, p0

    if-gt v4, v6, :cond_d

    .line 144
    invoke-static {p0, v0}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v4

    add-int/lit8 v6, v0, 0x4

    .line 145
    invoke-static {p0, v6}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v6

    const/16 v7, 0x102

    if-ne v4, v7, :cond_c

    add-int/lit8 v4, v0, 0x14

    .line 147
    invoke-static {p0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v4

    if-ltz v4, :cond_8

    if-ge v4, v3, :cond_8

    .line 148
    aget-object v4, v9, v4

    goto :goto_7

    :cond_8
    move-object v4, v1

    .line 149
    :goto_7
    const-string v7, "application"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    add-int/lit8 v4, v0, 0x18

    .line 150
    invoke-static {p0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v4

    add-int/lit8 v6, v0, 0x1c

    .line 151
    invoke-static {p0, v6}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v6

    add-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v4

    :goto_8
    if-ge v5, v6, :cond_b

    mul-int/lit8 v4, v5, 0x14

    add-int/2addr v4, v0

    add-int/lit8 v7, v4, 0x4

    .line 155
    invoke-static {p0, v7}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v7

    add-int/2addr v4, v2

    .line 156
    invoke-static {p0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v4

    if-ltz v7, :cond_9

    if-ge v7, v3, :cond_9

    .line 157
    aget-object v7, v9, v7

    goto :goto_9

    :cond_9
    move-object v7, v1

    .line 158
    :goto_9
    const-string v8, "name"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    if-ltz v4, :cond_a

    if-ge v4, v3, :cond_a

    .line 159
    aget-object p0, v9, v4

    return-object p0

    :cond_a
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    :cond_b
    return-object v1

    :cond_c
    add-int/2addr v0, v6

    goto :goto_6

    :cond_d
    return-object v1
.end method

.method private static findElement([BLjava/lang/String;)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x10

    .line 533
    invoke-static {p0, v0}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v0

    const/16 v1, 0x18

    .line 534
    invoke-static {p0, v1}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v1

    const/16 v2, 0x1c

    .line 535
    invoke-static {p0, v2}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v2

    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/16 v3, 0x8

    .line 537
    invoke-static {p0, v3, v0, v2, v1}, Lcn/mhook/npatch/AxmlPatch;->readStrings([BIIIZ)[Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xc

    .line 538
    invoke-static {p0, v1}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v1

    add-int/2addr v1, v3

    :goto_1
    add-int/lit8 v2, v1, 0x8

    .line 540
    array-length v3, p0

    if-gt v2, v3, :cond_2

    .line 541
    invoke-static {p0, v1}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v2

    add-int/lit8 v3, v1, 0x4

    .line 542
    invoke-static {p0, v3}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v3

    const/16 v4, 0x102

    if-ne v2, v4, :cond_1

    add-int/lit8 v2, v1, 0x14

    .line 544
    invoke-static {p0, v2}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v2

    if-ltz v2, :cond_1

    .line 545
    array-length v4, v0

    if-ge v2, v4, :cond_1

    aget-object v2, v0, v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    add-int/2addr v1, v3

    goto :goto_1

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method public static findPackageName([B)Ljava/lang/String;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 172
    array-length v0, p0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-ge v0, v2, :cond_0

    return-object v1

    :cond_0
    move v0, v2

    :goto_0
    add-int/lit8 v3, v0, 0x8

    .line 175
    array-length v4, p0

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-gt v3, v4, :cond_2

    .line 176
    invoke-static {p0, v0}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v3

    add-int/lit8 v4, v0, 0x4

    .line 177
    invoke-static {p0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v4

    if-ne v3, v6, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr v0, v4

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    move v4, v5

    :goto_1
    if-gez v0, :cond_3

    return-object v1

    :cond_3
    add-int/lit8 v3, v0, 0x8

    .line 182
    invoke-static {p0, v3}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v3

    add-int/lit8 v7, v0, 0x10

    .line 183
    invoke-static {p0, v7}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v7

    add-int/lit8 v8, v0, 0x14

    .line 184
    invoke-static {p0, v8}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v8

    and-int/lit16 v7, v7, 0x100

    if-eqz v7, :cond_4

    move v7, v6

    goto :goto_2

    :cond_4
    move v7, v5

    .line 186
    :goto_2
    new-array v9, v3, [Ljava/lang/String;

    move v10, v5

    :goto_3
    if-ge v10, v3, :cond_7

    add-int/lit8 v11, v0, 0x1c

    mul-int/lit8 v12, v10, 0x4

    add-int/2addr v11, v12

    .line 188
    invoke-static {p0, v11}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v11

    add-int v12, v0, v8

    add-int/2addr v12, v11

    if-eqz v7, :cond_6

    .line 191
    invoke-static {p0, v12}, Lcn/mhook/npatch/AxmlPatch;->uleb([BI)[I

    move-result-object v11

    .line 192
    aget v11, v11, v6

    .line 193
    invoke-static {p0, v11}, Lcn/mhook/npatch/AxmlPatch;->uleb([BI)[I

    move-result-object v11

    .line 194
    aget v11, v11, v6

    move v12, v11

    .line 196
    :goto_4
    aget-byte v13, p0, v12

    if-eqz v13, :cond_5

    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    .line 197
    :cond_5
    new-instance v13, Ljava/lang/String;

    sub-int/2addr v12, v11

    const-string v14, "UTF-8"

    invoke-direct {v13, p0, v11, v12, v14}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v13, v9, v10

    goto :goto_5

    .line 199
    :cond_6
    invoke-static {p0, v12}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v11

    add-int/lit8 v12, v12, 0x2

    .line 201
    new-instance v13, Ljava/lang/String;

    mul-int/lit8 v11, v11, 0x2

    const-string v14, "UTF-16LE"

    invoke-direct {v13, p0, v12, v11, v14}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v13, v9, v10

    :goto_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_7
    add-int/2addr v0, v4

    :goto_6
    add-int/lit8 v4, v0, 0x8

    .line 206
    array-length v6, p0

    if-gt v4, v6, :cond_c

    .line 207
    invoke-static {p0, v0}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v4

    add-int/lit8 v6, v0, 0x4

    .line 208
    invoke-static {p0, v6}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v6

    const/16 v7, 0x102

    if-ne v4, v7, :cond_b

    add-int/lit8 v4, v0, 0x18

    .line 210
    invoke-static {p0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v4

    add-int/lit8 v6, v0, 0x1c

    .line 211
    invoke-static {p0, v6}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v6

    add-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v4

    :goto_7
    if-ge v5, v6, :cond_a

    mul-int/lit8 v4, v5, 0x14

    add-int/2addr v4, v0

    add-int/lit8 v7, v4, 0x4

    .line 215
    invoke-static {p0, v7}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v7

    add-int/2addr v4, v2

    .line 216
    invoke-static {p0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v4

    if-ltz v7, :cond_8

    if-ge v7, v3, :cond_8

    .line 217
    aget-object v7, v9, v7

    goto :goto_8

    :cond_8
    move-object v7, v1

    .line 218
    :goto_8
    const-string v8, "package"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    if-ltz v4, :cond_9

    if-ge v4, v3, :cond_9

    .line 219
    aget-object p0, v9, v4

    return-object p0

    :cond_9
    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    :cond_a
    return-object v1

    :cond_b
    add-int/2addr v0, v6

    goto :goto_6

    :cond_c
    return-object v1
.end method

.method public static getAttributeById([BLjava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 803
    array-length v0, p0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-ge v0, v2, :cond_0

    return-object v1

    :cond_0
    move v0, v2

    :goto_0
    add-int/lit8 v3, v0, 0x8

    .line 805
    array-length v4, p0

    const/4 v5, 0x1

    if-gt v3, v4, :cond_2

    .line 806
    invoke-static {p0, v0}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v3

    add-int/lit8 v4, v0, 0x4

    .line 807
    invoke-static {p0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v4

    if-ne v3, v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr v0, v4

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    :goto_1
    if-gez v0, :cond_3

    return-object v1

    :cond_3
    add-int/lit8 v3, v0, 0x8

    .line 812
    invoke-static {p0, v3}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v3

    add-int/lit8 v4, v0, 0x10

    .line 813
    invoke-static {p0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v4

    add-int/lit8 v6, v0, 0x14

    .line 814
    invoke-static {p0, v6}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v6

    and-int/lit16 v4, v4, 0x100

    const/4 v7, 0x0

    if-eqz v4, :cond_4

    goto :goto_2

    :cond_4
    move v5, v7

    .line 816
    :goto_2
    invoke-static {p0, v0, v3, v6, v5}, Lcn/mhook/npatch/AxmlPatch;->readStrings([BIIIZ)[Ljava/lang/String;

    move-result-object v0

    .line 817
    invoke-static {p0, p1}, Lcn/mhook/npatch/AxmlPatch;->findElement([BLjava/lang/String;)I

    move-result p1

    if-gez p1, :cond_5

    return-object v1

    :cond_5
    add-int/lit8 v3, p1, 0x1c

    .line 819
    invoke-static {p0, v3}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v3

    add-int/lit8 v4, p1, 0x18

    .line 820
    invoke-static {p0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v4

    add-int/lit8 v5, p1, 0x1a

    .line 821
    invoke-static {p0, v5}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v5

    const/16 v6, 0x14

    const/16 v8, 0x18

    if-ge v5, v6, :cond_6

    move v5, v8

    :cond_6
    add-int/lit8 p1, p1, 0x10

    add-int/2addr p1, v4

    if-lt v5, v8, :cond_7

    move v4, v2

    goto :goto_3

    :cond_7
    const/4 v4, 0x4

    :goto_3
    if-lt v5, v8, :cond_8

    const/16 v2, 0xc

    :cond_8
    :goto_4
    if-ge v7, v3, :cond_c

    mul-int v6, v7, v5

    add-int/2addr v6, p1

    if-lt v5, v8, :cond_9

    .line 830
    invoke-static {p0, v6}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v9

    if-ne v9, p3, :cond_b

    goto :goto_5

    :cond_9
    add-int v9, v6, v4

    .line 832
    invoke-static {p0, v9}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v9

    if-ltz v9, :cond_b

    .line 833
    array-length v10, v0

    if-ge v9, v10, :cond_b

    if-eqz p2, :cond_b

    aget-object v9, v0, v9

    invoke-virtual {p2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b

    :goto_5
    add-int/2addr v6, v2

    .line 836
    invoke-static {p0, v6}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result p0

    if-ltz p0, :cond_a

    .line 837
    array-length p1, v0

    if-ge p0, p1, :cond_a

    aget-object p0, v0, p0

    return-object p0

    :cond_a
    return-object v1

    :cond_b
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_c
    return-object v1
.end method

.method private static indexOf([Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    const/4 v0, -0x1

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 497
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    aget-object v2, p0, v1

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private static inp(Ljava/lang/String;)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 336
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static qualify(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_5

    .line 340
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 341
    :cond_0
    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    if-nez p0, :cond_1

    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/16 v1, 0x2e

    .line 342
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_4

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    :goto_0
    return-object p1

    :cond_5
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static readManifestInfo([B)Lcn/mhook/npatch/AxmlPatch$ManifestInfo;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 242
    new-instance v1, Lcn/mhook/npatch/AxmlPatch$ManifestInfo;

    invoke-direct {v1}, Lcn/mhook/npatch/AxmlPatch$ManifestInfo;-><init>()V

    if-eqz v0, :cond_1b

    .line 243
    array-length v2, v0

    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    goto/16 :goto_f

    :cond_0
    :goto_0
    add-int/lit8 v2, v3, 0x8

    .line 246
    array-length v4, v0

    const/4 v5, 0x1

    if-gt v2, v4, :cond_3

    .line 247
    invoke-static {v0, v3}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v2

    add-int/lit8 v4, v3, 0x4

    .line 248
    invoke-static {v0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v4

    if-ne v2, v5, :cond_1

    goto :goto_1

    :cond_1
    if-gtz v4, :cond_2

    goto/16 :goto_f

    :cond_2
    add-int/2addr v3, v4

    goto :goto_0

    :cond_3
    const/4 v3, -0x1

    const/4 v4, 0x0

    :goto_1
    if-gez v3, :cond_4

    goto/16 :goto_f

    :cond_4
    add-int/lit8 v2, v3, 0x8

    .line 254
    invoke-static {v0, v2}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v2

    add-int/lit8 v7, v3, 0x10

    .line 255
    invoke-static {v0, v7}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v7

    add-int/lit8 v8, v3, 0x14

    .line 256
    invoke-static {v0, v8}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v8

    and-int/lit16 v7, v7, 0x100

    if-eqz v7, :cond_5

    move v7, v5

    goto :goto_2

    :cond_5
    const/4 v7, 0x0

    .line 258
    :goto_2
    new-array v9, v2, [Ljava/lang/String;

    const/4 v10, 0x0

    .line 259
    :goto_3
    const-string v11, ""

    if-ge v10, v2, :cond_8

    add-int/lit8 v12, v3, 0x1c

    mul-int/lit8 v13, v10, 0x4

    add-int/2addr v12, v13

    .line 260
    invoke-static {v0, v12}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v12

    add-int v13, v3, v8

    add-int/2addr v13, v12

    if-eqz v7, :cond_7

    .line 264
    :try_start_0
    invoke-static {v0, v13}, Lcn/mhook/npatch/AxmlPatch;->uleb([BI)[I

    move-result-object v12

    .line 265
    aget v12, v12, v5

    .line 266
    invoke-static {v0, v12}, Lcn/mhook/npatch/AxmlPatch;->uleb([BI)[I

    move-result-object v12

    .line 267
    aget v12, v12, v5

    move v13, v12

    .line 269
    :goto_4
    array-length v14, v0

    if-ge v13, v14, :cond_6

    aget-byte v14, v0, v13

    if-eqz v14, :cond_6

    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    .line 270
    :cond_6
    new-instance v14, Ljava/lang/String;

    sub-int/2addr v13, v12

    const-string v15, "UTF-8"

    invoke-direct {v14, v0, v12, v13, v15}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v14, v9, v10

    goto :goto_5

    .line 272
    :cond_7
    invoke-static {v0, v13}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v12

    add-int/lit8 v13, v13, 0x2

    .line 274
    new-instance v14, Ljava/lang/String;

    mul-int/lit8 v12, v12, 0x2

    array-length v15, v0

    sub-int/2addr v15, v13

    invoke-static {v12, v15}, Ljava/lang/Math;->min(II)I

    move-result v12

    const-string v15, "UTF-16LE"

    invoke-direct {v14, v0, v13, v12, v15}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v14, v9, v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    .line 277
    :catchall_0
    aput-object v11, v9, v10

    :goto_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 281
    :cond_8
    new-instance v7, Ljava/util/ArrayDeque;

    invoke-direct {v7}, Ljava/util/ArrayDeque;-><init>()V

    add-int/2addr v3, v4

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_6
    add-int/lit8 v15, v3, 0x8

    .line 286
    array-length v4, v0

    if-gt v15, v4, :cond_1b

    .line 287
    invoke-static {v0, v3}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v4

    add-int/lit8 v15, v3, 0x4

    .line 288
    invoke-static {v0, v15}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v15

    if-gtz v15, :cond_9

    goto/16 :goto_f

    :cond_9
    const/16 v5, 0x102

    .line 290
    const-string v6, "activity"

    move-object/from16 v16, v8

    const-string v8, "activity-alias"

    if-ne v4, v5, :cond_14

    add-int/lit8 v4, v3, 0x14

    .line 291
    invoke-static {v0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v4

    if-ltz v4, :cond_a

    if-ge v4, v2, :cond_a

    .line 292
    aget-object v4, v9, v4

    goto :goto_7

    :cond_a
    const/4 v4, 0x0

    :goto_7
    if-nez v4, :cond_b

    move-object v5, v11

    goto :goto_8

    :cond_b
    move-object v5, v4

    .line 293
    :goto_8
    invoke-virtual {v7, v5}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 294
    const-string v5, "manifest"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    iget-object v5, v1, Lcn/mhook/npatch/AxmlPatch$ManifestInfo;->packageName:Ljava/lang/String;

    if-nez v5, :cond_c

    .line 295
    const-string v4, "package"

    invoke-static {v0, v3, v9, v2, v4}, Lcn/mhook/npatch/AxmlPatch;->attrString([BI[Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1a

    .line 296
    iput-object v4, v1, Lcn/mhook/npatch/AxmlPatch$ManifestInfo;->packageName:Ljava/lang/String;

    goto/16 :goto_d

    .line 297
    :cond_c
    const-string v5, "application"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    goto/16 :goto_d

    .line 299
    :cond_d
    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "name"

    if-nez v5, :cond_11

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e

    goto :goto_9

    :cond_e
    if-eqz v10, :cond_1a

    .line 311
    const-string v5, "action"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    const-string v5, "category"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a

    .line 312
    :cond_f
    invoke-static {v0, v3, v9, v2, v6}, Lcn/mhook/npatch/AxmlPatch;->attrString([BI[Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 313
    const-string v5, "android.intent.action.MAIN"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_10

    const/4 v13, 0x1

    .line 314
    :cond_10
    const-string v5, "android.intent.category.LAUNCHER"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a

    move-object/from16 v8, v16

    const/4 v14, 0x1

    goto/16 :goto_e

    .line 301
    :cond_11
    :goto_9
    invoke-static {v0, v3, v9, v2, v6}, Lcn/mhook/npatch/AxmlPatch;->attrString([BI[Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 302
    const-string v6, "parentActivityName"

    invoke-static {v0, v3, v9, v2, v6}, Lcn/mhook/npatch/AxmlPatch;->attrString([BI[Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_12

    .line 304
    iget-object v10, v1, Lcn/mhook/npatch/AxmlPatch$ManifestInfo;->packageName:Ljava/lang/String;

    invoke-static {v10, v6}, Lcn/mhook/npatch/AxmlPatch;->qualify(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_12

    .line 305
    iget-object v10, v1, Lcn/mhook/npatch/AxmlPatch$ManifestInfo;->parents:Ljava/util/Set;

    invoke-interface {v10, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 307
    :cond_12
    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    .line 308
    const-string/jumbo v4, "targetActivity"

    invoke-static {v0, v3, v9, v2, v4}, Lcn/mhook/npatch/AxmlPatch;->attrString([BI[Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_a

    :cond_13
    const/4 v4, 0x0

    :goto_a
    move-object v8, v4

    move-object v12, v5

    const/4 v10, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    goto :goto_e

    :cond_14
    const/16 v5, 0x103

    if-ne v4, v5, :cond_1a

    .line 317
    invoke-virtual {v7}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_15

    move-object v4, v11

    goto :goto_b

    :cond_15
    invoke-virtual {v7}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 318
    :goto_b
    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_16

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a

    :cond_16
    if-eqz v10, :cond_1a

    if-eqz v16, :cond_17

    move-object/from16 v8, v16

    goto :goto_c

    :cond_17
    move-object v8, v12

    .line 320
    :goto_c
    iget-object v4, v1, Lcn/mhook/npatch/AxmlPatch$ManifestInfo;->packageName:Ljava/lang/String;

    invoke-static {v4, v8}, Lcn/mhook/npatch/AxmlPatch;->qualify(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_18

    .line 321
    iget-object v5, v1, Lcn/mhook/npatch/AxmlPatch$ManifestInfo;->activities:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_18

    iget-object v5, v1, Lcn/mhook/npatch/AxmlPatch$ManifestInfo;->activities:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_18
    if-eqz v13, :cond_19

    if-eqz v14, :cond_19

    .line 322
    invoke-static {v4}, Lcn/mhook/npatch/AxmlPatch;->inp(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_19

    .line 323
    iput-object v4, v1, Lcn/mhook/npatch/AxmlPatch$ManifestInfo;->launcherActivity:Ljava/lang/String;

    :cond_19
    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    goto :goto_e

    :cond_1a
    :goto_d
    move-object/from16 v8, v16

    :goto_e
    add-int/2addr v3, v15

    const/4 v5, 0x1

    goto/16 :goto_6

    :cond_1b
    :goto_f
    return-object v1
.end method

.method private static readStrings([BIIIZ)[Ljava/lang/String;
    .locals 6

    .line 473
    new-array v0, p2, [Ljava/lang/String;

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_2

    add-int/lit8 v2, p1, 0x1c

    mul-int/lit8 v3, v1, 0x4

    add-int/2addr v2, v3

    .line 475
    invoke-static {p0, v2}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v2

    add-int v3, p1, p3

    add-int/2addr v3, v2

    if-eqz p4, :cond_1

    .line 478
    invoke-static {p0, v3}, Lcn/mhook/npatch/AxmlPatch;->uleb([BI)[I

    move-result-object v2

    const/4 v3, 0x1

    aget v2, v2, v3

    .line 479
    invoke-static {p0, v2}, Lcn/mhook/npatch/AxmlPatch;->uleb([BI)[I

    move-result-object v2

    aget v2, v2, v3

    move v3, v2

    .line 481
    :goto_1
    aget-byte v4, p0, v3

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 483
    :cond_0
    :try_start_0
    new-instance v4, Ljava/lang/String;

    sub-int/2addr v3, v2

    const-string v5, "UTF-8"

    invoke-direct {v4, p0, v2, v3, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v4, v0, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 485
    :catch_0
    const-string v2, ""

    aput-object v2, v0, v1

    goto :goto_2

    .line 488
    :cond_1
    invoke-static {p0, v3}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v2

    add-int/lit8 v3, v3, 0x2

    .line 489
    new-instance v4, Ljava/lang/String;

    mul-int/lit8 v2, v2, 0x2

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v4, p0, v3, v2, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    aput-object v4, v0, v1

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static readU16([BI)I
    .locals 1

    .line 555
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static readU32([BI)I
    .locals 2

    .line 559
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

.method public static replaceString([BLjava/lang/String;Ljava/lang/String;)[B
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 10
    array-length v1, v0

    const/16 v2, 0x8

    if-ge v1, v2, :cond_0

    goto/16 :goto_8

    :cond_0
    :goto_0
    add-int/lit8 v1, v2, 0x8

    .line 13
    array-length v3, v0

    const/4 v5, 0x1

    if-gt v1, v3, :cond_2

    .line 14
    invoke-static {v0, v2}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v1

    add-int/lit8 v3, v2, 0x4

    .line 15
    invoke-static {v0, v3}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v3

    if-ne v1, v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr v2, v3

    goto :goto_0

    :cond_2
    const/4 v2, -0x1

    const/4 v3, 0x0

    :goto_1
    if-gez v2, :cond_3

    goto/16 :goto_8

    :cond_3
    add-int/lit8 v1, v2, 0x8

    .line 21
    invoke-static {v0, v1}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v1

    add-int/lit8 v7, v2, 0xc

    .line 22
    invoke-static {v0, v7}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v7

    add-int/lit8 v8, v2, 0x10

    .line 23
    invoke-static {v0, v8}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v8

    add-int/lit8 v9, v2, 0x14

    .line 24
    invoke-static {v0, v9}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v9

    add-int/lit8 v10, v2, 0x18

    .line 25
    invoke-static {v0, v10}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v10

    add-int/lit8 v11, v2, 0x2

    .line 26
    invoke-static {v0, v11}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v11

    and-int/lit16 v12, v8, 0x100

    if-eqz v12, :cond_4

    move v12, v5

    goto :goto_2

    :cond_4
    const/4 v12, 0x0

    .line 29
    :goto_2
    new-array v13, v1, [Ljava/lang/String;

    const/4 v14, 0x0

    .line 30
    :goto_3
    const-string v15, "UTF-8"

    const-string v4, "UTF-16LE"

    if-ge v14, v1, :cond_7

    add-int/lit8 v17, v2, 0x1c

    mul-int/lit8 v18, v14, 0x4

    move/from16 v19, v5

    add-int v5, v17, v18

    .line 31
    invoke-static {v0, v5}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v5

    add-int v17, v2, v9

    add-int v5, v17, v5

    if-eqz v12, :cond_6

    .line 34
    invoke-static {v0, v5}, Lcn/mhook/npatch/AxmlPatch;->uleb([BI)[I

    move-result-object v4

    .line 35
    aget v4, v4, v19

    .line 36
    invoke-static {v0, v4}, Lcn/mhook/npatch/AxmlPatch;->uleb([BI)[I

    move-result-object v4

    .line 37
    aget v4, v4, v19

    move v5, v4

    .line 39
    :goto_4
    aget-byte v17, v0, v5

    if-eqz v17, :cond_5

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 40
    :cond_5
    new-instance v6, Ljava/lang/String;

    sub-int/2addr v5, v4

    invoke-direct {v6, v0, v4, v5, v15}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v6, v13, v14

    goto :goto_5

    .line 42
    :cond_6
    invoke-static {v0, v5}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v6

    add-int/lit8 v5, v5, 0x2

    .line 44
    new-instance v15, Ljava/lang/String;

    mul-int/lit8 v6, v6, 0x2

    invoke-direct {v15, v0, v5, v6, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v15, v13, v14

    :goto_5
    add-int/lit8 v14, v14, 0x1

    move/from16 v5, v19

    goto :goto_3

    :cond_7
    move/from16 v19, v5

    const/4 v5, 0x0

    :goto_6
    if-ge v5, v1, :cond_9

    .line 50
    aget-object v6, v13, v5

    move-object/from16 v14, p1

    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    move/from16 v16, v5

    goto :goto_7

    :cond_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    :cond_9
    const/16 v16, -0x1

    :goto_7
    if-gez v16, :cond_a

    :goto_8
    return-object v0

    .line 53
    :cond_a
    aput-object p2, v13, v16

    .line 55
    new-array v5, v1, [I

    .line 56
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v14, 0x0

    :goto_9
    if-ge v14, v1, :cond_c

    .line 58
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v16

    aput v16, v5, v14

    move/from16 v16, v3

    .line 59
    aget-object v3, v13, v14

    if-eqz v12, :cond_b

    move-object/from16 v18, v5

    .line 61
    invoke-virtual {v3, v15}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    .line 62
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v6, v3}, Lcn/mhook/npatch/AxmlPatch;->writeUleb(Ljava/io/ByteArrayOutputStream;I)V

    .line 63
    array-length v3, v5

    invoke-static {v6, v3}, Lcn/mhook/npatch/AxmlPatch;->writeUleb(Ljava/io/ByteArrayOutputStream;I)V

    .line 64
    invoke-virtual {v6, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    const/4 v5, 0x0

    .line 65
    invoke-virtual {v6, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_a

    :cond_b
    move-object/from16 v18, v5

    const/4 v5, 0x0

    .line 67
    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 68
    array-length v5, v3

    div-int/lit8 v5, v5, 0x2

    invoke-static {v6, v5}, Lcn/mhook/npatch/AxmlPatch;->writeU16(Ljava/io/ByteArrayOutputStream;I)V

    .line 69
    invoke-virtual {v6, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    const/4 v5, 0x0

    .line 70
    invoke-virtual {v6, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 71
    invoke-virtual {v6, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :goto_a
    add-int/lit8 v14, v14, 0x1

    move/from16 v3, v16

    move-object/from16 v5, v18

    goto :goto_9

    :cond_c
    move/from16 v16, v3

    move-object/from16 v18, v5

    if-lez v7, :cond_d

    add-int v3, v2, v10

    add-int v4, v2, v16

    .line 75
    invoke-static {v0, v3, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    .line 76
    invoke-virtual {v6, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 78
    :cond_d
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v4, 0x0

    :goto_b
    if-ge v4, v1, :cond_e

    .line 79
    aget v5, v18, v4

    invoke-static {v3, v5}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    .line 81
    :cond_e
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 82
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 83
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 84
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v11

    .line 85
    :goto_c
    rem-int/lit8 v5, v3, 0x4

    if-eqz v5, :cond_f

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 87
    :cond_f
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move/from16 v6, v19

    .line 88
    invoke-static {v5, v6}, Lcn/mhook/npatch/AxmlPatch;->writeU16(Ljava/io/ByteArrayOutputStream;I)V

    .line 89
    invoke-static {v5, v11}, Lcn/mhook/npatch/AxmlPatch;->writeU16(Ljava/io/ByteArrayOutputStream;I)V

    .line 90
    invoke-static {v5, v3}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    .line 91
    invoke-static {v5, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    .line 92
    invoke-static {v5, v7}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    .line 93
    invoke-static {v5, v8}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    .line 94
    invoke-static {v5, v9}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    .line 95
    invoke-static {v5, v10}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    .line 96
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 98
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v3, 0x0

    .line 99
    invoke-virtual {v1, v0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 100
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    add-int v2, v2, v16

    .line 101
    array-length v3, v0

    sub-int/2addr v3, v2

    invoke-virtual {v1, v0, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 102
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 103
    array-length v1, v0

    const/4 v2, 0x4

    invoke-static {v0, v2, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    return-object v0
.end method

.method public static setAttribute([BLjava/lang/String;Ljava/lang/String;IILjava/lang/String;)[B
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v3, p5

    .line 370
    array-length v4, v0

    const/16 v5, 0x8

    if-ge v4, v5, :cond_0

    goto/16 :goto_5

    :cond_0
    move v4, v5

    :goto_0
    add-int/lit8 v6, v4, 0x8

    .line 374
    array-length v7, v0

    const/4 v9, 0x1

    if-gt v6, v7, :cond_2

    .line 375
    invoke-static {v0, v4}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v6

    add-int/lit8 v7, v4, 0x4

    .line 376
    invoke-static {v0, v7}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v7

    if-ne v6, v9, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr v4, v7

    goto :goto_0

    :cond_2
    const/4 v4, -0x1

    const/4 v7, 0x0

    :goto_1
    if-gez v4, :cond_3

    goto/16 :goto_5

    :cond_3
    add-int/lit8 v6, v4, 0x8

    .line 381
    invoke-static {v0, v6}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v11

    add-int/lit8 v12, v4, 0xc

    .line 382
    invoke-static {v0, v12}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v13

    add-int/lit8 v14, v4, 0x10

    .line 383
    invoke-static {v0, v14}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v15

    add-int/lit8 v5, v4, 0x14

    .line 384
    invoke-static {v0, v5}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v8

    move/from16 v16, v9

    add-int/lit8 v9, v4, 0x18

    .line 385
    invoke-static {v0, v9}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v17

    and-int/lit16 v10, v15, 0x100

    if-eqz v10, :cond_4

    move/from16 v10, v16

    goto :goto_2

    :cond_4
    const/4 v10, 0x0

    .line 388
    :goto_2
    invoke-static {v0, v4, v11, v8, v10}, Lcn/mhook/npatch/AxmlPatch;->readStrings([BIIIZ)[Ljava/lang/String;

    move-result-object v8

    if-lez v13, :cond_5

    add-int v11, v4, v17

    move/from16 v17, v7

    add-int v7, v4, v17

    .line 390
    invoke-static {v0, v11, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    goto :goto_3

    :cond_5
    move/from16 v17, v7

    const/4 v7, 0x0

    .line 395
    :goto_3
    const-string v11, "http://schemas.android.com/apk/res/android"

    invoke-static {v8, v11}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v18

    if-gez v18, :cond_6

    move-object/from16 v18, v11

    .line 397
    array-length v11, v8

    add-int/lit8 v11, v11, 0x1

    invoke-static {v8, v11}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Ljava/lang/String;

    .line 398
    array-length v8, v8

    aput-object v18, v11, v8

    .line 400
    array-length v8, v11

    move-object v8, v11

    .line 403
    :cond_6
    invoke-static {v8, v1}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    if-gez v11, :cond_7

    .line 405
    array-length v11, v8

    add-int/lit8 v11, v11, 0x1

    invoke-static {v8, v11}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Ljava/lang/String;

    .line 406
    array-length v8, v8

    aput-object v1, v11, v8

    .line 408
    array-length v1, v11

    add-int/lit8 v1, v1, -0x1

    move-object v8, v11

    move v11, v1

    :cond_7
    if-eqz v3, :cond_8

    .line 412
    invoke-static {v8, v3}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_9

    .line 414
    array-length v1, v8

    add-int/lit8 v1, v1, 0x1

    invoke-static {v8, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 415
    array-length v8, v8

    aput-object v3, v1, v8

    .line 417
    array-length v3, v1

    add-int/lit8 v3, v3, -0x1

    move-object v8, v1

    move v1, v3

    goto :goto_4

    :cond_8
    const/4 v1, -0x1

    .line 422
    :cond_9
    :goto_4
    array-length v3, v8

    move/from16 v18, v3

    const/4 v3, 0x4

    mul-int/lit8 v18, v18, 0x4

    mul-int/lit8 v19, v13, 0x4

    add-int v18, v18, v19

    const/16 p5, 0x1c

    add-int/lit8 v3, v18, 0x1c

    .line 424
    invoke-static {v8, v7, v10, v13}, Lcn/mhook/npatch/AxmlPatch;->buildPool([Ljava/lang/String;[BZI)[B

    move-result-object v7

    .line 425
    array-length v10, v7

    add-int/lit8 v10, v10, 0x1c

    .line 427
    array-length v2, v0

    move/from16 v18, v2

    array-length v2, v7

    add-int/lit8 v20, v17, -0x1c

    sub-int v2, v2, v20

    add-int v2, v18, v2

    move/from16 v18, v1

    new-array v1, v2, [B

    move/from16 v20, v2

    const/4 v2, 0x0

    .line 428
    invoke-static {v0, v2, v1, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move/from16 v2, v16

    .line 429
    invoke-static {v1, v4, v2}, Lcn/mhook/npatch/AxmlPatch;->writeU16([BII)V

    add-int/lit8 v2, v4, 0x2

    move/from16 v21, v4

    move/from16 v4, p5

    .line 430
    invoke-static {v1, v2, v4}, Lcn/mhook/npatch/AxmlPatch;->writeU16([BII)V

    add-int/lit8 v4, v21, 0x4

    .line 431
    invoke-static {v1, v4, v10}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 432
    array-length v2, v8

    invoke-static {v1, v6, v2}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 433
    invoke-static {v1, v12, v13}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 434
    invoke-static {v1, v14, v15}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 435
    invoke-static {v1, v5, v3}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 436
    array-length v2, v7

    sub-int v2, v2, v19

    add-int/2addr v3, v2

    invoke-static {v1, v9, v3}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    add-int/lit8 v4, v21, 0x1c

    .line 437
    array-length v2, v7

    const/4 v3, 0x0

    invoke-static {v7, v3, v1, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int v4, v21, v17

    add-int v2, v21, v10

    sub-int/2addr v2, v4

    add-int/2addr v2, v4

    .line 441
    array-length v3, v0

    sub-int/2addr v3, v4

    invoke-static {v0, v4, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object/from16 v2, p1

    .line 444
    invoke-static {v1, v2}, Lcn/mhook/npatch/AxmlPatch;->findElement([BLjava/lang/String;)I

    move-result v2

    if-gez v2, :cond_a

    :goto_5
    return-object v0

    :cond_a
    add-int/lit8 v0, v2, 0x1c

    .line 446
    invoke-static {v1, v0}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v3

    add-int/lit8 v4, v2, 0x10

    add-int/lit8 v5, v2, 0x18

    .line 447
    invoke-static {v1, v5}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v5

    add-int/2addr v4, v5

    mul-int/lit8 v5, v3, 0x14

    add-int/2addr v4, v5

    const/16 v5, 0x14

    .line 450
    new-array v6, v5, [B

    const/4 v7, -0x1

    const/4 v8, 0x0

    .line 451
    invoke-static {v6, v8, v7}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    const/4 v7, 0x4

    .line 452
    invoke-static {v6, v7, v11}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    move/from16 v7, v18

    const/16 v9, 0x8

    .line 453
    invoke-static {v6, v9, v7}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    const/16 v10, 0xc

    .line 454
    aput-byte v9, v6, v10

    const/16 v9, 0xd

    .line 455
    aput-byte v8, v6, v9

    const/16 v9, 0xe

    .line 456
    aput-byte v8, v6, v9

    const/16 v8, 0xf

    move/from16 v9, p3

    int-to-byte v10, v9

    .line 457
    aput-byte v10, v6, v8

    const/4 v8, 0x3

    if-ne v9, v8, :cond_b

    if-ltz v7, :cond_b

    goto :goto_6

    :cond_b
    move/from16 v7, p4

    :goto_6
    const/16 v8, 0x10

    .line 459
    invoke-static {v6, v8, v7}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    add-int/lit8 v7, v20, 0x14

    .line 460
    new-array v8, v7, [B

    const/4 v9, 0x0

    .line 461
    invoke-static {v1, v9, v8, v9, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 462
    invoke-static {v6, v9, v8, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v6, v4, 0x14

    sub-int v9, v20, v4

    .line 463
    invoke-static {v1, v4, v8, v6, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v1, 0x4

    add-int/2addr v2, v1

    .line 465
    invoke-static {v8, v2}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v4

    add-int/2addr v4, v5

    .line 466
    invoke-static {v8, v2, v4}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    const/16 v16, 0x1

    add-int/lit8 v3, v3, 0x1

    .line 467
    invoke-static {v8, v0, v3}, Lcn/mhook/npatch/AxmlPatch;->writeU16([BII)V

    .line 468
    invoke-static {v8, v1, v7}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    return-object v8
.end method

.method public static setAttributeById([BLjava/lang/String;Ljava/lang/String;IIILjava/lang/String;)[B
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v3, p4

    move-object/from16 v4, p6

    .line 618
    array-length v5, v0

    const/16 v6, 0x8

    if-ge v5, v6, :cond_0

    goto/16 :goto_6

    :cond_0
    move v5, v6

    :goto_0
    add-int/lit8 v7, v5, 0x8

    .line 621
    array-length v8, v0

    const/4 v10, 0x1

    if-gt v7, v8, :cond_2

    .line 622
    invoke-static {v0, v5}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v7

    add-int/lit8 v8, v5, 0x4

    .line 623
    invoke-static {v0, v8}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v8

    if-ne v7, v10, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr v5, v8

    goto :goto_0

    :cond_2
    const/4 v5, -0x1

    const/4 v8, 0x0

    :goto_1
    if-gez v5, :cond_3

    goto/16 :goto_6

    :cond_3
    add-int/lit8 v7, v5, 0x8

    .line 628
    invoke-static {v0, v7}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v12

    add-int/lit8 v13, v5, 0xc

    .line 629
    invoke-static {v0, v13}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v14

    add-int/lit8 v15, v5, 0x10

    .line 630
    invoke-static {v0, v15}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v9

    add-int/lit8 v6, v5, 0x14

    move/from16 v16, v10

    .line 631
    invoke-static {v0, v6}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v10

    add-int/lit8 v11, v5, 0x18

    .line 632
    invoke-static {v0, v11}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v18

    move/from16 v19, v8

    and-int/lit16 v8, v9, 0x100

    if-eqz v8, :cond_4

    move/from16 v8, v16

    goto :goto_2

    :cond_4
    const/4 v8, 0x0

    .line 634
    :goto_2
    invoke-static {v0, v5, v12, v10, v8}, Lcn/mhook/npatch/AxmlPatch;->readStrings([BIIIZ)[Ljava/lang/String;

    move-result-object v10

    if-lez v14, :cond_5

    add-int v12, v5, v18

    add-int v2, v5, v19

    .line 636
    invoke-static {v0, v12, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    goto :goto_3

    :cond_5
    const/4 v2, 0x0

    .line 640
    :goto_3
    const-string v12, "http://schemas.android.com/apk/res/android"

    invoke-static {v10, v12}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v18

    if-gez v18, :cond_6

    move-object/from16 v20, v12

    .line 642
    array-length v12, v10

    add-int/lit8 v12, v12, 0x1

    invoke-static {v10, v12}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [Ljava/lang/String;

    .line 643
    array-length v10, v10

    aput-object v20, v12, v10

    .line 645
    array-length v10, v12

    add-int/lit8 v18, v10, -0x1

    move-object v10, v12

    :cond_6
    move/from16 v12, v18

    .line 648
    invoke-static {v10, v1}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v18

    move/from16 v20, v12

    if-gez v18, :cond_7

    .line 650
    array-length v12, v10

    add-int/lit8 v12, v12, 0x1

    invoke-static {v10, v12}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [Ljava/lang/String;

    .line 651
    array-length v10, v10

    aput-object v1, v12, v10

    .line 653
    array-length v10, v12

    add-int/lit8 v18, v10, -0x1

    move-object v10, v12

    :cond_7
    move/from16 v12, v18

    if-eqz v4, :cond_9

    .line 657
    invoke-static {v10, v4}, Lcn/mhook/npatch/AxmlPatch;->indexOf([Ljava/lang/String;Ljava/lang/String;)I

    move-result v18

    if-gez v18, :cond_8

    .line 659
    array-length v4, v10

    add-int/lit8 v4, v4, 0x1

    invoke-static {v10, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 660
    array-length v10, v10

    aput-object p6, v4, v10

    .line 662
    array-length v10, v4

    add-int/lit8 v18, v10, -0x1

    move-object v10, v4

    :cond_8
    move/from16 p6, v18

    goto :goto_4

    :cond_9
    const/16 p6, -0x1

    :goto_4
    const/4 v4, 0x3

    if-ne v3, v4, :cond_a

    if-ltz p6, :cond_a

    move/from16 v18, p6

    goto :goto_5

    :cond_a
    move/from16 v18, p5

    .line 667
    :goto_5
    array-length v4, v10

    move/from16 p5, v4

    const/4 v4, 0x4

    mul-int/lit8 v21, p5, 0x4

    mul-int/lit8 v22, v14, 0x4

    add-int v21, v21, v22

    const/16 v23, 0x1c

    add-int/lit8 v4, v21, 0x1c

    .line 669
    invoke-static {v10, v2, v8, v14}, Lcn/mhook/npatch/AxmlPatch;->buildPool([Ljava/lang/String;[BZI)[B

    move-result-object v2

    .line 670
    array-length v8, v2

    add-int/lit8 v8, v8, 0x1c

    .line 671
    array-length v3, v0

    move/from16 v21, v3

    array-length v3, v2

    add-int/lit8 v24, v19, -0x1c

    sub-int v3, v3, v24

    add-int v3, v21, v3

    new-array v3, v3, [B

    const/4 v1, 0x0

    .line 672
    invoke-static {v0, v1, v3, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move/from16 v1, v16

    .line 673
    invoke-static {v3, v5, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU16([BII)V

    add-int/lit8 v1, v5, 0x2

    move/from16 v21, v5

    move/from16 v5, v23

    .line 674
    invoke-static {v3, v1, v5}, Lcn/mhook/npatch/AxmlPatch;->writeU16([BII)V

    add-int/lit8 v5, v21, 0x4

    .line 675
    invoke-static {v3, v5, v8}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 676
    array-length v1, v10

    invoke-static {v3, v7, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 677
    invoke-static {v3, v13, v14}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 678
    invoke-static {v3, v15, v9}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 679
    invoke-static {v3, v6, v4}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 680
    array-length v1, v2

    sub-int v1, v1, v22

    add-int/2addr v4, v1

    invoke-static {v3, v11, v4}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    add-int/lit8 v5, v21, 0x1c

    .line 681
    array-length v1, v2

    const/4 v4, 0x0

    invoke-static {v2, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int v5, v21, v19

    add-int v1, v21, v8

    sub-int/2addr v1, v5

    add-int/2addr v1, v5

    .line 684
    array-length v2, v0

    sub-int/2addr v2, v5

    invoke-static {v0, v5, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move/from16 v2, p3

    .line 687
    invoke-static {v3, v12, v2}, Lcn/mhook/npatch/AxmlPatch;->ensureResourceMapEntry([BII)[B

    move-result-object v1

    move-object/from16 v3, p1

    .line 689
    invoke-static {v1, v3}, Lcn/mhook/npatch/AxmlPatch;->findElement([BLjava/lang/String;)I

    move-result v3

    if-gez v3, :cond_b

    :goto_6
    return-object v0

    :cond_b
    add-int/lit8 v0, v3, 0x1c

    .line 691
    invoke-static {v1, v0}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v4

    add-int/lit8 v5, v3, 0x18

    .line 692
    invoke-static {v1, v5}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v5

    add-int/lit8 v6, v3, 0x1a

    .line 693
    invoke-static {v1, v6}, Lcn/mhook/npatch/AxmlPatch;->readU16([BI)I

    move-result v6

    const/16 v7, 0x14

    const/16 v8, 0x18

    if-ge v6, v7, :cond_c

    move v6, v8

    :cond_c
    add-int/lit8 v9, v3, 0x10

    add-int/2addr v9, v5

    if-lt v6, v8, :cond_d

    const/16 v5, 0x8

    goto :goto_7

    :cond_d
    const/4 v5, 0x4

    :goto_7
    const/4 v11, 0x0

    :goto_8
    if-ge v11, v4, :cond_11

    mul-int v13, v11, v6

    add-int/2addr v13, v9

    if-lt v6, v8, :cond_e

    .line 704
    invoke-static {v1, v13}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v13

    if-ne v13, v2, :cond_f

    goto :goto_9

    :cond_e
    add-int/2addr v13, v5

    .line 707
    invoke-static {v1, v13}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v13

    if-ltz v13, :cond_f

    .line 708
    array-length v14, v10

    if-ge v13, v14, :cond_f

    aget-object v13, v10, v13

    move-object/from16 v14, p2

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_10

    goto :goto_9

    :cond_f
    move-object/from16 v14, p2

    :cond_10
    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    :cond_11
    const/4 v11, -0x1

    :goto_9
    const/16 v10, 0xc

    if-ltz v11, :cond_12

    mul-int/2addr v11, v6

    add-int/2addr v9, v11

    add-int/2addr v9, v5

    .line 714
    invoke-static {v1, v9, v12}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    add-int/lit8 v0, v9, 0x4

    move/from16 v5, p6

    .line 715
    invoke-static {v1, v0, v5}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    add-int/lit8 v0, v9, 0xa

    const/16 v17, 0x0

    .line 716
    aput-byte v17, v1, v0

    add-int/lit8 v0, v9, 0xb

    move/from16 v11, p4

    int-to-byte v2, v11

    .line 717
    aput-byte v2, v1, v0

    add-int/2addr v9, v10

    move/from16 v13, v18

    .line 718
    invoke-static {v1, v9, v13}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 720
    array-length v0, v1

    const/4 v14, 0x4

    invoke-static {v1, v14, v0}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    return-object v1

    :cond_12
    move/from16 v11, p4

    move/from16 v5, p6

    move/from16 v13, v18

    const/4 v14, 0x4

    .line 725
    new-array v15, v6, [B

    const/16 v7, 0x10

    if-lt v6, v8, :cond_13

    const/4 v8, 0x0

    .line 727
    invoke-static {v15, v8, v2}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    move/from16 v2, v20

    .line 728
    invoke-static {v15, v14, v2}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    const/16 v2, 0x8

    .line 729
    invoke-static {v15, v2, v12}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 730
    invoke-static {v15, v10, v5}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 731
    aput-byte v2, v15, v7

    const/16 v2, 0x11

    .line 732
    aput-byte v8, v15, v2

    const/16 v2, 0x12

    .line 733
    aput-byte v8, v15, v2

    const/16 v2, 0x13

    int-to-byte v5, v11

    .line 734
    aput-byte v5, v15, v2

    const/16 v2, 0x14

    .line 735
    invoke-static {v15, v2, v13}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    goto :goto_a

    :cond_13
    move/from16 v2, v20

    const/4 v8, 0x0

    .line 737
    invoke-static {v15, v8, v2}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    const/4 v14, 0x4

    .line 738
    invoke-static {v15, v14, v12}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    const/16 v2, 0x8

    .line 739
    invoke-static {v15, v2, v5}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    .line 740
    aput-byte v2, v15, v10

    const/16 v2, 0xd

    .line 741
    aput-byte v8, v15, v2

    const/16 v2, 0xe

    .line 742
    aput-byte v8, v15, v2

    const/16 v2, 0xf

    int-to-byte v5, v11

    .line 743
    aput-byte v5, v15, v2

    .line 744
    invoke-static {v15, v7, v13}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    :goto_a
    mul-int v2, v4, v6

    add-int/2addr v9, v2

    .line 747
    array-length v2, v1

    add-int/2addr v2, v6

    new-array v5, v2, [B

    .line 748
    invoke-static {v1, v8, v5, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 749
    invoke-static {v15, v8, v5, v9, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int v7, v9, v6

    .line 750
    array-length v8, v1

    sub-int/2addr v8, v9

    invoke-static {v1, v9, v5, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v14, 0x4

    add-int/2addr v3, v14

    .line 751
    invoke-static {v5, v3}, Lcn/mhook/npatch/AxmlPatch;->readU32([BI)I

    move-result v1

    add-int/2addr v1, v6

    .line 752
    invoke-static {v5, v3, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    const/16 v16, 0x1

    add-int/lit8 v4, v4, 0x1

    .line 753
    invoke-static {v5, v0, v4}, Lcn/mhook/npatch/AxmlPatch;->writeU16([BII)V

    .line 754
    invoke-static {v5, v14, v2}, Lcn/mhook/npatch/AxmlPatch;->writeU32([BII)V

    return-object v5
.end method

.method private static startElement(I[[I)[B
    .locals 5

    .line 976
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x102

    .line 977
    invoke-static {v0, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU16(Ljava/io/ByteArrayOutputStream;I)V

    const/16 v1, 0x10

    .line 978
    invoke-static {v0, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU16(Ljava/io/ByteArrayOutputStream;I)V

    .line 979
    array-length v1, p1

    const/16 v2, 0x14

    mul-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x24

    invoke-static {v0, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    const/4 v1, -0x1

    .line 980
    invoke-static {v0, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    .line 981
    invoke-static {v0, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    .line 982
    invoke-static {v0, v1}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    .line 983
    invoke-static {v0, p0}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    .line 984
    invoke-static {v0, v2}, Lcn/mhook/npatch/AxmlPatch;->writeU16(Ljava/io/ByteArrayOutputStream;I)V

    .line 985
    invoke-static {v0, v2}, Lcn/mhook/npatch/AxmlPatch;->writeU16(Ljava/io/ByteArrayOutputStream;I)V

    .line 986
    array-length p0, p1

    invoke-static {v0, p0}, Lcn/mhook/npatch/AxmlPatch;->writeU16(Ljava/io/ByteArrayOutputStream;I)V

    const/4 p0, 0x0

    .line 987
    invoke-static {v0, p0}, Lcn/mhook/npatch/AxmlPatch;->writeU16(Ljava/io/ByteArrayOutputStream;I)V

    .line 988
    invoke-static {v0, p0}, Lcn/mhook/npatch/AxmlPatch;->writeU16(Ljava/io/ByteArrayOutputStream;I)V

    .line 989
    invoke-static {v0, p0}, Lcn/mhook/npatch/AxmlPatch;->writeU16(Ljava/io/ByteArrayOutputStream;I)V

    .line 990
    array-length v1, p1

    move v2, p0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    .line 991
    aget v4, v3, p0

    invoke-static {v0, v4}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    const/4 v4, 0x1

    .line 992
    aget v4, v3, v4

    invoke-static {v0, v4}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    const/4 v4, 0x2

    .line 993
    aget v4, v3, v4

    invoke-static {v0, v4}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    const/16 v4, 0x8

    .line 994
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 995
    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 996
    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/4 v4, 0x3

    .line 997
    aget v4, v3, v4

    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/4 v4, 0x4

    .line 998
    aget v3, v3, v4

    invoke-static {v0, v3}, Lcn/mhook/npatch/AxmlPatch;->writeU32(Ljava/io/ByteArrayOutputStream;I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1000
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static uleb([BI)[I
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 589
    :goto_0
    aget-byte v2, p0, p1

    add-int/lit8 p1, p1, 0x1

    and-int/lit8 v3, v2, 0x7f

    shl-int/2addr v3, v1

    or-int/2addr v0, v3

    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_0

    .line 596
    filled-new-array {v0, p1}, [I

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v1, v1, 0x7

    goto :goto_0
.end method

.method private static writeU16(Ljava/io/ByteArrayOutputStream;I)V
    .locals 1

    and-int/lit16 v0, p1, 0xff

    .line 563
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    ushr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    .line 564
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

.method private static writeU16([BII)V
    .locals 1

    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    .line 575
    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    ushr-int/lit8 p2, p2, 0x8

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 576
    aput-byte p2, p0, p1

    return-void
.end method

.method private static writeU32(Ljava/io/ByteArrayOutputStream;I)V
    .locals 1

    and-int/lit16 v0, p1, 0xff

    .line 568
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    ushr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    .line 569
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    ushr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 570
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    ushr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    .line 571
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

.method private static writeU32([BII)V
    .locals 2

    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    .line 580
    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 581
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    ushr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 582
    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    ushr-int/lit8 p2, p2, 0x18

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 583
    aput-byte p2, p0, p1

    return-void
.end method

.method private static writeUleb(Ljava/io/ByteArrayOutputStream;I)V
    .locals 1

    :goto_0
    and-int/lit8 v0, p1, 0x7f

    ushr-int/lit8 p1, p1, 0x7

    if-eqz p1, :cond_0

    or-int/lit16 v0, v0, 0x80

    .line 603
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0

    .line 605
    :cond_0
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method
