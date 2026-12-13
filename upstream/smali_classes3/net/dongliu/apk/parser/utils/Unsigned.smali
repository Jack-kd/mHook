.class public Lnet/dongliu/apk/parser/utils/Unsigned;
.super Ljava/lang/Object;
.source "Unsigned.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ensureUInt(J)I
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    long-to-int p0, p0

    return p0

    .line 25
    :cond_0
    new-instance p0, Ljava/lang/ArithmeticException;

    const-string p1, "unsigned integer overflow"

    invoke-direct {p0, p1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static ensureULong(J)J
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    return-wide p0

    .line 33
    :cond_0
    new-instance p0, Ljava/lang/ArithmeticException;

    const-string p1, "unsigned long overflow"

    invoke-direct {p0, p1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static toInt(S)I
    .locals 1

    const v0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method public static toLong(I)J
    .locals 4

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public static toShort(B)S
    .locals 0

    and-int/lit16 p0, p0, 0xff

    int-to-short p0, p0

    return p0
.end method

.method public static toUByte(S)B
    .locals 0

    int-to-byte p0, p0

    return p0
.end method

.method public static toUInt(J)I
    .locals 0

    long-to-int p0, p0

    return p0
.end method

.method public static toUShort(I)S
    .locals 0

    int-to-short p0, p0

    return p0
.end method
