.class public abstract Lcom/reandroid/archive/block/ZipBlock;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "ZipBlock.java"


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    return-void
.end method


# virtual methods
.method getBit(II)Z
    .locals 1

    .line 82
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipBlock;->getBytesInternal()[B

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/reandroid/archive/block/ZipBlock;->getBit([BII)Z

    move-result p1

    return p1
.end method

.method getByteUnsigned(I)I
    .locals 1

    .line 85
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipBlock;->getBytesInternal()[B

    move-result-object v0

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    return p1
.end method

.method getBytes(IIZ)[B
    .locals 2

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipBlock;->getBytesInternal()[B

    move-result-object v0

    if-eqz p3, :cond_1

    if-ltz p1, :cond_0

    .line 51
    array-length p3, v0

    if-ge p1, p3, :cond_0

    add-int p3, p1, p2

    array-length v1, v0

    if-le p3, v1, :cond_1

    :cond_0
    const/4 p1, 0x0

    return-object p1

    :cond_1
    const/4 p3, 0x0

    if-gez p1, :cond_2

    move p1, p3

    .line 58
    :cond_2
    array-length v0, v0

    sub-int/2addr v0, p1

    if-lez p2, :cond_5

    if-gtz v0, :cond_3

    goto :goto_0

    :cond_3
    if-le p2, v0, :cond_4

    move p2, v0

    .line 65
    :cond_4
    new-array v0, p2, [B

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipBlock;->getBytesInternal()[B

    move-result-object v1

    invoke-static {v1, p1, v0, p3, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0

    .line 60
    :cond_5
    :goto_0
    new-array p1, p3, [B

    return-object p1
.end method

.method getInteger(I)I
    .locals 1

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipBlock;->getBytesInternal()[B

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/archive/block/ZipBlock;->getInteger([BI)I

    move-result p1

    return p1
.end method

.method getIntegerUnsigned(I)J
    .locals 4

    .line 76
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/ZipBlock;->getInteger(I)I

    move-result p1

    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method getLong(I)J
    .locals 2

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipBlock;->getBytesInternal()[B

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/archive/block/ZipBlock;->getLong([BI)J

    move-result-wide v0

    return-wide v0
.end method

.method getShortUnsigned(I)I
    .locals 1

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipBlock;->getBytesInternal()[B

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/archive/block/ZipBlock;->getShort([BI)S

    move-result p1

    const v0, 0xffff

    and-int/2addr p1, v0

    return p1
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-virtual {p0, p1}, Lcom/reandroid/archive/block/ZipBlock;->readBytes(Ljava/io/InputStream;)I

    return-void
.end method

.method putBit(IIZ)V
    .locals 1

    .line 79
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipBlock;->getBytesInternal()[B

    move-result-object v0

    invoke-static {v0, p1, p2, p3}, Lcom/reandroid/archive/block/ZipBlock;->putBit([BIIZ)V

    return-void
.end method

.method public putBytes([BIII)V
    .locals 2

    if-lez p4, :cond_2

    .line 30
    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    add-int v0, p3, p4

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipBlock;->countBytes()I

    move-result v1

    if-le v0, v1, :cond_1

    const/4 v1, 0x0

    .line 35
    invoke-virtual {p0, v0, v1}, Lcom/reandroid/archive/block/ZipBlock;->setBytesLength(IZ)V

    .line 37
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipBlock;->getBytesInternal()[B

    move-result-object v0

    invoke-static {p1, p2, v0, p3, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_2
    :goto_0
    return-void
.end method

.method putInteger(II)V
    .locals 1

    .line 94
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipBlock;->getBytesInternal()[B

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/reandroid/archive/block/ZipBlock;->putInteger([BII)V

    return-void
.end method

.method putInteger(IJ)V
    .locals 1

    .line 97
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipBlock;->getBytesInternal()[B

    move-result-object v0

    long-to-int p2, p2

    invoke-static {v0, p1, p2}, Lcom/reandroid/archive/block/ZipBlock;->putInteger([BII)V

    return-void
.end method

.method putLong(IJ)V
    .locals 1

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipBlock;->getBytesInternal()[B

    move-result-object v0

    invoke-static {v0, p1, p2, p3}, Lcom/reandroid/archive/block/ZipBlock;->putLong([BIJ)V

    return-void
.end method

.method putShort(II)V
    .locals 1

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/archive/block/ZipBlock;->getBytesInternal()[B

    move-result-object v0

    int-to-short p2, p2

    invoke-static {v0, p1, p2}, Lcom/reandroid/archive/block/ZipBlock;->putShort([BIS)V

    return-void
.end method

.method public abstract readBytes(Ljava/io/InputStream;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
