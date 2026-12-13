.class Lio/airlift/compress/zstd/BitInputStream$Initializer;
.super Ljava/lang/Object;
.source "BitInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/airlift/compress/zstd/BitInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Initializer"
.end annotation


# instance fields
.field private bits:J

.field private bitsConsumed:I

.field private currentAddress:J

.field private final endAddress:J

.field private final inputBase:Ljava/lang/Object;

.field private final startAddress:J


# direct methods
.method public constructor <init>(Ljava/lang/Object;JJ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "inputBase",
            "startAddress",
            "endAddress"
        }
    .end annotation

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p1, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->inputBase:Ljava/lang/Object;

    .line 91
    iput-wide p2, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->startAddress:J

    .line 92
    iput-wide p4, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->endAddress:J

    return-void
.end method


# virtual methods
.method public getBits()J
    .locals 2

    .line 97
    iget-wide v0, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->bits:J

    return-wide v0
.end method

.method public getBitsConsumed()I
    .locals 1

    .line 107
    iget v0, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->bitsConsumed:I

    return v0
.end method

.method public getCurrentAddress()J
    .locals 2

    .line 102
    iget-wide v0, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->currentAddress:J

    return-wide v0
.end method

.method public initialize()V
    .locals 9

    .line 112
    iget-wide v0, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->endAddress:J

    iget-wide v2, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->startAddress:J

    sub-long/2addr v0, v2

    const-wide/16 v4, 0x1

    cmp-long v0, v0, v4

    const/4 v1, 0x1

    const/4 v6, 0x0

    if-ltz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v6

    :goto_0
    const-string v7, "Bitstream is empty"

    invoke-static {v0, v2, v3, v7}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 114
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v2, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->inputBase:Ljava/lang/Object;

    iget-wide v7, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->endAddress:J

    sub-long/2addr v7, v4

    invoke-virtual {v0, v2, v7, v8}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v6

    .line 115
    :goto_1
    iget-wide v2, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->endAddress:J

    const-string v4, "Bitstream end mark not present"

    invoke-static {v1, v2, v3, v4}, Lio/airlift/compress/zstd/Util;->verify(ZJLjava/lang/String;)V

    .line 117
    invoke-static {v0}, Lio/airlift/compress/zstd/Util;->highestBit(I)I

    move-result v0

    const/16 v1, 0x8

    rsub-int/lit8 v0, v0, 0x8

    iput v0, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->bitsConsumed:I

    .line 119
    iget-wide v2, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->endAddress:J

    iget-wide v4, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->startAddress:J

    sub-long v6, v2, v4

    long-to-int v0, v6

    if-lt v0, v1, :cond_2

    const-wide/16 v0, 0x8

    sub-long/2addr v2, v0

    .line 121
    iput-wide v2, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->currentAddress:J

    .line 122
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v1, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->inputBase:Ljava/lang/Object;

    iget-wide v2, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->currentAddress:J

    invoke-virtual {v0, v1, v2, v3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    iput-wide v0, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->bits:J

    return-void

    .line 125
    :cond_2
    iput-wide v4, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->currentAddress:J

    .line 126
    iget-object v2, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->inputBase:Ljava/lang/Object;

    invoke-static {v2, v4, v5, v0}, Lio/airlift/compress/zstd/BitInputStream;->readTail(Ljava/lang/Object;JI)J

    move-result-wide v2

    iput-wide v2, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->bits:J

    .line 128
    iget v2, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->bitsConsumed:I

    rsub-int/lit8 v0, v0, 0x8

    mul-int/2addr v0, v1

    add-int/2addr v2, v0

    iput v2, p0, Lio/airlift/compress/zstd/BitInputStream$Initializer;->bitsConsumed:I

    return-void
.end method
