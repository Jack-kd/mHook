.class public final Lcn/mhook/sodump/core/ElfImage;
.super Ljava/lang/Object;
.source "ElfImage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/sodump/core/ElfImage$Segment;,
        Lcn/mhook/sodump/core/ElfImage$MemoryReader;,
        Lcn/mhook/sodump/core/ElfImage$Result;
    }
.end annotation


# static fields
.field private static final CHUNK:I = 0x100000

.field public static final MAX_OUTPUT:J = 0x10000000L

.field private static final PT_LOAD:I = 0x1


# instance fields
.field private final elf64:Z

.field private final headerBytes:J

.field private headerPrefix:[B

.field private layoutSize:J

.field private final machine:I

.field private final programCount:I

.field private final programOffset:J

.field private final sectionCount:I

.field private final sectionEntrySize:I

.field private final sectionOffset:J

.field private final segments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/mhook/sodump/core/ElfImage$Segment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(ZIJIJIIJ)V
    .locals 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/sodump/core/ElfImage;->segments:Ljava/util/List;

    .line 61
    iput-boolean p1, p0, Lcn/mhook/sodump/core/ElfImage;->elf64:Z

    .line 62
    iput p2, p0, Lcn/mhook/sodump/core/ElfImage;->machine:I

    .line 63
    iput-wide p3, p0, Lcn/mhook/sodump/core/ElfImage;->programOffset:J

    .line 64
    iput p5, p0, Lcn/mhook/sodump/core/ElfImage;->programCount:I

    .line 65
    iput-wide p6, p0, Lcn/mhook/sodump/core/ElfImage;->sectionOffset:J

    .line 66
    iput p8, p0, Lcn/mhook/sodump/core/ElfImage;->sectionEntrySize:I

    .line 67
    iput p9, p0, Lcn/mhook/sodump/core/ElfImage;->sectionCount:I

    .line 68
    iput-wide p10, p0, Lcn/mhook/sodump/core/ElfImage;->headerBytes:J

    return-void
.end method

.method public static parse([BI)Lcn/mhook/sodump/core/ElfImage;
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    if-eqz v0, :cond_16

    const/16 v2, 0x34

    if-lt v1, v2, :cond_16

    .line 72
    array-length v3, v0

    if-gt v1, v3, :cond_16

    const/4 v3, 0x0

    aget-byte v4, v0, v3

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x7f

    if-ne v4, v5, :cond_16

    const/4 v4, 0x1

    aget-byte v5, v0, v4

    const/16 v6, 0x45

    if-ne v5, v6, :cond_16

    const/4 v5, 0x2

    aget-byte v6, v0, v5

    const/16 v7, 0x4c

    if-ne v6, v7, :cond_16

    const/4 v6, 0x3

    aget-byte v7, v0, v6

    const/16 v8, 0x46

    if-ne v7, v8, :cond_16

    const/4 v7, 0x4

    .line 76
    aget-byte v7, v0, v7

    and-int/lit16 v7, v7, 0xff

    if-eq v7, v4, :cond_0

    if-ne v7, v5, :cond_15

    :cond_0
    const/4 v8, 0x5

    .line 77
    aget-byte v8, v0, v8

    and-int/lit16 v8, v8, 0xff

    if-ne v8, v4, :cond_15

    const/4 v8, 0x6

    aget-byte v8, v0, v8

    and-int/lit16 v8, v8, 0xff

    if-ne v8, v4, :cond_15

    if-ne v7, v5, :cond_1

    move v10, v4

    goto :goto_0

    :cond_1
    move v10, v3

    :goto_0
    if-eqz v10, :cond_2

    const/16 v2, 0x40

    :cond_2
    if-lt v1, v2, :cond_14

    const/16 v4, 0x10

    .line 84
    invoke-static {v0, v4}, Lcn/mhook/sodump/core/ElfImage;->u16([BI)I

    move-result v4

    if-eq v4, v5, :cond_4

    if-ne v4, v6, :cond_3

    goto :goto_1

    .line 85
    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "not an executable/shared ELF"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    :goto_1
    const/16 v4, 0x12

    .line 87
    invoke-static {v0, v4}, Lcn/mhook/sodump/core/ElfImage;->u16([BI)I

    move-result v11

    const/16 v4, 0x20

    if-eqz v10, :cond_5

    .line 88
    invoke-static {v0, v4}, Lcn/mhook/sodump/core/ElfImage;->u64([BI)J

    move-result-wide v5

    goto :goto_2

    :cond_5
    const/16 v5, 0x1c

    invoke-static {v0, v5}, Lcn/mhook/sodump/core/ElfImage;->u32([BI)J

    move-result-wide v5

    :goto_2
    move-wide v12, v5

    if-eqz v10, :cond_6

    const/16 v5, 0x28

    .line 89
    invoke-static {v0, v5}, Lcn/mhook/sodump/core/ElfImage;->u64([BI)J

    move-result-wide v5

    goto :goto_3

    :cond_6
    invoke-static {v0, v4}, Lcn/mhook/sodump/core/ElfImage;->u32([BI)J

    move-result-wide v5

    :goto_3
    move-wide v15, v5

    if-eqz v10, :cond_7

    const/16 v5, 0x36

    goto :goto_4

    :cond_7
    const/16 v5, 0x2a

    .line 90
    :goto_4
    invoke-static {v0, v5}, Lcn/mhook/sodump/core/ElfImage;->u16([BI)I

    move-result v5

    const/16 v6, 0x38

    if-eqz v10, :cond_8

    move v7, v6

    goto :goto_5

    :cond_8
    const/16 v7, 0x2c

    .line 91
    :goto_5
    invoke-static {v0, v7}, Lcn/mhook/sodump/core/ElfImage;->u16([BI)I

    move-result v14

    if-eqz v10, :cond_9

    const/16 v7, 0x3a

    goto :goto_6

    :cond_9
    const/16 v7, 0x2e

    .line 92
    :goto_6
    invoke-static {v0, v7}, Lcn/mhook/sodump/core/ElfImage;->u16([BI)I

    move-result v17

    if-eqz v10, :cond_a

    const/16 v7, 0x3c

    goto :goto_7

    :cond_a
    const/16 v7, 0x30

    .line 93
    :goto_7
    invoke-static {v0, v7}, Lcn/mhook/sodump/core/ElfImage;->u16([BI)I

    move-result v18

    if-eqz v10, :cond_b

    move v4, v6

    :cond_b
    if-lez v14, :cond_13

    const/16 v6, 0x400

    if-gt v14, v6, :cond_13

    if-lt v5, v4, :cond_13

    int-to-long v6, v14

    int-to-long v4, v5

    .line 99
    invoke-static {v6, v7, v4, v5}, Lcn/mhook/sodump/core/ElfImage;->safeMultiply(JJ)J

    move-result-wide v6

    invoke-static {v12, v13, v6, v7}, Lcn/mhook/sodump/core/ElfImage;->safeAdd(JJ)J

    move-result-wide v19

    int-to-long v6, v2

    cmp-long v2, v12, v6

    if-ltz v2, :cond_12

    int-to-long v1, v1

    cmp-long v1, v19, v1

    if-gtz v1, :cond_12

    const-wide/32 v1, 0x10000000

    cmp-long v6, v19, v1

    if-gtz v6, :cond_12

    .line 104
    new-instance v9, Lcn/mhook/sodump/core/ElfImage;

    invoke-direct/range {v9 .. v20}, Lcn/mhook/sodump/core/ElfImage;-><init>(ZIJIJIIJ)V

    move-wide/from16 v6, v19

    move-wide v15, v1

    move-wide v1, v6

    :goto_8
    if-ge v3, v14, :cond_10

    move-wide/from16 v17, v4

    int-to-long v4, v3

    mul-long v4, v4, v17

    add-long/2addr v4, v12

    long-to-int v4, v4

    .line 108
    invoke-static {v0, v4}, Lcn/mhook/sodump/core/ElfImage;->u32([BI)J

    move-result-wide v19

    const-wide/16 v21, 0x1

    cmp-long v5, v19, v21

    if-eqz v5, :cond_c

    move v8, v3

    move/from16 p1, v10

    move-wide/from16 v19, v12

    goto/16 :goto_a

    .line 109
    :cond_c
    new-instance v5, Lcn/mhook/sodump/core/ElfImage$Segment;

    const/4 v8, 0x0

    invoke-direct {v5, v8}, Lcn/mhook/sodump/core/ElfImage$Segment;-><init>(Lcn/mhook/sodump/core/ElfImage-IA;)V

    if-eqz v10, :cond_d

    add-int/lit8 v8, v4, 0x8

    move v11, v3

    move/from16 v19, v4

    .line 111
    invoke-static {v0, v8}, Lcn/mhook/sodump/core/ElfImage;->u64([BI)J

    move-result-wide v3

    iput-wide v3, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->offset:J

    add-int/lit8 v4, v19, 0x10

    .line 112
    invoke-static {v0, v4}, Lcn/mhook/sodump/core/ElfImage;->u64([BI)J

    move-result-wide v3

    iput-wide v3, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->address:J

    add-int/lit8 v4, v19, 0x20

    .line 113
    invoke-static {v0, v4}, Lcn/mhook/sodump/core/ElfImage;->u64([BI)J

    move-result-wide v3

    iput-wide v3, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->fileSize:J

    add-int/lit8 v4, v19, 0x28

    .line 114
    invoke-static {v0, v4}, Lcn/mhook/sodump/core/ElfImage;->u64([BI)J

    move-result-wide v3

    iput-wide v3, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->memorySize:J

    goto :goto_9

    :cond_d
    move v11, v3

    move/from16 v19, v4

    add-int/lit8 v4, v19, 0x4

    .line 116
    invoke-static {v0, v4}, Lcn/mhook/sodump/core/ElfImage;->u32([BI)J

    move-result-wide v3

    iput-wide v3, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->offset:J

    add-int/lit8 v4, v19, 0x8

    .line 117
    invoke-static {v0, v4}, Lcn/mhook/sodump/core/ElfImage;->u32([BI)J

    move-result-wide v3

    iput-wide v3, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->address:J

    add-int/lit8 v4, v19, 0x10

    .line 118
    invoke-static {v0, v4}, Lcn/mhook/sodump/core/ElfImage;->u32([BI)J

    move-result-wide v3

    iput-wide v3, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->fileSize:J

    add-int/lit8 v4, v19, 0x14

    .line 119
    invoke-static {v0, v4}, Lcn/mhook/sodump/core/ElfImage;->u32([BI)J

    move-result-wide v3

    iput-wide v3, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->memorySize:J

    .line 121
    :goto_9
    iget-wide v3, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->fileSize:J

    move-wide/from16 v19, v3

    iget-wide v3, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->memorySize:J

    cmp-long v3, v19, v3

    if-gtz v3, :cond_f

    iget-wide v3, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->fileSize:J

    cmp-long v3, v3, v15

    if-gtz v3, :cond_f

    iget-wide v3, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->memorySize:J

    cmp-long v3, v3, v15

    if-gtz v3, :cond_f

    .line 125
    iget-wide v3, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->offset:J

    move/from16 p1, v10

    move v8, v11

    iget-wide v10, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->fileSize:J

    invoke-static {v3, v4, v10, v11}, Lcn/mhook/sodump/core/ElfImage;->safeAdd(JJ)J

    move-result-wide v3

    .line 126
    iget-wide v10, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->address:J

    move-wide/from16 v19, v12

    iget-wide v12, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->memorySize:J

    invoke-static {v10, v11, v12, v13}, Lcn/mhook/sodump/core/ElfImage;->safeAdd(JJ)J

    cmp-long v10, v3, v15

    if-gtz v10, :cond_e

    .line 128
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    .line 129
    iget-object v3, v9, Lcn/mhook/sodump/core/ElfImage;->segments:Ljava/util/List;

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_a
    add-int/lit8 v3, v8, 0x1

    move/from16 v10, p1

    move-wide/from16 v4, v17

    move-wide/from16 v12, v19

    goto/16 :goto_8

    .line 127
    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "ELF output exceeds 256 MiB"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 123
    :cond_f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "invalid PT_LOAD sizes"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 131
    :cond_10
    iget-object v3, v9, Lcn/mhook/sodump/core/ElfImage;->segments:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_11

    .line 133
    iput-wide v1, v9, Lcn/mhook/sodump/core/ElfImage;->layoutSize:J

    long-to-int v1, v6

    .line 134
    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    iput-object v0, v9, Lcn/mhook/sodump/core/ElfImage;->headerPrefix:[B

    return-object v9

    .line 131
    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v1, "ELF has no PT_LOAD segments"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 101
    :cond_12
    new-instance v0, Ljava/io/IOException;

    const-string v1, "program headers outside captured data"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 97
    :cond_13
    new-instance v0, Ljava/io/IOException;

    const-string v1, "invalid ELF program header table"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 82
    :cond_14
    new-instance v0, Ljava/io/EOFException;

    const-string/jumbo v1, "short ELF header"

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 78
    :cond_15
    new-instance v0, Ljava/io/IOException;

    const-string v1, "only little-endian ELF32/ELF64 is supported"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 74
    :cond_16
    new-instance v0, Ljava/io/IOException;

    const-string v1, "invalid ELF magic or short header"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static safeAdd(JJ)J
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_0

    const-wide v0, 0x7fffffffffffffffL

    sub-long/2addr v0, p2

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    add-long/2addr p0, p2

    return-wide p0

    .line 247
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "ELF offset overflow"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static safeMultiply(JJ)J
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_1

    cmp-long v0, p2, v0

    if-ltz v0, :cond_1

    if-eqz v2, :cond_0

    const-wide v0, 0x7fffffffffffffffL

    .line 252
    div-long/2addr v0, p0

    cmp-long v0, p2, v0

    if-gtz v0, :cond_1

    :cond_0
    mul-long/2addr p0, p2

    return-wide p0

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "ELF size overflow"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private stripSectionTable(Ljava/io/RandomAccessFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 223
    iget-boolean v0, p0, Lcn/mhook/sodump/core/ElfImage;->elf64:Z

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x28

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x20

    :goto_0
    invoke-virtual {p1, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 224
    iget-boolean v0, p0, Lcn/mhook/sodump/core/ElfImage;->elf64:Z

    if-eqz v0, :cond_1

    const/16 v0, 0x8

    goto :goto_1

    :cond_1
    const/4 v0, 0x4

    :goto_1
    new-array v0, v0, [B

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->write([B)V

    .line 225
    iget-boolean v0, p0, Lcn/mhook/sodump/core/ElfImage;->elf64:Z

    if-eqz v0, :cond_2

    const-wide/16 v0, 0x3c

    goto :goto_2

    :cond_2
    const-wide/16 v0, 0x30

    :goto_2
    invoke-virtual {p1, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 v0, 0x2

    .line 226
    new-array v1, v0, [B

    invoke-virtual {p1, v1}, Ljava/io/RandomAccessFile;->write([B)V

    .line 227
    new-array v0, v0, [B

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->write([B)V

    return-void
.end method

.method private static u16([BI)I
    .locals 1

    .line 231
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
    .locals 5

    .line 235
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    int-to-long v0, v0

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    int-to-long v2, v2

    const/16 v4, 0x8

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    add-int/lit8 v2, p1, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    int-to-long v2, v2

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    int-to-long p0, p0

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static u64([BI)J
    .locals 9

    const-wide/16 v0, 0x0

    const/4 v2, 0x7

    move-wide v3, v0

    :goto_0
    if-ltz v2, :cond_0

    const/16 v5, 0x8

    shl-long/2addr v3, v5

    add-int v5, p1, v2

    .line 241
    aget-byte v5, p0, v5

    int-to-long v5, v5

    const-wide/16 v7, 0xff

    and-long/2addr v5, v7

    or-long/2addr v3, v5

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_0
    cmp-long p0, v3, v0

    if-ltz p0, :cond_1

    return-wide v3

    .line 242
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ELF value exceeds signed 63-bit range"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private validSectionTable()Z
    .locals 11

    .line 205
    iget v0, p0, Lcn/mhook/sodump/core/ElfImage;->sectionCount:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    iget-wide v3, p0, Lcn/mhook/sodump/core/ElfImage;->sectionOffset:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    return v1

    :cond_0
    return v2

    .line 206
    :cond_1
    iget-boolean v3, p0, Lcn/mhook/sodump/core/ElfImage;->elf64:Z

    if-eqz v3, :cond_2

    const/16 v3, 0x40

    goto :goto_0

    :cond_2
    const/16 v3, 0x28

    .line 207
    :goto_0
    iget-wide v4, p0, Lcn/mhook/sodump/core/ElfImage;->sectionOffset:J

    iget-wide v6, p0, Lcn/mhook/sodump/core/ElfImage;->headerBytes:J

    cmp-long v6, v4, v6

    if-ltz v6, :cond_6

    iget v6, p0, Lcn/mhook/sodump/core/ElfImage;->sectionEntrySize:I

    if-ge v6, v3, :cond_3

    goto :goto_1

    :cond_3
    int-to-long v7, v0

    int-to-long v9, v6

    .line 209
    :try_start_0
    invoke-static {v7, v8, v9, v10}, Lcn/mhook/sodump/core/ElfImage;->safeMultiply(JJ)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Lcn/mhook/sodump/core/ElfImage;->safeAdd(JJ)J

    move-result-wide v3

    .line 210
    iget-wide v5, p0, Lcn/mhook/sodump/core/ElfImage;->layoutSize:J

    cmp-long v0, v3, v5

    if-lez v0, :cond_4

    return v2

    .line 211
    :cond_4
    iget-object v0, p0, Lcn/mhook/sodump/core/ElfImage;->segments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/mhook/sodump/core/ElfImage$Segment;

    .line 212
    iget-wide v6, p0, Lcn/mhook/sodump/core/ElfImage;->sectionOffset:J

    iget-wide v8, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->offset:J

    cmp-long v6, v6, v8

    if-ltz v6, :cond_5

    iget-wide v6, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->offset:J

    iget-wide v8, v5, Lcn/mhook/sodump/core/ElfImage$Segment;->fileSize:J

    invoke-static {v6, v7, v8, v9}, Lcn/mhook/sodump/core/ElfImage;->safeAdd(JJ)J

    move-result-wide v5
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    cmp-long v5, v3, v5

    if-gtz v5, :cond_5

    return v1

    :catch_0
    :cond_6
    :goto_1
    return v2
.end method


# virtual methods
.method public findLoadBias(J)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 152
    iget-object v0, p0, Lcn/mhook/sodump/core/ElfImage;->segments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/mhook/sodump/core/ElfImage$Segment;

    .line 153
    iget-wide v2, v1, Lcn/mhook/sodump/core/ElfImage$Segment;->offset:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    iget-wide v2, v1, Lcn/mhook/sodump/core/ElfImage$Segment;->address:J

    cmp-long v2, v2, p1

    if-gtz v2, :cond_0

    .line 154
    iget-wide v1, v1, Lcn/mhook/sodump/core/ElfImage$Segment;->address:J

    sub-long v1, p1, v1

    cmp-long v3, v1, v4

    if-ltz v3, :cond_0

    return-wide v1

    .line 158
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "cannot derive ELF load bias"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getElfClass()I
    .locals 1

    .line 139
    iget-boolean v0, p0, Lcn/mhook/sodump/core/ElfImage;->elf64:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x40

    return v0

    :cond_0
    const/16 v0, 0x20

    return v0
.end method

.method public getLayoutSize()J
    .locals 2

    .line 147
    iget-wide v0, p0, Lcn/mhook/sodump/core/ElfImage;->layoutSize:J

    return-wide v0
.end method

.method public getMachine()I
    .locals 1

    .line 143
    iget v0, p0, Lcn/mhook/sodump/core/ElfImage;->machine:I

    return v0
.end method

.method public rebuild(Ljava/io/File;Lcn/mhook/sodump/core/ElfImage$MemoryReader;J)Lcn/mhook/sodump/core/ElfImage$Result;
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-wide/from16 v2, p3

    if-eqz p2, :cond_6

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_6

    .line 166
    new-instance v6, Ljava/io/RandomAccessFile;

    const-string v0, "rw"

    move-object/from16 v7, p1

    invoke-direct {v6, v7, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 168
    :try_start_0
    iget-wide v7, v1, Lcn/mhook/sodump/core/ElfImage;->layoutSize:J

    invoke-virtual {v6, v7, v8}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 169
    invoke-virtual {v6, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 170
    iget-object v0, v1, Lcn/mhook/sodump/core/ElfImage;->headerPrefix:[B

    invoke-virtual {v6, v0}, Ljava/io/RandomAccessFile;->write([B)V

    const/high16 v0, 0x100000

    .line 172
    new-array v10, v0, [B

    .line 173
    iget-object v7, v1, Lcn/mhook/sodump/core/ElfImage;->segments:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    const/4 v14, 0x0

    move-wide/from16 v20, v4

    move/from16 v16, v14

    :cond_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v15, 0x1

    if-eqz v7, :cond_4

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcn/mhook/sodump/core/ElfImage$Segment;

    move-wide v8, v4

    .line 175
    :goto_0
    iget-wide v11, v7, Lcn/mhook/sodump/core/ElfImage$Segment;->fileSize:J

    cmp-long v11, v8, v11

    if-gez v11, :cond_0

    int-to-long v11, v0

    .line 176
    iget-wide v4, v7, Lcn/mhook/sodump/core/ElfImage$Segment;->fileSize:J

    sub-long/2addr v4, v8

    invoke-static {v11, v12, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v12, v4

    .line 177
    invoke-static {v10, v14, v12, v14}, Ljava/util/Arrays;->fill([BIIB)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 180
    :try_start_1
    iget-wide v4, v7, Lcn/mhook/sodump/core/ElfImage$Segment;->address:J

    invoke-static {v4, v5, v8, v9}, Lcn/mhook/sodump/core/ElfImage;->safeAdd(JJ)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lcn/mhook/sodump/core/ElfImage;->safeAdd(JJ)J

    move-result-wide v4
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v11, 0x0

    move-wide/from16 v22, v8

    move-wide v8, v4

    move-object v4, v7

    move-object/from16 v7, p2

    :try_start_2
    invoke-interface/range {v7 .. v12}, Lcn/mhook/sodump/core/ElfImage$MemoryReader;->read(J[BII)I

    move-result v5
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_0
    move-object v4, v7

    move-wide/from16 v22, v8

    :catch_1
    move v5, v14

    :goto_1
    if-ltz v5, :cond_1

    if-le v5, v12, :cond_2

    :cond_1
    move v5, v14

    :cond_2
    if-ge v5, v12, :cond_3

    move/from16 v16, v15

    :cond_3
    int-to-long v7, v5

    add-long v20, v20, v7

    .line 187
    :try_start_3
    iget-wide v7, v4, Lcn/mhook/sodump/core/ElfImage$Segment;->offset:J

    add-long v7, v7, v22

    invoke-virtual {v6, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 188
    invoke-virtual {v6, v10, v14, v12}, Ljava/io/RandomAccessFile;->write([BII)V

    int-to-long v7, v12

    add-long v8, v22, v7

    move-object v7, v4

    const-wide/16 v4, 0x0

    goto :goto_0

    .line 194
    :cond_4
    invoke-direct {v1}, Lcn/mhook/sodump/core/ElfImage;->validSectionTable()Z

    move-result v0

    if-nez v0, :cond_5

    .line 195
    invoke-direct {v1, v6}, Lcn/mhook/sodump/core/ElfImage;->stripSectionTable(Ljava/io/RandomAccessFile;)V

    move/from16 v17, v15

    goto :goto_2

    :cond_5
    move/from16 v17, v14

    .line 198
    :goto_2
    new-instance v15, Lcn/mhook/sodump/core/ElfImage$Result;

    iget-wide v2, v1, Lcn/mhook/sodump/core/ElfImage;->layoutSize:J

    move-wide/from16 v18, v2

    invoke-direct/range {v15 .. v21}, Lcn/mhook/sodump/core/ElfImage$Result;-><init>(ZZJJ)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 200
    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->close()V

    return-object v15

    :catchall_0
    move-exception v0

    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->close()V

    .line 201
    throw v0

    .line 163
    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v2, "invalid memory reader or load bias"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
