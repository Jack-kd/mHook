.class public Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;
.super Ljava/lang/Object;
.source "ApkSignBlockParser.java"


# static fields
.field private static final DSA_SHA_256:I = 0x301

.field private static final ECDSA_SHA_256:I = 0x201

.field private static final ECDSA_SHA_512:I = 0x202

.field private static final PKCS1_SHA_256:I = 0x103

.field private static final PKCS1_SHA_512:I = 0x104

.field private static final PSS_SHA_256:I = 0x101

.field private static final PSS_SHA_512:I = 0x102


# instance fields
.field private data:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->data:Ljava/nio/ByteBuffer;

    return-void
.end method

.method private readAttributes(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 95
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 96
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readLenPrefixData(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 97
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    goto :goto_0

    :cond_0
    return-void
.end method

.method private readCertificates(Ljava/nio/ByteBuffer;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            ")",
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 83
    const-string v0, "X.509"

    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v0

    .line 84
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 85
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 86
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readLenPrefixData(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 87
    new-instance v3, Ljava/io/ByteArrayInputStream;

    .line 88
    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/Buffers;->readBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 87
    invoke-virtual {v0, v3}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v2

    .line 89
    check-cast v2, Ljava/security/cert/X509Certificate;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private readDigests(Ljava/nio/ByteBuffer;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            ")",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/signingv2/Digest;",
            ">;"
        }
    .end annotation

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 73
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 74
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readLenPrefixData(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 75
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    .line 76
    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/Buffers;->readBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object v1

    .line 77
    new-instance v3, Lnet/dongliu/apk/parser/struct/signingv2/Digest;

    invoke-direct {v3, v2, v1}, Lnet/dongliu/apk/parser/struct/signingv2/Digest;-><init>(I[B)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private readLenPrefixData(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 2

    .line 116
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result v0

    .line 117
    invoke-static {p1, v0}, Lnet/dongliu/apk/parser/utils/Buffers;->sliceAndSkip(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method private readSignatures(Ljava/nio/ByteBuffer;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            ")",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/signingv2/Signature;",
            ">;"
        }
    .end annotation

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 104
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 105
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readLenPrefixData(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 106
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    .line 107
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v3, v4}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result v3

    .line 108
    invoke-static {v1, v3}, Lnet/dongliu/apk/parser/utils/Buffers;->readBytes(Ljava/nio/ByteBuffer;I)[B

    move-result-object v1

    .line 109
    new-instance v3, Lnet/dongliu/apk/parser/struct/signingv2/Signature;

    invoke-direct {v3, v2, v1}, Lnet/dongliu/apk/parser/struct/signingv2/Signature;-><init>(I[B)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private readSigningV2(Ljava/nio/ByteBuffer;)Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 54
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readLenPrefixData(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 56
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readLenPrefixData(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 57
    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readLenPrefixData(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 58
    invoke-direct {p0, v1}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readDigests(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v1

    .line 59
    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readLenPrefixData(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 60
    invoke-direct {p0, v2}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readCertificates(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v2

    .line 61
    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readLenPrefixData(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 62
    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readAttributes(Ljava/nio/ByteBuffer;)V

    .line 64
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readLenPrefixData(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 65
    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readSignatures(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object v0

    .line 67
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readLenPrefixData(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 68
    new-instance p1, Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;

    invoke-direct {p1, v1, v2, v0}, Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object p1
.end method


# virtual methods
.method public parse()Lnet/dongliu/apk/parser/struct/signingv2/ApkSigningBlock;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 35
    :cond_0
    :goto_0
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    const/16 v2, 0x8

    if-lt v1, v2, :cond_2

    .line 36
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 37
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v2, v3}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result v2

    const v3, 0x7109871a

    if-ne v1, v3, :cond_1

    .line 39
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->data:Ljava/nio/ByteBuffer;

    invoke-static {v1, v2}, Lnet/dongliu/apk/parser/utils/Buffers;->sliceAndSkip(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 41
    :goto_1
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 42
    invoke-direct {p0, v1}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->readSigningV2(Ljava/nio/ByteBuffer;)Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;

    move-result-object v2

    .line 43
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 47
    :cond_1
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    add-int/2addr v3, v2

    invoke-static {v1, v3}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;I)V

    goto :goto_0

    .line 50
    :cond_2
    new-instance v1, Lnet/dongliu/apk/parser/struct/signingv2/ApkSigningBlock;

    invoke-direct {v1, v0}, Lnet/dongliu/apk/parser/struct/signingv2/ApkSigningBlock;-><init>(Ljava/util/List;)V

    return-object v1
.end method
