.class abstract Lbin/mt/apksign/SignatureAlgorithm;
.super Ljava/lang/Object;
.source "SignatureAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;,
        Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;
    }
.end annotation


# static fields
.field protected static final MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/function/Supplier<",
            "Lbin/mt/apksign/SignatureAlgorithm;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final ONE_MB:I = 0x100000


# instance fields
.field protected digest:[B

.field protected signature:[B


# direct methods
.method static bridge synthetic -$$Nest$smgetChunkCount(J)I
    .locals 0

    invoke-static {p0, p1}, Lbin/mt/apksign/SignatureAlgorithm;->getChunkCount(J)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smupdateChunkContentDigest(Ljava/security/MessageDigest;Lbin/mt/apksign/data/DataSource;Ljava/io/OutputStream;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lbin/mt/apksign/SignatureAlgorithm;->updateChunkContentDigest(Ljava/security/MessageDigest;Lbin/mt/apksign/data/DataSource;Ljava/io/OutputStream;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 18
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lbin/mt/apksign/SignatureAlgorithm;->MAP:Ljava/util/Map;

    const/16 v1, 0x101

    .line 24
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x102

    .line 25
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x103

    .line 26
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x104

    .line 27
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x201

    .line 28
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda4;

    invoke-direct {v2}, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x202

    .line 29
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda5;

    invoke-direct {v2}, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x301

    .line 30
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x421

    .line 31
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda7;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x423

    .line 32
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda8;

    invoke-direct {v2}, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda8;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x425

    .line 33
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda9;

    invoke-direct {v2}, Lbin/mt/apksign/SignatureAlgorithm$$ExternalSyntheticLambda9;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static DSA_WITH_SHA256()Lbin/mt/apksign/SignatureAlgorithm;
    .locals 6

    .line 83
    new-instance v0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;

    const-string v4, "SHA256withDSA"

    const/4 v5, 0x0

    const/16 v1, 0x301

    const-string v2, "SHA-256"

    const-string v3, "DSA"

    invoke-direct/range {v0 .. v5}, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V

    return-object v0
.end method

.method static ECDSA_WITH_SHA256()Lbin/mt/apksign/SignatureAlgorithm;
    .locals 6

    .line 75
    new-instance v0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;

    const-string v4, "SHA256withECDSA"

    const/4 v5, 0x0

    const/16 v1, 0x201

    const-string v2, "SHA-256"

    const-string v3, "EC"

    invoke-direct/range {v0 .. v5}, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V

    return-object v0
.end method

.method static ECDSA_WITH_SHA512()Lbin/mt/apksign/SignatureAlgorithm;
    .locals 6

    .line 79
    new-instance v0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;

    const-string v4, "SHA512withECDSA"

    const/4 v5, 0x0

    const/16 v1, 0x202

    const-string v2, "SHA-256"

    const-string v3, "EC"

    invoke-direct/range {v0 .. v5}, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V

    return-object v0
.end method

.method static RSA_PKCS1_V1_5_WITH_SHA256()Lbin/mt/apksign/SignatureAlgorithm;
    .locals 6

    .line 67
    new-instance v0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;

    const-string v4, "SHA256withRSA"

    const/4 v5, 0x0

    const/16 v1, 0x103

    const-string v2, "SHA-256"

    const-string v3, "RSA"

    invoke-direct/range {v0 .. v5}, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V

    return-object v0
.end method

.method static RSA_PKCS1_V1_5_WITH_SHA512()Lbin/mt/apksign/SignatureAlgorithm;
    .locals 6

    .line 71
    new-instance v0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;

    const-string v4, "SHA512withRSA"

    const/4 v5, 0x0

    const/16 v1, 0x104

    const-string v2, "SHA-512"

    const-string v3, "RSA"

    invoke-direct/range {v0 .. v5}, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V

    return-object v0
.end method

.method static RSA_PSS_WITH_SHA256()Lbin/mt/apksign/SignatureAlgorithm;
    .locals 7

    .line 57
    new-instance v0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;

    new-instance v1, Ljava/security/spec/PSSParameterSpec;

    sget-object v4, Ljava/security/spec/MGF1ParameterSpec;->SHA256:Ljava/security/spec/MGF1ParameterSpec;

    const/16 v5, 0x20

    const/4 v6, 0x1

    const-string v2, "SHA-256"

    const-string v3, "MGF1"

    invoke-direct/range {v1 .. v6}, Ljava/security/spec/PSSParameterSpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;II)V

    const/16 v2, 0x101

    move-object v5, v1

    move v1, v2

    const-string v2, "SHA-256"

    const-string v3, "RSA"

    const-string v4, "SHA256withRSA/PSS"

    invoke-direct/range {v0 .. v5}, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V

    return-object v0
.end method

.method static RSA_PSS_WITH_SHA512()Lbin/mt/apksign/SignatureAlgorithm;
    .locals 7

    .line 62
    new-instance v0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;

    new-instance v1, Ljava/security/spec/PSSParameterSpec;

    sget-object v4, Ljava/security/spec/MGF1ParameterSpec;->SHA512:Ljava/security/spec/MGF1ParameterSpec;

    const/16 v5, 0x40

    const/4 v6, 0x1

    const-string v2, "SHA-512"

    const-string v3, "MGF1"

    invoke-direct/range {v1 .. v6}, Ljava/security/spec/PSSParameterSpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;II)V

    const/16 v2, 0x102

    move-object v5, v1

    move v1, v2

    const-string v2, "SHA-512"

    const-string v3, "RSA"

    const-string v4, "SHA512withRSA/PSS"

    invoke-direct/range {v0 .. v5}, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V

    return-object v0
.end method

.method static VERITY_DSA_WITH_SHA256()Lbin/mt/apksign/SignatureAlgorithm;
    .locals 5

    .line 95
    new-instance v0, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;

    const-string v1, "SHA256withDSA"

    const/4 v2, 0x0

    const/16 v3, 0x425

    const-string v4, "DSA"

    invoke-direct {v0, v3, v4, v1, v2}, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V

    return-object v0
.end method

.method static VERITY_ECDSA_WITH_SHA256()Lbin/mt/apksign/SignatureAlgorithm;
    .locals 5

    .line 91
    new-instance v0, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;

    const-string v1, "SHA256withECDSA"

    const/4 v2, 0x0

    const/16 v3, 0x423

    const-string v4, "EC"

    invoke-direct {v0, v3, v4, v1, v2}, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V

    return-object v0
.end method

.method static VERITY_RSA_PKCS1_V1_5_WITH_SHA256()Lbin/mt/apksign/SignatureAlgorithm;
    .locals 5

    .line 87
    new-instance v0, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;

    const-string v1, "SHA256withRSA"

    const/4 v2, 0x0

    const/16 v3, 0x421

    const-string v4, "RSA"

    invoke-direct {v0, v3, v4, v1, v2}, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V

    return-object v0
.end method

.method static findByAlgorithmId(I)Lbin/mt/apksign/SignatureAlgorithm;
    .locals 1

    .line 49
    sget-object v0, Lbin/mt/apksign/SignatureAlgorithm;->MAP:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/function/Supplier;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 53
    :cond_0
    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lbin/mt/apksign/SignatureAlgorithm;

    return-object p0
.end method

.method static getByAlgorithmId(I)Lbin/mt/apksign/SignatureAlgorithm;
    .locals 3

    .line 41
    sget-object v0, Lbin/mt/apksign/SignatureAlgorithm;->MAP:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/function/Supplier;

    if-eqz v0, :cond_0

    .line 45
    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lbin/mt/apksign/SignatureAlgorithm;

    return-object p0

    .line 43
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported signature algorithm id: 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static getChunkCount(J)I
    .locals 2

    const-wide/32 v0, 0xfffff

    add-long/2addr p0, v0

    const-wide/32 v0, 0x100000

    .line 120
    div-long/2addr p0, v0

    long-to-int p0, p0

    return p0
.end method

.method static isAlgorithmIdSupported(I)Z
    .locals 1

    .line 37
    sget-object v0, Lbin/mt/apksign/SignatureAlgorithm;->MAP:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static updateChunkContentDigest(Ljava/security/MessageDigest;Lbin/mt/apksign/data/DataSource;Ljava/io/OutputStream;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    invoke-interface {p1}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v0

    invoke-static {v0, v1}, Lbin/mt/apksign/SignatureAlgorithm;->getChunkCount(J)I

    move-result v0

    const/4 v1, 0x5

    .line 102
    new-array v1, v1, [B

    const/16 v2, -0x5b

    const/4 v3, 0x0

    .line 103
    aput-byte v2, v1, v3

    :goto_0
    if-ge v3, v0, :cond_0

    .line 105
    invoke-interface {p1}, Lbin/mt/apksign/data/DataSource;->pos()J

    move-result-wide v4

    const-wide/32 v6, 0x100000

    add-long/2addr v6, v4

    .line 106
    invoke-interface {p1}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    sub-long/2addr v6, v4

    long-to-int v2, v6

    const/4 v4, 0x1

    .line 108
    invoke-static {v2, v1, v4}, Lbin/mt/apksign/ByteArrayUtil;->setInt(I[BI)V

    .line 110
    invoke-virtual {p0, v1}, Ljava/security/MessageDigest;->update([B)V

    int-to-long v4, v2

    .line 111
    invoke-interface {p1, p0, v4, v5}, Lbin/mt/apksign/data/DataSource;->copyTo(Ljava/security/MessageDigest;J)V

    .line 113
    invoke-virtual {p0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v2

    .line 115
    invoke-virtual {p2, v2}, Ljava/io/OutputStream;->write([B)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public abstract computeDigest(Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSource;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method computeSignature(Ljava/security/PrivateKey;Ljava/security/PublicKey;[B)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 159
    const-string v0, "Failed to sign using "

    const-string v1, " signature using public key from certificate"

    .line 0
    const-string v2, "Failed to verify generated "

    .line 159
    invoke-virtual {p0}, Lbin/mt/apksign/SignatureAlgorithm;->getSignatureAlgorithm()Ljava/lang/String;

    move-result-object v3

    .line 160
    invoke-virtual {p0}, Lbin/mt/apksign/SignatureAlgorithm;->getSignatureAlgorithmParams()Ljava/security/spec/AlgorithmParameterSpec;

    move-result-object v4

    .line 163
    :try_start_0
    invoke-static {v3}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v5

    .line 164
    invoke-virtual {v5, p1}, Ljava/security/Signature;->initSign(Ljava/security/PrivateKey;)V

    if-eqz v4, :cond_0

    .line 166
    invoke-virtual {v5, v4}, Ljava/security/Signature;->setParameter(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 168
    :cond_0
    invoke-virtual {v5, p3}, Ljava/security/Signature;->update([B)V

    .line 169
    invoke-virtual {v5}, Ljava/security/Signature;->sign()[B

    move-result-object p1
    :try_end_0
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/security/SignatureException; {:try_start_0 .. :try_end_0} :catch_3

    .line 176
    :try_start_1
    invoke-static {v3}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v0

    .line 177
    invoke-virtual {v0, p2}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    if-eqz v4, :cond_1

    .line 179
    invoke-virtual {v0, v4}, Ljava/security/Signature;->setParameter(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 181
    :cond_1
    invoke-virtual {v0, p3}, Ljava/security/Signature;->update([B)V

    .line 182
    invoke-virtual {v0, p1}, Ljava/security/Signature;->verify([B)Z

    move-result p2
    :try_end_1
    .catch Ljava/security/InvalidKeyException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/security/SignatureException; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz p2, :cond_2

    .line 196
    iput-object p1, p0, Lbin/mt/apksign/SignatureAlgorithm;->signature:[B

    return-void

    .line 183
    :cond_2
    :try_start_2
    new-instance p1, Ljava/security/SignatureException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catch Ljava/security/InvalidKeyException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/security/SignatureException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 192
    :goto_0
    new-instance p2, Ljava/security/SignatureException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_2
    move-exception p1

    .line 188
    new-instance p2, Ljava/security/InvalidKeyException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_3
    move-exception p1

    goto :goto_1

    :catch_4
    move-exception p1

    .line 173
    :goto_1
    new-instance p2, Ljava/security/SignatureException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_5
    move-exception p1

    .line 171
    new-instance p2, Ljava/security/InvalidKeyException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public getDigest()[B
    .locals 1

    .line 200
    iget-object v0, p0, Lbin/mt/apksign/SignatureAlgorithm;->digest:[B

    return-object v0
.end method

.method public abstract getId()I
.end method

.method public abstract getKeyAlgorithm()Ljava/lang/String;
.end method

.method public abstract getMinSdkVersion()I
.end method

.method public getSignature()[B
    .locals 1

    .line 204
    iget-object v0, p0, Lbin/mt/apksign/SignatureAlgorithm;->signature:[B

    return-object v0
.end method

.method public abstract getSignatureAlgorithm()Ljava/lang/String;
.end method

.method public abstract getSignatureAlgorithmParams()Ljava/security/spec/AlgorithmParameterSpec;
.end method

.method verifySignature(Ljava/security/PublicKey;[B[B)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 137
    const-string v0, " signature using public key from certificate"

    const-string v1, "Failed to verify generated "

    invoke-virtual {p0}, Lbin/mt/apksign/SignatureAlgorithm;->getSignatureAlgorithm()Ljava/lang/String;

    move-result-object v2

    .line 138
    invoke-virtual {p0}, Lbin/mt/apksign/SignatureAlgorithm;->getSignatureAlgorithmParams()Ljava/security/spec/AlgorithmParameterSpec;

    move-result-object v3

    .line 140
    :try_start_0
    invoke-static {v2}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v4

    .line 141
    invoke-virtual {v4, p1}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    if-eqz v3, :cond_0

    .line 143
    invoke-virtual {v4, v3}, Ljava/security/Signature;->setParameter(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 145
    :cond_0
    invoke-virtual {v4, p2}, Ljava/security/Signature;->update([B)V

    .line 146
    invoke-virtual {v4, p3}, Ljava/security/Signature;->verify([B)Z

    move-result p1
    :try_end_0
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/InvalidAlgorithmParameterException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/SignatureException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 152
    :goto_0
    new-instance p2, Ljava/security/SignatureException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_2
    move-exception p1

    .line 148
    new-instance p2, Ljava/security/InvalidKeyException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method
