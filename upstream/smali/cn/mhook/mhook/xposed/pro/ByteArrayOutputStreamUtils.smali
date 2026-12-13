.class public Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;
.super Ljava/io/OutputStream;
.source "ByteArrayOutputStreamUtils.java"


# static fields
.field private static final mNullByteArray:[B


# instance fields
.field private mBuffer:[B

.field private mCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 10
    new-array v0, v0, [B

    sput-object v0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mNullByteArray:[B

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x20

    .line 18
    invoke-direct {p0, v0}, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 3

    .line 22
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    if-ltz p1, :cond_0

    .line 26
    new-array p1, p1, [B

    iput-object p1, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    return-void

    .line 24
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Negative initial size: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private ensureCapacity(I)V
    .locals 1

    .line 140
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    array-length v0, v0

    sub-int v0, p1, v0

    if-lez v0, :cond_0

    .line 141
    invoke-direct {p0, p1}, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->grow(I)V

    :cond_0
    return-void
.end method

.method private grow(I)V
    .locals 3

    .line 147
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    array-length v1, v0

    shl-int/lit8 v1, v1, 0x1

    sub-int v2, v1, p1

    if-gez v2, :cond_0

    move v1, p1

    :cond_0
    if-gez v1, :cond_2

    if-ltz p1, :cond_1

    const v1, 0x7fffffff

    goto :goto_0

    .line 157
    :cond_1
    new-instance p1, Ljava/lang/OutOfMemoryError;

    invoke-direct {p1}, Ljava/lang/OutOfMemoryError;-><init>()V

    throw p1

    .line 161
    :cond_2
    :goto_0
    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    return-void
.end method

.method public static indexOf([BBII)I
    .locals 2

    const/4 v0, -0x1

    if-eqz p0, :cond_4

    .line 30
    array-length v1, p0

    if-eqz v1, :cond_4

    if-lt p2, p3, :cond_0

    goto :goto_1

    :cond_0
    if-gez p2, :cond_1

    const/4 p2, 0x0

    .line 35
    :cond_1
    array-length v1, p0

    if-le p3, v1, :cond_2

    .line 36
    array-length p3, p0

    :cond_2
    :goto_0
    if-ge p2, p3, :cond_4

    .line 39
    aget-byte v1, p0, p2

    if-ne v1, p1, :cond_3

    return p2

    :cond_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return v0
.end method

.method public static indexOf([B[BII)I
    .locals 6

    const/4 v0, -0x1

    if-eqz p0, :cond_7

    .line 66
    array-length v1, p0

    if-eqz v1, :cond_7

    if-gt p2, p3, :cond_7

    if-eqz p1, :cond_7

    array-length v1, p1

    array-length v2, p0

    if-gt v1, v2, :cond_7

    array-length v1, p1

    if-eqz v1, :cond_7

    sub-int v1, p3, p2

    const/4 v2, 0x1

    add-int/2addr v1, v2

    array-length v3, p1

    if-ge v1, v3, :cond_0

    goto :goto_3

    :cond_0
    const/4 v1, 0x0

    if-gez p2, :cond_1

    move p2, v1

    .line 71
    :cond_1
    array-length v3, p0

    if-le p3, v3, :cond_2

    .line 72
    array-length p3, p0

    :cond_2
    :goto_0
    if-ge p2, p3, :cond_7

    .line 76
    aget-byte v3, p0, p2

    aget-byte v4, p1, v1

    if-ne v3, v4, :cond_6

    sub-int v3, p3, p2

    .line 77
    array-length v4, p1

    if-ge v3, v4, :cond_3

    goto :goto_3

    :cond_3
    move v3, v2

    .line 80
    :goto_1
    array-length v4, p1

    if-ge v3, v4, :cond_5

    add-int v4, p2, v3

    .line 81
    aget-byte v4, p0, v4

    aget-byte v5, p1, v3

    if-eq v4, v5, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 85
    :cond_5
    :goto_2
    array-length v4, p1

    if-ne v3, v4, :cond_6

    return p2

    :cond_6
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_7
    :goto_3
    return v0
.end method

.method public static lastIndexOf([BBII)I
    .locals 2

    const/4 v0, -0x1

    if-eqz p0, :cond_4

    .line 48
    array-length v1, p0

    if-eqz v1, :cond_4

    if-le p3, p2, :cond_0

    goto :goto_1

    :cond_0
    if-gez p3, :cond_1

    const/4 p3, 0x0

    .line 53
    :cond_1
    array-length v1, p0

    add-int/lit8 v1, v1, -0x1

    if-le p2, v1, :cond_2

    .line 54
    array-length p2, p0

    add-int/lit8 p2, p2, -0x1

    :cond_2
    :goto_0
    if-lt p2, p3, :cond_4

    .line 57
    aget-byte v1, p0, p2

    if-ne v1, p1, :cond_3

    return p2

    :cond_3
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_4
    :goto_1
    return v0
.end method

.method public static lastIndexOf([B[BII)I
    .locals 7

    const/4 v0, -0x1

    if-eqz p0, :cond_8

    .line 94
    array-length v1, p0

    if-eqz v1, :cond_8

    if-gt p3, p2, :cond_8

    if-eqz p1, :cond_8

    array-length v1, p1

    array-length v2, p0

    if-gt v1, v2, :cond_8

    array-length v1, p1

    if-eqz v1, :cond_8

    sub-int v1, p2, p3

    const/4 v2, 0x1

    add-int/2addr v1, v2

    array-length v3, p1

    if-ge v1, v3, :cond_0

    goto :goto_4

    :cond_0
    const/4 v1, 0x0

    if-gez p3, :cond_1

    move p3, v1

    .line 99
    :cond_1
    array-length v3, p0

    if-le p2, v3, :cond_2

    .line 100
    array-length p2, p0

    .line 103
    :cond_2
    array-length v3, p0

    if-ne p2, v3, :cond_3

    array-length v3, p0

    sub-int/2addr v3, v2

    goto :goto_0

    :cond_3
    move v3, p2

    :goto_0
    if-lt v3, p3, :cond_8

    .line 104
    aget-byte v4, p0, v3

    aget-byte v5, p1, v1

    if-ne v4, v5, :cond_7

    .line 105
    array-length v4, p1

    add-int/2addr v4, v3

    if-le v4, p2, :cond_4

    goto :goto_3

    :cond_4
    move v4, v2

    .line 108
    :goto_1
    array-length v5, p1

    if-ge v4, v5, :cond_6

    add-int v5, v3, v4

    .line 109
    aget-byte v5, p0, v5

    aget-byte v6, p1, v4

    if-eq v5, v6, :cond_5

    goto :goto_2

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 113
    :cond_6
    :goto_2
    array-length v5, p1

    if-ne v4, v5, :cond_7

    return v3

    :cond_7
    :goto_3
    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_8
    :goto_4
    return v0
.end method


# virtual methods
.method public close()V
    .locals 0

    return-void
.end method

.method public getBuff()[B
    .locals 1

    .line 227
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    return-object v0
.end method

.method public getBuffSize()I
    .locals 1

    .line 133
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    array-length v0, v0

    return v0
.end method

.method public getIndex()I
    .locals 1

    .line 235
    iget v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    return v0
.end method

.method public getSize()I
    .locals 1

    .line 122
    iget v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    return v0
.end method

.method public indexOfBuff(BI)I
    .locals 2

    .line 239
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    array-length v1, v0

    invoke-static {v0, p1, p2, v1}, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->indexOf([BBII)I

    move-result p1

    return p1
.end method

.method public indexOfBuff(BII)I
    .locals 1

    .line 247
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    invoke-static {v0, p1, p2, p3}, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->indexOf([BBII)I

    move-result p1

    return p1
.end method

.method public indexOfBuff([BI)I
    .locals 2

    .line 243
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    array-length v1, v0

    invoke-static {v0, p1, p2, v1}, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->indexOf([B[BII)I

    move-result p1

    return p1
.end method

.method public indexOfBuff([BII)I
    .locals 1

    .line 251
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    invoke-static {v0, p1, p2, p3}, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->indexOf([B[BII)I

    move-result p1

    return p1
.end method

.method public lastIndexOfBuff(BI)I
    .locals 2

    .line 255
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    const/4 v1, 0x0

    invoke-static {v0, p1, v1, p2}, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->lastIndexOf([BBII)I

    move-result p1

    return p1
.end method

.method public lastIndexOfBuff(BII)I
    .locals 1

    .line 263
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    invoke-static {v0, p1, p2, p3}, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->lastIndexOf([BBII)I

    move-result p1

    return p1
.end method

.method public lastIndexOfBuff([BI)I
    .locals 2

    .line 259
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    const/4 v1, 0x0

    invoke-static {v0, p1, v1, p2}, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->lastIndexOf([B[BII)I

    move-result p1

    return p1
.end method

.method public lastIndexOfBuff([BII)I
    .locals 1

    .line 267
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    invoke-static {v0, p1, p2, p3}, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->lastIndexOf([B[BII)I

    move-result p1

    return p1
.end method

.method public releaseCache()V
    .locals 1

    .line 222
    sget-object v0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mNullByteArray:[B

    iput-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    const/4 v0, 0x0

    .line 223
    iput v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    return-void
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 190
    iput v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    return-void
.end method

.method public seekIndex(I)V
    .locals 0

    .line 231
    invoke-virtual {p0, p1}, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->setSize(I)V

    return-void
.end method

.method public setSize(I)V
    .locals 2

    .line 126
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    array-length v1, v0

    if-le p1, v1, :cond_0

    .line 127
    array-length p1, v0

    .line 129
    :cond_0
    iput p1, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    return-void
.end method

.method public size()I
    .locals 1

    .line 202
    iget v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    return v0
.end method

.method public toByteArray()[B
    .locals 2

    .line 194
    iget v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    if-nez v0, :cond_0

    .line 195
    sget-object v0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mNullByteArray:[B

    return-object v0

    .line 197
    :cond_0
    iget-object v1, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 206
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    const/4 v2, 0x0

    iget v3, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    invoke-direct {v0, v1, v2, v3}, Ljava/lang/String;-><init>([BII)V

    return-object v0
.end method

.method public toString(I)Ljava/lang/String;
    .locals 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 215
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    const/4 v2, 0x0

    iget v3, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    invoke-direct {v0, v1, p1, v2, v3}, Ljava/lang/String;-><init>([BIII)V

    return-object v0
.end method

.method public toString(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 210
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    const/4 v2, 0x0

    iget v3, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    invoke-direct {v0, v1, v2, v3, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object v0
.end method

.method public write(I)V
    .locals 2

    .line 166
    iget v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->ensureCapacity(I)V

    .line 167
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    iget v1, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    add-int/lit8 v1, v1, 0x1

    .line 168
    iput v1, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    return-void
.end method

.method public write([BII)V
    .locals 2

    if-ltz p2, :cond_0

    .line 174
    array-length v0, p1

    if-gt p2, v0, :cond_0

    if-ltz p3, :cond_0

    add-int v0, p2, p3

    array-length v1, p1

    sub-int/2addr v0, v1

    if-gtz v0, :cond_0

    .line 178
    iget v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    add-int/2addr v0, p3

    invoke-direct {p0, v0}, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->ensureCapacity(I)V

    .line 179
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    iget v1, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 180
    iget p1, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    add-int/2addr p1, p3

    iput p1, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    return-void

    .line 176
    :cond_0
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public writeTo(Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 185
    iget-object v0, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mBuffer:[B

    const/4 v1, 0x0

    iget v2, p0, Lcn/mhook/mhook/xposed/pro/ByteArrayOutputStreamUtils;->mCount:I

    invoke-virtual {p1, v0, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method
