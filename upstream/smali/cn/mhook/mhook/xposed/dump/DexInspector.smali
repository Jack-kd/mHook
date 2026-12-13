.class public Lcn/mhook/mhook/xposed/dump/DexInspector;
.super Ljava/lang/Object;
.source "DexInspector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/mhook/xposed/dump/DexInspector$Result;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static inspect([B)Lcn/mhook/mhook/xposed/dump/DexInspector$Result;
    .locals 11

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    .line 26
    array-length v1, p0

    const/16 v2, 0x70

    if-ge v1, v2, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v1, 0x0

    .line 27
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x64

    if-ne v2, v3, :cond_8

    const/4 v2, 0x1

    aget-byte v4, p0, v2

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x65

    if-ne v4, v5, :cond_8

    const/4 v4, 0x2

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x78

    if-ne v4, v5, :cond_8

    const/4 v4, 0x3

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0xa

    if-eq v4, v5, :cond_1

    goto/16 :goto_4

    .line 29
    :cond_1
    new-instance v0, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;

    invoke-direct {v0}, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;-><init>()V

    const/16 v4, 0x60

    .line 31
    :try_start_0
    invoke-static {p0, v4}, Lcn/mhook/mhook/xposed/dump/DexInspector;->le32([BI)I

    move-result v4

    .line 32
    invoke-static {p0, v3}, Lcn/mhook/mhook/xposed/dump/DexInspector;->le32([BI)I

    move-result v3

    int-to-long v5, v3

    int-to-long v7, v4

    const-wide/16 v9, 0x20

    mul-long/2addr v7, v9

    add-long/2addr v5, v7

    .line 33
    array-length v7, p0

    int-to-long v7, v7

    cmp-long v5, v5, v7

    if-lez v5, :cond_2

    array-length v4, p0

    sub-int/2addr v4, v3

    div-int/lit8 v4, v4, 0x20

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 34
    :cond_2
    iput v4, v0, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->totalClasses:I

    move v5, v1

    :goto_0
    if-ge v5, v4, :cond_5

    mul-int/lit8 v6, v5, 0x20

    add-int/2addr v6, v3

    add-int/lit8 v7, v6, 0x20

    .line 37
    array-length v8, p0

    if-le v7, v8, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v6, v6, 0x18

    .line 38
    invoke-static {p0, v6}, Lcn/mhook/mhook/xposed/dump/DexInspector;->le32([BI)I

    move-result v6

    if-gtz v6, :cond_4

    goto :goto_1

    .line 40
    :cond_4
    iget v7, v0, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->totalMethods:I

    invoke-static {p0, v6, v0}, Lcn/mhook/mhook/xposed/dump/DexInspector;->scanClassData([BILcn/mhook/mhook/xposed/dump/DexInspector$Result;)I

    move-result v6

    add-int/2addr v7, v6

    iput v7, v0, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->totalMethods:I

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 42
    :cond_5
    :goto_2
    invoke-virtual {v0}, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->emptyRatePercent()I

    move-result p0

    const/16 v3, 0x32

    if-lt p0, v3, :cond_6

    move v1, v2

    .line 43
    :cond_6
    iput-boolean v1, v0, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->isSkeleton:Z

    .line 44
    const-string v1, "classes=%d methods=%d empty=%d(%d%%) %s"

    iget v2, v0, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->totalClasses:I

    .line 45
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, v0, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->totalMethods:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, v0, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->emptyMethods:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 46
    iget-boolean v5, v0, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->isSkeleton:Z

    if-eqz v5, :cond_7

    const-string/jumbo v5, "\u3010\u7591\u4f3c\u65b9\u6cd5\u62bd\u53d6\u58f3\u3011"

    goto :goto_3

    :cond_7
    const-string v5, "OK(\u65b9\u6cd5\u4f53\u5b8c\u6574)"

    :goto_3
    filled-new-array {v2, v3, v4, p0, v5}, [Ljava/lang/Object;

    move-result-object p0

    .line 44
    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->summary:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 49
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u4f53\u68c0\u5f02\u5e38: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->summary:Ljava/lang/String;

    :cond_8
    :goto_4
    return-object v0
.end method

.method private static isCodeEmpty([BI)Z
    .locals 6

    add-int/lit8 v0, p1, 0x10

    const/4 v1, 0x1

    .line 87
    :try_start_0
    array-length v2, p0

    if-le v0, v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 p1, p1, 0xc

    .line 88
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/DexInspector;->le32([BI)I

    move-result p1

    mul-int/lit8 v2, p1, 0x2

    add-int/2addr v2, v0

    .line 90
    array-length v3, p0

    if-le v2, v3, :cond_1

    return v1

    :cond_1
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, p1, :cond_3

    mul-int/lit8 v4, v3, 0x2

    add-int/2addr v4, v0

    .line 92
    aget-byte v5, p0, v4

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v4, v4, 0x1

    aget-byte v4, p0, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v4, v5

    if-eqz v4, :cond_2

    return v2

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    :cond_3
    return v1
.end method

.method private static le32([BI)I
    .locals 2

    .line 175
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

.method public static listClassDescriptors([B)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_6

    .line 120
    array-length v1, p0

    const/16 v2, 0x70

    if-ge v1, v2, :cond_0

    goto/16 :goto_2

    :cond_0
    const/16 v1, 0x60

    .line 122
    :try_start_0
    invoke-static {p0, v1}, Lcn/mhook/mhook/xposed/dump/DexInspector;->le32([BI)I

    move-result v1

    const/16 v2, 0x64

    .line 123
    invoke-static {p0, v2}, Lcn/mhook/mhook/xposed/dump/DexInspector;->le32([BI)I

    move-result v2

    const/16 v3, 0x40

    .line 124
    invoke-static {p0, v3}, Lcn/mhook/mhook/xposed/dump/DexInspector;->le32([BI)I

    move-result v3

    const/16 v4, 0x44

    .line 125
    invoke-static {p0, v4}, Lcn/mhook/mhook/xposed/dump/DexInspector;->le32([BI)I

    move-result v4

    const/16 v5, 0x38

    .line 126
    invoke-static {p0, v5}, Lcn/mhook/mhook/xposed/dump/DexInspector;->le32([BI)I

    move-result v5

    const/16 v6, 0x3c

    .line 127
    invoke-static {p0, v6}, Lcn/mhook/mhook/xposed/dump/DexInspector;->le32([BI)I

    move-result v6

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v1, :cond_6

    mul-int/lit8 v8, v7, 0x20

    add-int/2addr v8, v2

    add-int/lit8 v9, v8, 0x20

    .line 130
    array-length v10, p0

    if-le v9, v10, :cond_1

    goto :goto_2

    .line 131
    :cond_1
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/DexInspector;->le32([BI)I

    move-result v8

    if-ltz v8, :cond_5

    if-lt v8, v3, :cond_2

    goto :goto_1

    :cond_2
    mul-int/lit8 v8, v8, 0x4

    add-int/2addr v8, v4

    .line 133
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/DexInspector;->le32([BI)I

    move-result v8

    if-ltz v8, :cond_5

    if-lt v8, v5, :cond_3

    goto :goto_1

    :cond_3
    mul-int/lit8 v8, v8, 0x4

    add-int/2addr v8, v6

    .line 135
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/DexInspector;->le32([BI)I

    move-result v8

    .line 136
    invoke-static {p0, v8}, Lcn/mhook/mhook/xposed/dump/DexInspector;->readString([BI)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 137
    const-string v9, "L"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    const-string v9, ";"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 138
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    if-eqz v8, :cond_5

    .line 140
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :catchall_0
    :cond_6
    :goto_2
    return-object v0
.end method

.method private static readLeb([B[I)J
    .locals 8

    const/4 v0, 0x0

    .line 105
    aget v1, p1, v0

    const-wide/16 v2, 0x0

    move v4, v0

    .line 106
    :goto_0
    array-length v5, p0

    if-ge v1, v5, :cond_1

    const/16 v5, 0x40

    if-ge v4, v5, :cond_1

    .line 107
    aget-byte v5, p0, v1

    add-int/lit8 v1, v1, 0x1

    and-int/lit8 v6, v5, 0x7f

    int-to-long v6, v6

    shl-long/2addr v6, v4

    or-long/2addr v2, v6

    and-int/lit16 v5, v5, 0x80

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x7

    goto :goto_0

    .line 113
    :cond_1
    :goto_1
    aput v1, p1, v0

    return-wide v2
.end method

.method private static readString([BI)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    if-ltz p1, :cond_6

    add-int/lit8 v1, p1, 0x1

    .line 151
    :try_start_0
    array-length v2, p0

    if-le v1, v2, :cond_0

    goto/16 :goto_2

    .line 154
    :cond_0
    :goto_0
    array-length v1, p0

    if-ge p1, v1, :cond_1

    aget-byte v1, p0, p1

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 p1, p1, 0x1

    .line 157
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 158
    :goto_1
    array-length v2, p0

    if-ge p1, v2, :cond_5

    aget-byte v2, p0, p1

    if-eqz v2, :cond_5

    and-int/lit16 v3, v2, 0xff

    and-int/lit16 v4, v2, 0x80

    if-nez v4, :cond_3

    .line 161
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_3
    and-int/lit16 v3, v2, 0xe0

    const/16 v4, 0xc0

    if-ne v3, v4, :cond_4

    add-int/lit8 v3, p1, 0x1

    .line 162
    array-length v4, p0

    if-ge v3, v4, :cond_4

    and-int/lit8 v2, v2, 0x1f

    shl-int/lit8 v2, v2, 0x6

    .line 163
    aget-byte v3, p0, v3

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 p1, p1, 0x2

    goto :goto_1

    :cond_4
    and-int/lit16 v3, v2, 0xf0

    const/16 v4, 0xe0

    if-ne v3, v4, :cond_2

    add-int/lit8 v3, p1, 0x2

    .line 164
    array-length v4, p0

    if-ge v3, v4, :cond_2

    and-int/lit8 v2, v2, 0xf

    shl-int/lit8 v2, v2, 0xc

    add-int/lit8 v4, p1, 0x1

    .line 165
    aget-byte v4, p0, v4

    and-int/lit8 v4, v4, 0x3f

    shl-int/lit8 v4, v4, 0x6

    or-int/2addr v2, v4

    aget-byte v3, p0, v3

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 p1, p1, 0x3

    goto :goto_1

    .line 168
    :cond_5
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const-string v1, "UTF-8"

    invoke-direct {p0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_6
    :goto_2
    return-object v0
.end method

.method private static scanClassData([BILcn/mhook/mhook/xposed/dump/DexInspector$Result;)I
    .locals 8

    .line 55
    filled-new-array {p1}, [I

    move-result-object p1

    .line 56
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/DexInspector;->readLeb([B[I)J

    move-result-wide v0

    long-to-int v0, v0

    .line 57
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/DexInspector;->readLeb([B[I)J

    move-result-wide v1

    long-to-int v1, v1

    add-int/2addr v0, v1

    .line 60
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/DexInspector;->readLeb([B[I)J

    move-result-wide v1

    long-to-int v1, v1

    .line 61
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/DexInspector;->readLeb([B[I)J

    move-result-wide v2

    long-to-int v2, v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    add-int v5, v1, v2

    if-ge v4, v5, :cond_0

    .line 63
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/DexInspector;->readLeb([B[I)J

    .line 64
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/DexInspector;->readLeb([B[I)J

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_1
    if-ge v3, v0, :cond_3

    .line 68
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/DexInspector;->readLeb([B[I)J

    .line 69
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/DexInspector;->readLeb([B[I)J

    .line 70
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/DexInspector;->readLeb([B[I)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-lez v2, :cond_1

    .line 71
    array-length v6, p0

    int-to-long v6, v6

    cmp-long v6, v4, v6

    if-gez v6, :cond_1

    long-to-int v2, v4

    .line 72
    invoke-static {p0, v2}, Lcn/mhook/mhook/xposed/dump/DexInspector;->isCodeEmpty([BI)Z

    move-result v2

    if-eqz v2, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1
    if-eqz v2, :cond_2

    .line 76
    iget v2, p2, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->truncated:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p2, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->truncated:I

    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 79
    :cond_3
    iget p0, p2, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->totalMethods:I

    add-int/2addr p0, v0

    iput p0, p2, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->totalMethods:I

    .line 80
    iget p0, p2, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->emptyMethods:I

    add-int/2addr p0, v1

    iput p0, p2, Lcn/mhook/mhook/xposed/dump/DexInspector$Result;->emptyMethods:I

    return v0
.end method
