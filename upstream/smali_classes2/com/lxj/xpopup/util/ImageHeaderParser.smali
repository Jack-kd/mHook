.class public Lcom/lxj/xpopup/util/ImageHeaderParser;
.super Ljava/lang/Object;
.source "ImageHeaderParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;,
        Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;
    }
.end annotation


# static fields
.field static final EXIF_MAGIC_NUMBER:I = 0xffd8

.field private static final GIF_HEADER:I = 0x474946

.field private static final PNG_HEADER:I = -0x76afb1b9

.field private static final RIFF_HEADER:I = 0x52494646

.field private static final VP8_HEADER:I = 0x56503800

.field private static final VP8_HEADER_MASK:I = -0x100

.field private static final VP8_HEADER_TYPE_EXTENDED:I = 0x58

.field private static final VP8_HEADER_TYPE_LOSSLESS:I = 0x4c

.field private static final VP8_HEADER_TYPE_MASK:I = 0xff

.field private static final WEBP_EXTENDED_ALPHA_FLAG:I = 0x10

.field private static final WEBP_HEADER:I = 0x57454250

.field private static final WEBP_LOSSLESS_ALPHA_FLAG:I = 0x8


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static getImageType(Ljava/io/InputStream;)Lcom/lxj/xpopup/enums/ImageType;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    new-instance v0, Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;-><init>(Ljava/io/InputStream;)V

    .line 39
    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getUInt16()I

    move-result v1

    const v2, 0xffd8

    if-ne v1, v2, :cond_0

    .line 43
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->JPEG:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    :cond_0
    shl-int/lit8 v1, v1, 0x10

    const/high16 v2, -0x10000

    and-int/2addr v1, v2

    .line 46
    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getUInt16()I

    move-result v3

    const v4, 0xffff

    and-int/2addr v3, v4

    or-int/2addr v1, v3

    const v3, -0x76afb1b9

    if-ne v1, v3, :cond_2

    const-wide/16 v1, 0x15

    .line 51
    invoke-interface {v0, v1, v2}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->skip(J)J

    .line 52
    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getByte()I

    move-result p0

    const/4 v0, 0x3

    if-lt p0, v0, :cond_1

    .line 54
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->PNG_A:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    :cond_1
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->PNG:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    :cond_2
    shr-int/lit8 v3, v1, 0x8

    const v5, 0x474946

    if-ne v3, v5, :cond_3

    .line 59
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->GIF:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    :cond_3
    const v3, 0x52494646

    if-eq v1, v3, :cond_4

    .line 65
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->UNKNOWN:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    :cond_4
    const-wide/16 v5, 0x4

    .line 68
    invoke-interface {v0, v5, v6}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->skip(J)J

    .line 70
    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getUInt16()I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    and-int/2addr v1, v2

    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getUInt16()I

    move-result v3

    and-int/2addr v3, v4

    or-int/2addr v1, v3

    const v3, 0x57454250

    if-eq v1, v3, :cond_5

    .line 72
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->UNKNOWN:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    .line 75
    :cond_5
    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getUInt16()I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    and-int/2addr v1, v2

    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getUInt16()I

    move-result v2

    and-int/2addr v2, v4

    or-int/2addr v1, v2

    and-int/lit16 v2, v1, -0x100

    const v3, 0x56503800

    if-eq v2, v3, :cond_6

    .line 77
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->UNKNOWN:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    :cond_6
    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0x58

    if-ne v1, v2, :cond_8

    .line 81
    invoke-interface {v0, v5, v6}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->skip(J)J

    .line 82
    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getByte()I

    move-result p0

    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_7

    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->WEBP_A:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    :cond_7
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->WEBP:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    :cond_8
    const/16 v2, 0x4c

    if-ne v1, v2, :cond_a

    .line 87
    invoke-interface {v0, v5, v6}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->skip(J)J

    .line 88
    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getByte()I

    move-result p0

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_9

    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->WEBP_A:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    :cond_9
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->WEBP:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    .line 90
    :cond_a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 91
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->WEBP:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0
.end method
