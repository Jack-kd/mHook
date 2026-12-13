.class Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;
.super Lbin/mt/apksign/SignatureAlgorithm;
.source "SignatureAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbin/mt/apksign/SignatureAlgorithm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "BaseVeritySignatureAlgorithm"
.end annotation


# instance fields
.field private id:I

.field private keyAlgorithm:Ljava/lang/String;

.field private signatureAlgorithm:Ljava/lang/String;

.field private signatureAlgorithmParams:Ljava/security/spec/AlgorithmParameterSpec;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V
    .locals 0

    .line 282
    invoke-direct {p0}, Lbin/mt/apksign/SignatureAlgorithm;-><init>()V

    .line 283
    iput p1, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;->id:I

    .line 284
    iput-object p2, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;->keyAlgorithm:Ljava/lang/String;

    .line 285
    iput-object p3, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;->signatureAlgorithm:Ljava/lang/String;

    .line 286
    iput-object p4, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;->signatureAlgorithmParams:Ljava/security/spec/AlgorithmParameterSpec;

    return-void
.end method


# virtual methods
.method public computeDigest(Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSource;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 316
    new-instance v0, Lbin/mt/apksign/VerityTreeBuilder;

    const/16 v1, 0x8

    new-array v2, v1, [B

    invoke-direct {v0, v2}, Lbin/mt/apksign/VerityTreeBuilder;-><init>([B)V

    .line 317
    invoke-virtual {v0, p1, p2, p3}, Lbin/mt/apksign/VerityTreeBuilder;->generateVerityTreeRootHash(Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSource;)[B

    move-result-object v0

    .line 318
    array-length v2, v0

    add-int/2addr v2, v1

    new-array v1, v2, [B

    const/4 v2, 0x0

    .line 319
    array-length v3, v0

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 320
    invoke-interface {p1}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v2

    invoke-interface {p2}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide p1

    add-long/2addr v2, p1

    invoke-interface {p3}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide p1

    add-long/2addr v2, p1

    .line 321
    array-length p1, v0

    invoke-static {v2, v3, v1, p1}, Lbin/mt/apksign/ByteArrayUtil;->setLong(J[BI)V

    .line 322
    iput-object v1, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;->digest:[B

    return-void
.end method

.method public getId()I
    .locals 1

    .line 291
    iget v0, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;->id:I

    return v0
.end method

.method public getKeyAlgorithm()Ljava/lang/String;
    .locals 1

    .line 301
    iget-object v0, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;->keyAlgorithm:Ljava/lang/String;

    return-object v0
.end method

.method public getMinSdkVersion()I
    .locals 1

    const/16 v0, 0x1c

    return v0
.end method

.method public getSignatureAlgorithm()Ljava/lang/String;
    .locals 1

    .line 306
    iget-object v0, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;->signatureAlgorithm:Ljava/lang/String;

    return-object v0
.end method

.method public getSignatureAlgorithmParams()Ljava/security/spec/AlgorithmParameterSpec;
    .locals 1

    .line 311
    iget-object v0, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseVeritySignatureAlgorithm;->signatureAlgorithmParams:Ljava/security/spec/AlgorithmParameterSpec;

    return-object v0
.end method
