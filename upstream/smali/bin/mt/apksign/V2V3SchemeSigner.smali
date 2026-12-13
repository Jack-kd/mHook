.class public Lbin/mt/apksign/V2V3SchemeSigner;
.super Ljava/lang/Object;
.source "V2V3SchemeSigner.java"


# static fields
.field private static final ANDROID_COMMON_PAGE_ALIGNMENT_BYTES:I = 0x1000

.field private static final APK_SIGNATURE_SCHEME_V2_BLOCK_ID:I = 0x7109871a

.field private static final APK_SIGNATURE_SCHEME_V3_BLOCK_ID:I = -0xfac9740

.field private static final VERITY_PADDING_BLOCK_ID:I = 0x42726577


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static varargs concat([[B)[B
    .locals 7

    .line 218
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_0

    aget-object v4, p0, v2

    .line 219
    array-length v4, v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 221
    :cond_0
    new-array v0, v3, [B

    .line 223
    array-length v2, p0

    move v3, v1

    move v4, v3

    :goto_1
    if-ge v3, v2, :cond_1

    aget-object v5, p0, v3

    .line 224
    array-length v6, v5

    invoke-static {v5, v1, v0, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 225
    array-length v5, v5

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    return-object v0
.end method

.method private static encodeAdditionalPart()[B
    .locals 1

    const/4 v0, 0x4

    .line 287
    new-array v0, v0, [B

    return-object v0
.end method

.method private static varargs encodeCertificatePart([Ljava/security/cert/X509Certificate;)[B
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateEncodingException;
        }
    .end annotation

    .line 249
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 251
    array-length v1, p0

    const/4 v2, 0x4

    const/4 v3, 0x0

    move v5, v2

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    aget-object v6, p0, v4

    .line 252
    invoke-virtual {v6}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object v6

    .line 253
    array-length v7, v6

    add-int/2addr v7, v2

    add-int/2addr v5, v7

    .line 254
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 256
    :cond_0
    new-array p0, v5, [B

    sub-int/2addr v5, v2

    .line 257
    invoke-static {v5, p0, v3}, Lbin/mt/apksign/ByteArrayUtil;->setInt(I[BI)V

    .line 259
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v1, v2

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 260
    array-length v5, v4

    invoke-static {v5, p0, v1}, Lbin/mt/apksign/ByteArrayUtil;->setInt(I[BI)V

    add-int/2addr v1, v2

    .line 262
    array-length v5, v4

    invoke-static {v4, v3, p0, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 263
    array-length v4, v4

    add-int/2addr v1, v4

    goto :goto_1

    :cond_1
    return-object p0
.end method

.method private static encodeDigestPart(Ljava/util/Collection;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lbin/mt/apksign/SignatureAlgorithm;",
            ">;)[B"
        }
    .end annotation

    .line 231
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 233
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x4

    move v2, v1

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lbin/mt/apksign/SignatureAlgorithm;

    .line 234
    invoke-virtual {v3}, Lbin/mt/apksign/SignatureAlgorithm;->getId()I

    move-result v4

    invoke-virtual {v3}, Lbin/mt/apksign/SignatureAlgorithm;->getDigest()[B

    move-result-object v3

    invoke-static {v4, v3}, Lbin/mt/apksign/V2V3SchemeSigner;->encodeIdWithPrefixLengthData(I[B)[B

    move-result-object v3

    .line 235
    array-length v4, v3

    add-int/2addr v2, v4

    .line 236
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 238
    :cond_0
    new-array p0, v2, [B

    sub-int/2addr v2, v1

    const/4 v3, 0x0

    .line 239
    invoke-static {v2, p0, v3}, Lbin/mt/apksign/ByteArrayUtil;->setInt(I[BI)V

    .line 241
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 242
    array-length v4, v2

    invoke-static {v2, v3, p0, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 243
    array-length v2, v2

    add-int/2addr v1, v2

    goto :goto_1

    :cond_1
    return-object p0
.end method

.method private static encodeIdWithPrefixLengthData(I[B)[B
    .locals 5

    .line 291
    array-length v0, p1

    const/16 v1, 0xc

    add-int/2addr v0, v1

    new-array v0, v0, [B

    .line 292
    array-length v2, p1

    const/16 v3, 0x8

    add-int/2addr v2, v3

    const/4 v4, 0x0

    invoke-static {v2, v0, v4}, Lbin/mt/apksign/ByteArrayUtil;->setInt(I[BI)V

    const/4 v2, 0x4

    .line 293
    invoke-static {p0, v0, v2}, Lbin/mt/apksign/ByteArrayUtil;->setInt(I[BI)V

    .line 294
    array-length p0, p1

    invoke-static {p0, v0, v3}, Lbin/mt/apksign/ByteArrayUtil;->setInt(I[BI)V

    .line 295
    array-length p0, p1

    invoke-static {p1, v4, v0, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private static encodePublicKey(Ljava/security/PublicKey;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 338
    const-string v0, " of class "

    const-string v1, "Failed to obtain X.509 encoded form of public key "

    .line 339
    :try_start_0
    invoke-interface {p0}, Ljava/security/PublicKey;->getAlgorithm()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v2

    const-class v3, Ljava/security/spec/X509EncodedKeySpec;

    .line 340
    invoke-virtual {v2, p0, v3}, Ljava/security/KeyFactory;->getKeySpec(Ljava/security/Key;Ljava/lang/Class;)Ljava/security/spec/KeySpec;

    move-result-object v2

    check-cast v2, Ljava/security/spec/X509EncodedKeySpec;

    .line 341
    invoke-virtual {v2}, Ljava/security/spec/X509EncodedKeySpec;->getEncoded()[B

    move-result-object v2
    :try_end_0
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_0

    .line 348
    array-length v3, v2

    if-eqz v3, :cond_0

    return-object v2

    .line 349
    :cond_0
    new-instance v2, Ljava/security/InvalidKeyException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 351
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v2

    :catch_0
    move-exception v2

    .line 343
    new-instance v3, Ljava/security/InvalidKeyException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 345
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v3, p0, v2}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private static encodeSignature(Ljava/util/Collection;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lbin/mt/apksign/SignatureAlgorithm;",
            ">;)[B"
        }
    .end annotation

    .line 269
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 271
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lbin/mt/apksign/SignatureAlgorithm;

    .line 272
    invoke-virtual {v3}, Lbin/mt/apksign/SignatureAlgorithm;->getId()I

    move-result v4

    invoke-virtual {v3}, Lbin/mt/apksign/SignatureAlgorithm;->getSignature()[B

    move-result-object v3

    invoke-static {v4, v3}, Lbin/mt/apksign/V2V3SchemeSigner;->encodeIdWithPrefixLengthData(I[B)[B

    move-result-object v3

    .line 273
    array-length v4, v3

    add-int/2addr v2, v4

    .line 274
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 276
    :cond_0
    new-array p0, v2, [B

    .line 278
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 279
    array-length v4, v3

    invoke-static {v3, v1, p0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 280
    array-length v3, v3

    add-int/2addr v2, v3

    goto :goto_1

    :cond_1
    return-object p0
.end method

.method private static getPaddingSize(JI)I
    .locals 2

    int-to-long v0, p2

    .line 300
    rem-long/2addr p0, v0

    long-to-int p0, p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    sub-int/2addr p2, p0

    return p2
.end method

.method private static getSuggestedSignatureAlgorithms(Ljava/security/PublicKey;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/security/PublicKey;",
            ")",
            "Ljava/util/List<",
            "Lbin/mt/apksign/SignatureAlgorithm;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 307
    invoke-interface {p0}, Ljava/security/PublicKey;->getAlgorithm()Ljava/lang/String;

    move-result-object v0

    .line 308
    const-string v1, "RSA"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eqz v1, :cond_1

    .line 309
    check-cast p0, Ljava/security/interfaces/RSAKey;

    invoke-interface {p0}, Ljava/security/interfaces/RSAKey;->getModulus()Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigInteger;->bitLength()I

    move-result p0

    const/16 v0, 0xc00

    if-gt p0, v0, :cond_0

    .line 311
    new-array p0, v4, [Lbin/mt/apksign/SignatureAlgorithm;

    .line 312
    invoke-static {}, Lbin/mt/apksign/SignatureAlgorithm;->RSA_PKCS1_V1_5_WITH_SHA256()Lbin/mt/apksign/SignatureAlgorithm;

    move-result-object v0

    aput-object v0, p0, v3

    .line 313
    invoke-static {}, Lbin/mt/apksign/SignatureAlgorithm;->VERITY_RSA_PKCS1_V1_5_WITH_SHA256()Lbin/mt/apksign/SignatureAlgorithm;

    move-result-object v0

    aput-object v0, p0, v2

    .line 311
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 317
    :cond_0
    invoke-static {}, Lbin/mt/apksign/SignatureAlgorithm;->RSA_PKCS1_V1_5_WITH_SHA512()Lbin/mt/apksign/SignatureAlgorithm;

    move-result-object p0

    .line 316
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 320
    :cond_1
    const-string p0, "DSA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 321
    new-array p0, v4, [Lbin/mt/apksign/SignatureAlgorithm;

    .line 322
    invoke-static {}, Lbin/mt/apksign/SignatureAlgorithm;->DSA_WITH_SHA256()Lbin/mt/apksign/SignatureAlgorithm;

    move-result-object v0

    aput-object v0, p0, v3

    .line 323
    invoke-static {}, Lbin/mt/apksign/SignatureAlgorithm;->VERITY_DSA_WITH_SHA256()Lbin/mt/apksign/SignatureAlgorithm;

    move-result-object v0

    aput-object v0, p0, v2

    .line 321
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 325
    :cond_2
    const-string p0, "EC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 326
    new-array p0, v4, [Lbin/mt/apksign/SignatureAlgorithm;

    .line 327
    invoke-static {}, Lbin/mt/apksign/SignatureAlgorithm;->ECDSA_WITH_SHA256()Lbin/mt/apksign/SignatureAlgorithm;

    move-result-object v0

    aput-object v0, p0, v3

    .line 328
    invoke-static {}, Lbin/mt/apksign/SignatureAlgorithm;->VERITY_ECDSA_WITH_SHA256()Lbin/mt/apksign/SignatureAlgorithm;

    move-result-object v0

    aput-object v0, p0, v2

    .line 326
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 331
    :cond_3
    new-instance p0, Ljava/security/InvalidKeyException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported key algorithm: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static sign(Ljava/io/File;Lbin/mt/apksign/key/SignatureKey;ZZ)V
    .locals 32
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p2, :cond_1

    if-eqz p3, :cond_0

    goto :goto_0

    .line 35
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    .line 38
    :cond_1
    :goto_0
    invoke-interface/range {p1 .. p1}, Lbin/mt/apksign/key/SignatureKey;->getCertificate()Ljava/security/cert/X509Certificate;

    move-result-object v0

    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v0

    .line 41
    invoke-static {v0}, Lbin/mt/apksign/V2V3SchemeSigner;->getSuggestedSignatureAlgorithms(Ljava/security/PublicKey;)Ljava/util/List;

    move-result-object v1

    .line 43
    const-string v2, "rw"

    move-object/from16 v3, p0

    invoke-static {v3, v2}, Lbin/io/RandomAccessFactory;->from(Ljava/io/File;Ljava/lang/String;)Lbin/io/RandomAccessFile;

    move-result-object v2

    .line 44
    :try_start_0
    new-instance v3, Lbin/mt/apksign/ZipBuffer;

    invoke-direct {v3, v2}, Lbin/mt/apksign/ZipBuffer;-><init>(Lbin/io/RandomAccessFile;)V

    .line 48
    invoke-virtual {v3}, Lbin/mt/apksign/ZipBuffer;->getEntriesDataSizeBytes()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    invoke-static {v2, v6, v7, v4, v5}, Lbin/mt/apksign/data/DataSources;->fromFile(Lbin/io/RandomAccessFile;JJ)Lbin/mt/apksign/data/DataSource;

    move-result-object v4

    const/16 v5, 0x1000

    .line 49
    invoke-interface {v4, v5}, Lbin/mt/apksign/data/DataSource;->align(I)Lbin/mt/apksign/data/DataSource;

    move-result-object v4

    .line 51
    invoke-virtual {v3}, Lbin/mt/apksign/ZipBuffer;->getCentralDirectoryOffset()J

    move-result-wide v6

    .line 52
    invoke-virtual {v3}, Lbin/mt/apksign/ZipBuffer;->getCentralDirectorySizeBytes()J

    move-result-wide v8

    .line 53
    invoke-static {v2, v6, v7, v8, v9}, Lbin/mt/apksign/data/DataSources;->fromFile(Lbin/io/RandomAccessFile;JJ)Lbin/mt/apksign/data/DataSource;

    move-result-object v6

    invoke-interface {v6}, Lbin/mt/apksign/data/DataSource;->toMemory()Lbin/mt/apksign/data/ByteArrayDataSource;

    move-result-object v6

    .line 55
    invoke-virtual {v3}, Lbin/mt/apksign/ZipBuffer;->getEocdOffset()J

    move-result-wide v7

    .line 56
    invoke-virtual {v3}, Lbin/mt/apksign/ZipBuffer;->length()J

    move-result-wide v9

    sub-long/2addr v9, v7

    .line 57
    invoke-static {v2, v7, v8, v9, v10}, Lbin/mt/apksign/data/DataSources;->fromFile(Lbin/io/RandomAccessFile;JJ)Lbin/mt/apksign/data/DataSource;

    move-result-object v7

    invoke-interface {v7}, Lbin/mt/apksign/data/DataSource;->toMemory()Lbin/mt/apksign/data/ByteArrayDataSource;

    move-result-object v7

    .line 58
    invoke-virtual {v3}, Lbin/mt/apksign/ZipBuffer;->getCentralDirectoryOffset()J

    move-result-wide v8

    invoke-interface {v4}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v10

    sub-long/2addr v8, v10

    long-to-int v8, v8

    const/16 v9, 0x10

    if-eqz v8, :cond_2

    .line 61
    invoke-virtual {v7}, Lbin/mt/apksign/data/ByteArrayDataSource;->getBuffer()[B

    move-result-object v10

    .line 62
    invoke-virtual {v7}, Lbin/mt/apksign/data/ByteArrayDataSource;->getStart()I

    move-result v11

    add-int/2addr v11, v9

    .line 63
    invoke-static {v10, v11}, Lbin/mt/apksign/ByteArrayUtil;->readUInt([BI)J

    move-result-wide v12

    int-to-long v14, v8

    sub-long/2addr v12, v14

    .line 65
    invoke-static {v12, v13, v10, v11}, Lbin/mt/apksign/ByteArrayUtil;->setUInt(J[BI)V

    .line 69
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v10, 0x0

    move v11, v10

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    const/4 v13, 0x1

    if-eqz v12, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lbin/mt/apksign/SignatureAlgorithm;

    if-eqz v11, :cond_3

    const/4 v11, 0x3

    .line 71
    new-array v11, v11, [Lbin/mt/apksign/data/DataSource;

    aput-object v4, v11, v10

    aput-object v6, v11, v13

    const/4 v14, 0x2

    aput-object v7, v11, v14

    invoke-static {v11}, Lbin/mt/apksign/data/DataSources;->reset([Lbin/mt/apksign/data/DataSource;)V

    .line 72
    :cond_3
    invoke-virtual {v12, v4, v6, v7}, Lbin/mt/apksign/SignatureAlgorithm;->computeDigest(Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSource;)V

    move v11, v13

    goto :goto_1

    :cond_4
    const/4 v4, 0x4

    if-eqz p2, :cond_6

    .line 80
    invoke-static {v1}, Lbin/mt/apksign/V2V3SchemeSigner;->encodeDigestPart(Ljava/util/Collection;)[B

    move-result-object v11

    new-array v12, v13, [Ljava/security/cert/X509Certificate;

    .line 81
    invoke-interface/range {p1 .. p1}, Lbin/mt/apksign/key/SignatureKey;->getCertificate()Ljava/security/cert/X509Certificate;

    move-result-object v14

    aput-object v14, v12, v10

    invoke-static {v12}, Lbin/mt/apksign/V2V3SchemeSigner;->encodeCertificatePart([Ljava/security/cert/X509Certificate;)[B

    move-result-object v12

    .line 82
    invoke-static {}, Lbin/mt/apksign/V2V3SchemeSigner;->encodeAdditionalPart()[B

    move-result-object v14

    new-array v15, v4, [B

    filled-new-array {v11, v12, v14, v15}, [[B

    move-result-object v11

    .line 79
    invoke-static {v11}, Lbin/mt/apksign/V2V3SchemeSigner;->concat([[B)[B

    move-result-object v11

    .line 85
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_5

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lbin/mt/apksign/SignatureAlgorithm;

    .line 86
    invoke-interface/range {p1 .. p1}, Lbin/mt/apksign/key/SignatureKey;->getPrivateKey()Ljava/security/PrivateKey;

    move-result-object v15

    invoke-virtual {v14, v15, v0, v11}, Lbin/mt/apksign/SignatureAlgorithm;->computeSignature(Ljava/security/PrivateKey;Ljava/security/PublicKey;[B)V

    goto :goto_2

    .line 88
    :cond_5
    invoke-static {v1}, Lbin/mt/apksign/V2V3SchemeSigner;->encodeSignature(Ljava/util/Collection;)[B

    move-result-object v12

    .line 89
    invoke-static {v0}, Lbin/mt/apksign/V2V3SchemeSigner;->encodePublicKey(Ljava/security/PublicKey;)[B

    move-result-object v14

    .line 90
    array-length v15, v11

    move/from16 p0, v4

    array-length v4, v12

    add-int/2addr v15, v4

    array-length v4, v14

    add-int/2addr v15, v4

    add-int/lit8 v4, v15, 0xc

    add-int/2addr v15, v9

    .line 92
    invoke-static {v15}, Lbin/mt/apksign/ByteArrayUtil;->intToBytes(I)[B

    move-result-object v15

    .line 93
    invoke-static {v4}, Lbin/mt/apksign/ByteArrayUtil;->intToBytes(I)[B

    move-result-object v4

    array-length v8, v11

    .line 94
    invoke-static {v8}, Lbin/mt/apksign/ByteArrayUtil;->intToBytes(I)[B

    move-result-object v16

    array-length v8, v12

    .line 96
    invoke-static {v8}, Lbin/mt/apksign/ByteArrayUtil;->intToBytes(I)[B

    move-result-object v18

    array-length v8, v14

    .line 98
    invoke-static {v8}, Lbin/mt/apksign/ByteArrayUtil;->intToBytes(I)[B

    move-result-object v20

    move-object/from16 v17, v11

    move-object/from16 v19, v12

    move-object/from16 v21, v14

    move-object v14, v15

    move-object v15, v4

    filled-new-array/range {v14 .. v21}, [[B

    move-result-object v4

    .line 91
    invoke-static {v4}, Lbin/mt/apksign/V2V3SchemeSigner;->concat([[B)[B

    move-result-object v4

    goto :goto_3

    :cond_6
    move/from16 p0, v4

    const/4 v4, 0x0

    :goto_3
    if-eqz p3, :cond_8

    .line 104
    invoke-static {v1}, Lbin/mt/apksign/V2V3SchemeSigner;->encodeDigestPart(Ljava/util/Collection;)[B

    move-result-object v8

    new-array v11, v13, [Ljava/security/cert/X509Certificate;

    .line 105
    invoke-interface/range {p1 .. p1}, Lbin/mt/apksign/key/SignatureKey;->getCertificate()Ljava/security/cert/X509Certificate;

    move-result-object v12

    aput-object v12, v11, v10

    invoke-static {v11}, Lbin/mt/apksign/V2V3SchemeSigner;->encodeCertificatePart([Ljava/security/cert/X509Certificate;)[B

    move-result-object v11

    const/16 v12, 0x1c

    .line 106
    invoke-static {v12}, Lbin/mt/apksign/ByteArrayUtil;->intToBytes(I)[B

    move-result-object v13

    const v14, 0x7fffffff

    .line 107
    invoke-static {v14}, Lbin/mt/apksign/ByteArrayUtil;->intToBytes(I)[B

    move-result-object v15

    move/from16 v16, v12

    .line 108
    invoke-static {}, Lbin/mt/apksign/V2V3SchemeSigner;->encodeAdditionalPart()[B

    move-result-object v12

    filled-new-array {v8, v11, v13, v15, v12}, [[B

    move-result-object v8

    .line 103
    invoke-static {v8}, Lbin/mt/apksign/V2V3SchemeSigner;->concat([[B)[B

    move-result-object v8

    .line 110
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lbin/mt/apksign/SignatureAlgorithm;

    .line 111
    invoke-interface/range {p1 .. p1}, Lbin/mt/apksign/key/SignatureKey;->getPrivateKey()Ljava/security/PrivateKey;

    move-result-object v13

    invoke-virtual {v12, v13, v0, v8}, Lbin/mt/apksign/SignatureAlgorithm;->computeSignature(Ljava/security/PrivateKey;Ljava/security/PublicKey;[B)V

    goto :goto_4

    .line 113
    :cond_7
    invoke-static {v1}, Lbin/mt/apksign/V2V3SchemeSigner;->encodeSignature(Ljava/util/Collection;)[B

    move-result-object v1

    .line 114
    invoke-static {v0}, Lbin/mt/apksign/V2V3SchemeSigner;->encodePublicKey(Ljava/security/PublicKey;)[B

    move-result-object v0

    .line 115
    array-length v11, v8

    array-length v12, v1

    add-int/2addr v11, v12

    array-length v12, v0

    add-int/2addr v11, v12

    add-int/lit8 v12, v11, 0x14

    add-int/lit8 v11, v11, 0x18

    .line 117
    invoke-static {v11}, Lbin/mt/apksign/ByteArrayUtil;->intToBytes(I)[B

    move-result-object v22

    .line 118
    invoke-static {v12}, Lbin/mt/apksign/ByteArrayUtil;->intToBytes(I)[B

    move-result-object v23

    array-length v11, v8

    .line 119
    invoke-static {v11}, Lbin/mt/apksign/ByteArrayUtil;->intToBytes(I)[B

    move-result-object v24

    .line 121
    invoke-static/range {v16 .. v16}, Lbin/mt/apksign/ByteArrayUtil;->intToBytes(I)[B

    move-result-object v26

    .line 122
    invoke-static {v14}, Lbin/mt/apksign/ByteArrayUtil;->intToBytes(I)[B

    move-result-object v27

    array-length v11, v1

    .line 123
    invoke-static {v11}, Lbin/mt/apksign/ByteArrayUtil;->intToBytes(I)[B

    move-result-object v28

    array-length v11, v0

    .line 125
    invoke-static {v11}, Lbin/mt/apksign/ByteArrayUtil;->intToBytes(I)[B

    move-result-object v30

    move-object/from16 v31, v0

    move-object/from16 v29, v1

    move-object/from16 v25, v8

    filled-new-array/range {v22 .. v31}, [[B

    move-result-object v0

    .line 116
    invoke-static {v0}, Lbin/mt/apksign/V2V3SchemeSigner;->concat([[B)[B

    move-result-object v0

    goto :goto_5

    :cond_8
    const/4 v0, 0x0

    :goto_5
    const/16 v1, 0xc

    if-nez p2, :cond_9

    move v8, v10

    goto :goto_6

    .line 130
    :cond_9
    array-length v8, v4

    add-int/2addr v8, v1

    :goto_6
    if-nez p3, :cond_a

    move v11, v10

    goto :goto_7

    .line 131
    :cond_a
    array-length v11, v0

    add-int/2addr v11, v1

    :goto_7
    const/16 v12, 0x8

    add-int/2addr v8, v12

    add-int/2addr v8, v11

    add-int/lit8 v8, v8, 0x18

    .line 134
    rem-int/lit16 v11, v8, 0x1000

    if-eqz v11, :cond_c

    .line 135
    rem-int/lit16 v11, v8, 0x1000

    rsub-int v13, v11, 0x1000

    if-ge v13, v1, :cond_b

    rsub-int v13, v11, 0x2000

    .line 140
    :cond_b
    new-array v1, v13, [B

    add-int/lit8 v11, v13, -0x8

    int-to-long v14, v11

    .line 141
    invoke-static {v14, v15, v1, v10}, Lbin/mt/apksign/ByteArrayUtil;->setLong(J[BI)V

    const v11, 0x42726577

    .line 142
    invoke-static {v11, v1, v12}, Lbin/mt/apksign/ByteArrayUtil;->setInt(I[BI)V

    add-int/2addr v8, v13

    goto :goto_8

    :cond_c
    const/4 v1, 0x0

    .line 145
    :goto_8
    new-array v11, v8, [B

    int-to-long v13, v8

    const-wide/16 v15, 0x8

    sub-long/2addr v13, v15

    .line 150
    invoke-static {v13, v14, v11, v10}, Lbin/mt/apksign/ByteArrayUtil;->setLong(J[BI)V

    if-eqz p2, :cond_d

    .line 155
    array-length v15, v4

    add-int/lit8 v15, v15, 0x4

    move-object/from16 v17, v6

    int-to-long v5, v15

    invoke-static {v5, v6, v11, v12}, Lbin/mt/apksign/ByteArrayUtil;->setLong(J[BI)V

    const v5, 0x7109871a

    .line 159
    invoke-static {v5, v11, v9}, Lbin/mt/apksign/ByteArrayUtil;->setInt(I[BI)V

    .line 163
    array-length v5, v4

    const/16 v6, 0x14

    invoke-static {v4, v10, v11, v6, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 164
    array-length v4, v4

    add-int v12, v6, v4

    goto :goto_9

    :cond_d
    move-object/from16 v17, v6

    :goto_9
    if-eqz p3, :cond_e

    .line 169
    array-length v4, v0

    add-int/lit8 v4, v4, 0x4

    int-to-long v4, v4

    invoke-static {v4, v5, v11, v12}, Lbin/mt/apksign/ByteArrayUtil;->setLong(J[BI)V

    add-int/lit8 v4, v12, 0x8

    const v5, -0xfac9740

    .line 173
    invoke-static {v5, v11, v4}, Lbin/mt/apksign/ByteArrayUtil;->setInt(I[BI)V

    add-int/lit8 v12, v12, 0xc

    .line 177
    array-length v4, v0

    invoke-static {v0, v10, v11, v12, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 178
    array-length v0, v0

    add-int/2addr v12, v0

    :cond_e
    if-eqz v1, :cond_f

    .line 183
    array-length v0, v1

    invoke-static {v1, v10, v11, v12, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 184
    array-length v0, v1

    add-int/2addr v12, v0

    .line 187
    :cond_f
    invoke-static {v13, v14, v11, v12}, Lbin/mt/apksign/ByteArrayUtil;->setLong(J[BI)V

    add-int/lit8 v0, v12, 0x8

    const-wide v4, 0x20676953204b5041L

    .line 190
    invoke-static {v4, v5, v11, v0}, Lbin/mt/apksign/ByteArrayUtil;->setLong(J[BI)V

    add-int/lit8 v0, v12, 0x10

    const-wide v4, 0x3234206b636f6c42L    # 7.465385175170059E-67

    .line 193
    invoke-static {v4, v5, v11, v0}, Lbin/mt/apksign/ByteArrayUtil;->setLong(J[BI)V

    add-int/lit8 v12, v12, 0x18

    if-ne v12, v8, :cond_12

    .line 199
    invoke-virtual {v3}, Lbin/mt/apksign/ZipBuffer;->getEntriesDataSizeBytes()J

    move-result-wide v0

    const/16 v4, 0x1000

    invoke-static {v0, v1, v4}, Lbin/mt/apksign/V2V3SchemeSigner;->getPaddingSize(JI)I

    move-result v0

    .line 200
    invoke-virtual {v3}, Lbin/mt/apksign/ZipBuffer;->getEntriesDataSizeBytes()J

    move-result-wide v4

    invoke-interface {v2, v4, v5}, Lbin/io/RandomAccessFile;->setLength(J)V

    .line 201
    invoke-virtual {v3}, Lbin/mt/apksign/ZipBuffer;->getEntriesDataSizeBytes()J

    move-result-wide v3

    invoke-interface {v2, v3, v4}, Lbin/io/RandomAccessFile;->seek(J)V

    if-eqz v0, :cond_10

    .line 203
    new-array v0, v0, [B

    invoke-interface {v2, v0}, Lbin/io/RandomAccessFile;->write([B)V

    .line 204
    :cond_10
    invoke-interface {v2, v11}, Lbin/io/RandomAccessFile;->write([B)V

    .line 205
    invoke-interface {v2}, Lbin/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    long-to-int v0, v0

    .line 206
    invoke-interface/range {v17 .. v17}, Lbin/mt/apksign/data/DataSource;->reset()V

    .line 207
    invoke-interface/range {v17 .. v17}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v3

    move-object/from16 v1, v17

    invoke-interface {v1, v2, v3, v4}, Lbin/mt/apksign/data/DataSource;->copyTo(Lbin/io/RandomAccessFile;J)V

    .line 208
    invoke-virtual {v7}, Lbin/mt/apksign/data/ByteArrayDataSource;->getBuffer()[B

    move-result-object v1

    .line 209
    invoke-virtual {v7}, Lbin/mt/apksign/data/ByteArrayDataSource;->getStart()I

    move-result v3

    add-int/2addr v3, v9

    .line 210
    invoke-static {v0, v1, v3}, Lbin/mt/apksign/ByteArrayUtil;->setInt(I[BI)V

    .line 211
    invoke-virtual {v7}, Lbin/mt/apksign/data/ByteArrayDataSource;->reset()V

    .line 212
    invoke-virtual {v7}, Lbin/mt/apksign/data/ByteArrayDataSource;->size()J

    move-result-wide v0

    invoke-virtual {v7, v2, v0, v1}, Lbin/mt/apksign/data/ByteArrayDataSource;->copyTo(Lbin/io/RandomAccessFile;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_11

    .line 213
    invoke-interface {v2}, Lbin/io/RandomAccessFile;->close()V

    :cond_11
    return-void

    .line 197
    :cond_12
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_13

    .line 43
    :try_start_2
    invoke-interface {v2}, Lbin/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_a

    :catchall_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_13
    :goto_a
    throw v1
.end method
