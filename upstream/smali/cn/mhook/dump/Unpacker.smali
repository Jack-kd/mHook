.class public Lcn/mhook/dump/Unpacker;
.super Ljava/lang/Object;
.source "Unpacker.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyOps([BLcom/alibaba/fastjson/JSONArray;)[B
    .locals 5

    if-nez p1, :cond_0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    .line 97
    :goto_0
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_6

    .line 98
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 100
    :cond_1
    const-string v2, "op"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 101
    const-string/jumbo v3, "xor_repeat"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "key"

    if-eqz v3, :cond_2

    invoke-virtual {v1, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/dump/Unpacker;->hex(Ljava/lang/String;)[B

    move-result-object v1

    if-eqz v1, :cond_5

    array-length v2, v1

    if-lez v2, :cond_5

    invoke-static {p0, v1}, Lcn/mhook/dump/Unpacker;->xorRepeat([B[B)[B

    move-result-object p0

    goto :goto_1

    .line 102
    :cond_2
    const-string v3, "byte_sub"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string/jumbo v2, "table"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/dump/Unpacker;->hex(Ljava/lang/String;)[B

    move-result-object v1

    if-eqz v1, :cond_5

    array-length v2, v1

    const/16 v3, 0x100

    if-ne v2, v3, :cond_5

    invoke-static {p0, v1}, Lcn/mhook/dump/Unpacker;->byteSubTable([B[B)[B

    move-result-object p0

    goto :goto_1

    .line 103
    :cond_3
    const-string v3, "rc4"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v1, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/dump/Unpacker;->hex(Ljava/lang/String;)[B

    move-result-object v1

    if-eqz v1, :cond_5

    array-length v2, v1

    if-lez v2, :cond_5

    invoke-static {p0, v1}, Lcn/mhook/dump/Unpacker;->rc4([B[B)[B

    move-result-object p0

    goto :goto_1

    .line 104
    :cond_4
    const-string v1, "reverse"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {p0}, Lcn/mhook/dump/Unpacker;->reverse([B)[B

    move-result-object p0

    :cond_5
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_6
    return-object p0
.end method

.method public static byteSub([B[I)[B
    .locals 5

    .line 69
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 70
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 71
    aget-byte v2, p0, v1

    and-int/lit16 v3, v2, 0xff

    if-eqz p1, :cond_0

    .line 72
    array-length v4, p1

    if-ge v3, v4, :cond_0

    aget v2, p1, v3

    :cond_0
    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static byteSubTable([B[B)[B
    .locals 3

    if-eqz p1, :cond_2

    .line 117
    array-length v0, p1

    const/16 v1, 0x100

    if-eq v0, v1, :cond_0

    goto :goto_1

    .line 118
    :cond_0
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 119
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    aget-byte v2, p1, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    .line 117
    :cond_2
    :goto_1
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method private static getbit([BI)I
    .locals 1

    shr-int/lit8 v0, p1, 0x3

    .line 57
    aget-byte p0, p0, v0

    and-int/lit8 p1, p1, 0x7

    rsub-int/lit8 p1, p1, 0x7

    shr-int/2addr p0, p1

    and-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static hex(Ljava/lang/String;)[B
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 151
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, " "

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, ","

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "0x"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "0X"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 152
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    rem-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "0"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 154
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    new-array v2, v1, [B

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    mul-int/lit8 v4, v3, 0x2

    add-int/lit8 v5, v4, 0x2

    .line 155
    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v2, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v2

    :catchall_0
    return-object v0
.end method

.method public static nrv2dDecompress([BI)[B
    .locals 12

    const/4 v0, 0x0

    if-eqz p0, :cond_b

    .line 17
    array-length v1, p0

    if-nez v1, :cond_0

    goto/16 :goto_8

    .line 18
    :cond_0
    new-array v1, p1, [B

    const/4 v2, 0x1

    move v3, v0

    move v4, v3

    move v5, v4

    move v6, v2

    .line 20
    :goto_0
    array-length v7, p0

    if-ge v3, v7, :cond_a

    if-ge v4, p1, :cond_a

    add-int/lit8 v7, v5, 0x1

    .line 21
    invoke-static {p0, v5}, Lcn/mhook/dump/Unpacker;->getbit([BI)I

    move-result v5

    if-ne v5, v2, :cond_1

    add-int/lit8 v5, v4, 0x1

    add-int/lit8 v8, v3, 0x1

    aget-byte v3, p0, v3

    aput-byte v3, v1, v4

    move v4, v5

    move v5, v7

    move v3, v8

    goto :goto_0

    :cond_1
    move v5, v2

    :goto_1
    shl-int/2addr v5, v2

    add-int/lit8 v8, v7, 0x1

    .line 24
    invoke-static {p0, v7}, Lcn/mhook/dump/Unpacker;->getbit([BI)I

    move-result v9

    or-int/2addr v5, v9

    add-int/lit8 v9, v7, 0x2

    .line 25
    invoke-static {p0, v8}, Lcn/mhook/dump/Unpacker;->getbit([BI)I

    move-result v8

    const/4 v10, 0x2

    if-ne v8, v2, :cond_9

    if-ne v5, v10, :cond_2

    move v11, v3

    move v8, v6

    move v3, v0

    goto :goto_2

    :cond_2
    add-int/lit8 v6, v3, 0x1

    .line 31
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v8, v5, 0x8

    add-int/lit16 v8, v8, -0x300

    add-int/2addr v8, v3

    shr-int/2addr v8, v2

    add-int/2addr v8, v2

    move v11, v6

    :goto_2
    if-ne v5, v10, :cond_3

    add-int/lit8 v7, v7, 0x3

    .line 33
    invoke-static {p0, v9}, Lcn/mhook/dump/Unpacker;->getbit([BI)I

    move-result v3

    shl-int/2addr v3, v2

    move v9, v7

    goto :goto_3

    :cond_3
    not-int v3, v3

    and-int/2addr v3, v2

    shl-int/2addr v3, v2

    :goto_3
    add-int/lit8 v5, v9, 0x1

    .line 35
    invoke-static {p0, v9}, Lcn/mhook/dump/Unpacker;->getbit([BI)I

    move-result v6

    or-int/2addr v3, v6

    if-eqz v3, :cond_4

    goto :goto_4

    :cond_4
    move v3, v2

    :cond_5
    shl-int/2addr v3, v2

    add-int/lit8 v6, v5, 0x1

    .line 41
    invoke-static {p0, v5}, Lcn/mhook/dump/Unpacker;->getbit([BI)I

    move-result v7

    or-int/2addr v3, v7

    add-int/2addr v5, v10

    .line 42
    invoke-static {p0, v6}, Lcn/mhook/dump/Unpacker;->getbit([BI)I

    move-result v6

    if-ne v6, v2, :cond_5

    add-int/lit8 v3, v3, 0x2

    :goto_4
    add-int/2addr v3, v2

    const/16 v6, 0x500

    if-le v8, v6, :cond_6

    move v6, v2

    goto :goto_5

    :cond_6
    move v6, v0

    :goto_5
    add-int/2addr v3, v6

    move v6, v0

    :goto_6
    if-ge v6, v3, :cond_8

    if-ge v4, p1, :cond_8

    sub-int v7, v4, v8

    if-gez v7, :cond_7

    goto :goto_7

    .line 49
    :cond_7
    aget-byte v7, v1, v7

    aput-byte v7, v1, v4

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    :cond_8
    :goto_7
    move v6, v8

    move v3, v11

    goto/16 :goto_0

    :cond_9
    shl-int/lit8 v5, v5, 0x1

    sub-int/2addr v5, v10

    add-int/lit8 v7, v7, 0x3

    .line 27
    invoke-static {p0, v9}, Lcn/mhook/dump/Unpacker;->getbit([BI)I

    move-result v8

    or-int/2addr v5, v8

    goto :goto_1

    .line 53
    :cond_a
    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    return-object p0

    .line 17
    :cond_b
    :goto_8
    new-array p0, v0, [B

    return-object p0
.end method

.method public static rc4([B[B)[B
    .locals 7

    if-eqz p1, :cond_4

    .line 124
    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_3

    :cond_0
    const/16 v0, 0x100

    .line 125
    new-array v1, v0, [I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_1

    .line 126
    aput v3, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    move v3, v2

    move v4, v3

    :goto_1
    if-ge v3, v0, :cond_2

    .line 129
    aget v5, v1, v3

    add-int/2addr v4, v5

    array-length v6, p1

    rem-int v6, v3, v6

    aget-byte v6, p1, v6

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v4, v6

    and-int/lit16 v4, v4, 0xff

    .line 130
    aget v6, v1, v4

    aput v6, v1, v3

    aput v5, v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 132
    :cond_2
    array-length p1, p0

    new-array p1, p1, [B

    move v0, v2

    move v3, v0

    .line 134
    :goto_2
    array-length v4, p0

    if-ge v2, v4, :cond_3

    add-int/lit8 v0, v0, 0x1

    and-int/lit16 v0, v0, 0xff

    .line 136
    aget v4, v1, v0

    add-int/2addr v3, v4

    and-int/lit16 v3, v3, 0xff

    .line 137
    aget v5, v1, v3

    aput v5, v1, v0

    aput v4, v1, v3

    .line 138
    aget-byte v5, p0, v2

    aget v6, v1, v0

    add-int/2addr v6, v4

    and-int/lit16 v4, v6, 0xff

    aget v4, v1, v4

    xor-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    return-object p1

    .line 124
    :cond_4
    :goto_3
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public static reverse([B)[B
    .locals 3

    .line 144
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 145
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    array-length v2, p0

    add-int/lit8 v2, v2, -0x1

    sub-int/2addr v2, v1

    aget-byte v2, p0, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static xor([BI)[B
    .locals 4

    .line 62
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 63
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    aget-byte v2, p0, v1

    and-int/lit16 v3, p1, 0xff

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static xorRepeat([B[B)[B
    .locals 4

    if-eqz p1, :cond_2

    .line 110
    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_1

    .line 111
    :cond_0
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 112
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget-byte v2, p0, v1

    array-length v3, p1

    rem-int v3, v1, v3

    aget-byte v3, p1, v3

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    .line 110
    :cond_2
    :goto_1
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public static zipXorRestore([BI)[B
    .locals 7

    .line 79
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    const/4 v0, 0x0

    if-gez p1, :cond_3

    const/16 p1, 0x100

    .line 82
    new-array v1, p1, [I

    const/4 v2, 0x4

    .line 83
    new-array v3, v2, [B

    fill-array-data v3, :array_0

    move v4, v0

    :goto_0
    if-ge v4, v2, :cond_0

    .line 84
    array-length v5, p0

    if-ge v4, v5, :cond_0

    aget-byte v5, p0, v4

    aget-byte v6, v3, v4

    xor-int/2addr v5, v6

    and-int/lit16 v5, v5, 0xff

    aget v6, v1, v5

    add-int/lit8 v6, v6, 0x1

    aput v6, v1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    move v4, v0

    move v3, v2

    move v2, v4

    :goto_1
    if-ge v4, p1, :cond_2

    .line 86
    aget v5, v1, v4

    if-le v5, v3, :cond_1

    move v2, v4

    move v3, v5

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    move p1, v2

    .line 89
    :cond_3
    :goto_2
    array-length v1, p0

    if-ge v0, v1, :cond_4

    aget-byte v1, p0, v0

    and-int/lit16 v2, p1, 0xff

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    return-object p0

    :array_0
    .array-data 1
        0x50t
        0x4bt
        0x3t
        0x4t
    .end array-data
.end method
