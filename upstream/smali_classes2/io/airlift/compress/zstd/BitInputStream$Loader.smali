.class final Lio/airlift/compress/zstd/BitInputStream$Loader;
.super Ljava/lang/Object;
.source "BitInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/airlift/compress/zstd/BitInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Loader"
.end annotation


# instance fields
.field private bits:J

.field private bitsConsumed:I

.field private currentAddress:J

.field private final inputBase:Ljava/lang/Object;

.field private overflow:Z

.field private final startAddress:J


# direct methods
.method public constructor <init>(Ljava/lang/Object;JJJI)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "inputBase",
            "startAddress",
            "currentAddress",
            "bits",
            "bitsConsumed"
        }
    .end annotation

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    iput-object p1, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->inputBase:Ljava/lang/Object;

    .line 145
    iput-wide p2, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->startAddress:J

    .line 146
    iput-wide p6, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->bits:J

    .line 147
    iput-wide p4, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->currentAddress:J

    .line 148
    iput p8, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->bitsConsumed:I

    return-void
.end method


# virtual methods
.method public getBits()J
    .locals 2

    .line 153
    iget-wide v0, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->bits:J

    return-wide v0
.end method

.method public getBitsConsumed()I
    .locals 1

    .line 163
    iget v0, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->bitsConsumed:I

    return v0
.end method

.method public getCurrentAddress()J
    .locals 2

    .line 158
    iget-wide v0, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->currentAddress:J

    return-wide v0
.end method

.method public isOverflow()Z
    .locals 1

    .line 168
    iget-boolean v0, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->overflow:Z

    return v0
.end method

.method public load()Z
    .locals 11

    .line 173
    iget v0, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->bitsConsumed:I

    const/16 v1, 0x40

    const/4 v2, 0x1

    if-le v0, v1, :cond_0

    .line 174
    iput-boolean v2, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->overflow:Z

    return v2

    .line 178
    :cond_0
    iget-wide v3, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->currentAddress:J

    iget-wide v5, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->startAddress:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_1

    return v2

    :cond_1
    ushr-int/lit8 v1, v0, 0x3

    const-wide/16 v7, 0x8

    add-long/2addr v7, v5

    cmp-long v7, v3, v7

    if-ltz v7, :cond_3

    if-lez v1, :cond_2

    int-to-long v0, v1

    sub-long/2addr v3, v0

    .line 185
    iput-wide v3, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->currentAddress:J

    .line 186
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v1, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->inputBase:Ljava/lang/Object;

    iget-wide v2, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->currentAddress:J

    invoke-virtual {v0, v1, v2, v3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    iput-wide v0, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->bits:J

    .line 188
    :cond_2
    iget v0, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->bitsConsumed:I

    and-int/lit8 v0, v0, 0x7

    iput v0, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->bitsConsumed:I

    goto :goto_0

    :cond_3
    int-to-long v7, v1

    sub-long v9, v3, v7

    cmp-long v9, v9, v5

    if-gez v9, :cond_4

    sub-long/2addr v3, v5

    long-to-int v1, v3

    .line 192
    iput-wide v5, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->currentAddress:J

    mul-int/lit8 v1, v1, 0x8

    sub-int/2addr v0, v1

    .line 193
    iput v0, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->bitsConsumed:I

    .line 194
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v1, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->inputBase:Ljava/lang/Object;

    iget-wide v3, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->startAddress:J

    invoke-virtual {v0, v1, v3, v4}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    iput-wide v0, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->bits:J

    return v2

    :cond_4
    sub-long/2addr v3, v7

    .line 198
    iput-wide v3, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->currentAddress:J

    mul-int/lit8 v1, v1, 0x8

    sub-int/2addr v0, v1

    .line 199
    iput v0, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->bitsConsumed:I

    .line 200
    sget-object v0, Lio/airlift/compress/zstd/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v1, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->inputBase:Ljava/lang/Object;

    iget-wide v2, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->currentAddress:J

    invoke-virtual {v0, v1, v2, v3}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    iput-wide v0, p0, Lio/airlift/compress/zstd/BitInputStream$Loader;->bits:J

    :goto_0
    const/4 v0, 0x0

    return v0
.end method
