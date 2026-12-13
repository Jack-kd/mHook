.class public Lcn/mhook/protect/rt/StrDec;
.super Ljava/lang/Object;
.source "StrDec.java"


# static fields
.field private static final AL:[C

.field private static K:[B = null

.field private static final KA:[B

.field private static final MASK:B = 0x5at


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x20

    .line 19
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcn/mhook/protect/rt/StrDec;->KA:[B

    .line 26
    const-string v0, "/+9876543210zyxwvutsrqponmlkjihgfedcbaZYXWVUTSRQPONMLKJIHGFEDCBA"

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lcn/mhook/protect/rt/StrDec;->AL:[C

    return-void

    :array_0
    .array-data 1
        0x61t
        0x25t
        0x48t
        -0x62t
        -0x40t
        0xft
        -0x46t
        0x77t
        -0x2et
        0x3bt
        0x55t
        -0x57t
        0x16t
        -0xdt
        0x4dt
        0x34t
        -0x78t
        0x6at
        -0x1ft
        0x2et
        0x53t
        -0x4et
        0x7t
        -0x37t
        0x7ct
        -0xbt
        0x1bt
        -0x65t
        0x31t
        0x42t
        -0x5ct
        0xdt
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static app()Landroid/content/Context;
    .locals 5

    const/4 v0, 0x0

    .line 62
    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 63
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    .line 64
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 65
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 66
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    :cond_0
    return-object v0
.end method

.method public static d(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 75
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcn/mhook/protect/rt/StrDec;->dec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method

.method private static dec(Ljava/lang/String;)Ljava/lang/String;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 83
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-lez v0, :cond_0

    add-int/lit8 v3, v0, -0x1

    .line 84
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x3d

    if-ne v3, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 88
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x4

    div-int/2addr v3, v4

    mul-int/lit8 v3, v3, 0x3

    sub-int/2addr v3, v2

    .line 89
    new-array v2, v3, [B

    move v5, v1

    move v6, v5

    move v7, v6

    move v8, v7

    :goto_1
    if-ge v5, v0, :cond_3

    .line 92
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Lcn/mhook/protect/rt/StrDec;->idx(C)I

    move-result v9

    if-gez v9, :cond_1

    move v9, v1

    :cond_1
    shl-int/lit8 v6, v6, 0x6

    or-int/2addr v6, v9

    add-int/lit8 v9, v7, 0x6

    const/16 v10, 0x8

    if-lt v9, v10, :cond_2

    add-int/lit8 v7, v7, -0x2

    add-int/lit8 v9, v8, 0x1

    shr-int v10, v6, v7

    int-to-byte v10, v10

    .line 98
    aput-byte v10, v2, v8

    move v8, v9

    goto :goto_2

    :cond_2
    move v7, v9

    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    sub-int/2addr v3, v4

    if-gez v3, :cond_4

    return-object p0

    .line 103
    :cond_4
    new-array p0, v4, [B

    .line 104
    invoke-static {v2, v1, p0, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 105
    invoke-static {p0, v3}, Lcn/mhook/protect/rt/StrDec;->keystream([BI)[B

    move-result-object p0

    .line 106
    new-array v0, v3, [B

    :goto_3
    if-ge v1, v3, :cond_5

    add-int/lit8 v4, v1, 0x4

    .line 108
    aget-byte v4, v2, v4

    and-int/lit16 v4, v4, 0xff

    mul-int/lit8 v5, v1, 0x7

    and-int/lit16 v5, v5, 0xff

    sub-int/2addr v4, v5

    and-int/lit16 v4, v4, 0xff

    .line 110
    aget-byte v5, p0, v1

    and-int/lit16 v5, v5, 0xff

    xor-int/2addr v4, v5

    int-to-byte v4, v4

    .line 111
    aput-byte v4, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 113
    :cond_5
    new-instance p0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0
.end method

.method private static idx(C)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x40

    if-ge v0, v1, :cond_1

    .line 117
    sget-object v1, Lcn/mhook/protect/rt/StrDec;->AL:[C

    aget-char v1, v1, v0

    if-ne v1, p0, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static key()[B
    .locals 4

    .line 31
    sget-object v0, Lcn/mhook/protect/rt/StrDec;->K:[B

    if-eqz v0, :cond_0

    return-object v0

    .line 33
    :cond_0
    invoke-static {}, Lcn/mhook/protect/rt/StrDec;->loadKey()[B

    move-result-object v0

    if-nez v0, :cond_2

    const/16 v0, 0x20

    .line 35
    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 36
    sget-object v3, Lcn/mhook/protect/rt/StrDec;->KA:[B

    aget-byte v3, v3, v2

    xor-int/lit8 v3, v3, 0x5a

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    move-object v0, v1

    .line 38
    :cond_2
    sput-object v0, Lcn/mhook/protect/rt/StrDec;->K:[B

    return-object v0
.end method

.method private static keystream([BI)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 122
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const/16 v1, 0x24

    .line 123
    new-array v1, v1, [B

    .line 124
    invoke-static {}, Lcn/mhook/protect/rt/StrDec;->key()[B

    move-result-object v2

    const/4 v3, 0x0

    const/16 v4, 0x20

    invoke-static {v2, v3, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v2, 0x4

    .line 125
    invoke-static {p0, v3, v1, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 126
    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 127
    new-array v1, p1, [B

    move v2, v3

    :goto_0
    if-ge v2, p1, :cond_0

    .line 130
    array-length v4, p0

    sub-int v5, p1, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 131
    invoke-static {p0, v3, v1, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v2, v4

    .line 133
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static loadKey()[B
    .locals 8

    const/4 v0, 0x0

    .line 45
    :try_start_0
    invoke-static {}, Lcn/mhook/protect/rt/StrDec;->app()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 47
    :cond_0
    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "mhook_protect/str.key"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    const/16 v2, 0x20

    .line 48
    new-array v3, v2, [B

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v2, :cond_1

    rsub-int/lit8 v6, v5, 0x20

    .line 50
    invoke-virtual {v1, v3, v5, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_1

    add-int/2addr v5, v6

    goto :goto_0

    .line 51
    :cond_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    if-ge v5, v2, :cond_2

    return-object v0

    :cond_2
    :goto_1
    if-ge v4, v2, :cond_3

    .line 53
    aget-byte v1, v3, v4

    xor-int/lit8 v1, v1, 0x5a

    int-to-byte v1, v1

    aput-byte v1, v3, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    return-object v3

    :catchall_0
    return-object v0
.end method
