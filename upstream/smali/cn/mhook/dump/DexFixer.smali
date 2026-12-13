.class public Lcn/mhook/dump/DexFixer;
.super Ljava/lang/Object;
.source "DexFixer.java"


# static fields
.field private static final DEX_MAGIC:I = 0x6465780a

.field private static final DEX_MAGIC_LE:I = 0xa786564


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static adler32([BII)J
    .locals 7

    const-wide/16 v0, 0x1

    const-wide/16 v2, 0x0

    move v4, p1

    :goto_0
    add-int v5, p1, p2

    if-ge v4, v5, :cond_0

    .line 56
    aget-byte v5, p0, v4

    and-int/lit16 v5, v5, 0xff

    int-to-long v5, v5

    add-long/2addr v0, v5

    const-wide/32 v5, 0xfff1

    rem-long/2addr v0, v5

    add-long/2addr v2, v0

    .line 57
    rem-long/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/16 p0, 0x10

    shl-long p0, v2, p0

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static fix([B)V
    .locals 10

    if-eqz p0, :cond_1

    .line 28
    array-length v0, p0

    const/16 v1, 0xc

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 31
    :cond_0
    array-length v0, p0

    and-int/lit16 v2, v0, 0xff

    int-to-byte v2, v2

    const/16 v3, 0x20

    .line 32
    aput-byte v2, p0, v3

    shr-int/lit8 v2, v0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    const/16 v4, 0x21

    .line 33
    aput-byte v2, p0, v4

    shr-int/lit8 v2, v0, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    const/16 v4, 0x22

    .line 34
    aput-byte v2, p0, v4

    const/16 v2, 0x18

    shr-int/2addr v0, v2

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const/16 v4, 0x23

    .line 35
    aput-byte v0, p0, v4

    .line 38
    array-length v0, p0

    sub-int/2addr v0, v1

    invoke-static {p0, v1, v0}, Lcn/mhook/dump/DexFixer;->adler32([BII)J

    move-result-wide v4

    const-wide/16 v6, 0xff

    and-long v8, v4, v6

    long-to-int v0, v8

    int-to-byte v0, v0

    const/16 v8, 0x8

    .line 39
    aput-byte v0, p0, v8

    shr-long v8, v4, v8

    and-long/2addr v8, v6

    long-to-int v0, v8

    int-to-byte v0, v0

    const/16 v8, 0x9

    .line 40
    aput-byte v0, p0, v8

    const/16 v0, 0x10

    shr-long v8, v4, v0

    and-long/2addr v8, v6

    long-to-int v0, v8

    int-to-byte v0, v0

    const/16 v8, 0xa

    .line 41
    aput-byte v0, p0, v8

    shr-long/2addr v4, v2

    and-long/2addr v4, v6

    long-to-int v0, v4

    int-to-byte v0, v0

    const/16 v2, 0xb

    .line 42
    aput-byte v0, p0, v2

    .line 46
    :try_start_0
    const-string v0, "SHA-1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 47
    array-length v2, p0

    sub-int/2addr v2, v3

    invoke-virtual {v0, p0, v3, v2}, Ljava/security/MessageDigest;->update([BII)V

    .line 48
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    const/4 v2, 0x0

    const/16 v3, 0x14

    .line 49
    invoke-static {v0, v2, p0, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

.method public static isDex([B)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 19
    array-length v1, p0

    const/16 v2, 0x20

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 21
    :cond_0
    aget-byte v1, p0, v0

    const/16 v2, 0x64

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    aget-byte v2, p0, v1

    const/16 v3, 0x65

    if-ne v2, v3, :cond_1

    const/4 v2, 0x2

    aget-byte v2, p0, v2

    const/16 v3, 0x78

    if-ne v2, v3, :cond_1

    const/4 v2, 0x3

    aget-byte p0, p0, v2

    const/16 v2, 0xa

    if-ne p0, v2, :cond_1

    return v1

    :cond_1
    :goto_0
    return v0
.end method
