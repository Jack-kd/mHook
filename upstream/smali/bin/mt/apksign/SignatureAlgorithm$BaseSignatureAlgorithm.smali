.class Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;
.super Lbin/mt/apksign/SignatureAlgorithm;
.source "SignatureAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbin/mt/apksign/SignatureAlgorithm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "BaseSignatureAlgorithm"
.end annotation


# instance fields
.field private digestAlgorithm:Ljava/lang/String;

.field private id:I

.field private keyAlgorithm:Ljava/lang/String;

.field private signatureAlgorithm:Ljava/lang/String;

.field private signatureAlgorithmParams:Ljava/security/spec/AlgorithmParameterSpec;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V
    .locals 0

    .line 214
    invoke-direct {p0}, Lbin/mt/apksign/SignatureAlgorithm;-><init>()V

    .line 215
    iput p1, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;->id:I

    .line 216
    iput-object p2, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;->digestAlgorithm:Ljava/lang/String;

    .line 217
    iput-object p3, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;->keyAlgorithm:Ljava/lang/String;

    .line 218
    iput-object p4, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;->signatureAlgorithm:Ljava/lang/String;

    .line 219
    iput-object p5, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;->signatureAlgorithmParams:Ljava/security/spec/AlgorithmParameterSpec;

    return-void
.end method


# virtual methods
.method public computeDigest(Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSource;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 249
    iget-object v0, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;->digestAlgorithm:Ljava/lang/String;

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 250
    iget-object v1, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;->digestAlgorithm:Ljava/lang/String;

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 251
    invoke-interface {p1}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v2

    invoke-static {v2, v3}, Lbin/mt/apksign/SignatureAlgorithm;->-$$Nest$smgetChunkCount(J)I

    move-result v2

    invoke-interface {p2}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v3

    invoke-static {v3, v4}, Lbin/mt/apksign/SignatureAlgorithm;->-$$Nest$smgetChunkCount(J)I

    move-result v3

    add-int/2addr v2, v3

    invoke-interface {p3}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v3

    invoke-static {v3, v4}, Lbin/mt/apksign/SignatureAlgorithm;->-$$Nest$smgetChunkCount(J)I

    move-result v3

    add-int/2addr v2, v3

    .line 252
    new-instance v3, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm$1;

    invoke-direct {v3, p0, v1}, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm$1;-><init>(Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;Ljava/security/MessageDigest;)V

    const/4 v4, 0x5

    .line 263
    new-array v4, v4, [B

    const/4 v5, 0x0

    const/16 v6, 0x5a

    .line 264
    aput-byte v6, v4, v5

    const/4 v5, 0x1

    .line 265
    invoke-static {v2, v4, v5}, Lbin/mt/apksign/ByteArrayUtil;->setInt(I[BI)V

    .line 266
    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write([B)V

    .line 268
    invoke-static {v0, p1, v3}, Lbin/mt/apksign/SignatureAlgorithm;->-$$Nest$smupdateChunkContentDigest(Ljava/security/MessageDigest;Lbin/mt/apksign/data/DataSource;Ljava/io/OutputStream;)V

    .line 269
    invoke-static {v0, p2, v3}, Lbin/mt/apksign/SignatureAlgorithm;->-$$Nest$smupdateChunkContentDigest(Ljava/security/MessageDigest;Lbin/mt/apksign/data/DataSource;Ljava/io/OutputStream;)V

    .line 270
    invoke-static {v0, p3, v3}, Lbin/mt/apksign/SignatureAlgorithm;->-$$Nest$smupdateChunkContentDigest(Ljava/security/MessageDigest;Lbin/mt/apksign/data/DataSource;Ljava/io/OutputStream;)V

    .line 272
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    iput-object p1, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;->digest:[B

    return-void
.end method

.method public getId()I
    .locals 1

    .line 224
    iget v0, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;->id:I

    return v0
.end method

.method public getKeyAlgorithm()Ljava/lang/String;
    .locals 1

    .line 234
    iget-object v0, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;->keyAlgorithm:Ljava/lang/String;

    return-object v0
.end method

.method public getMinSdkVersion()I
    .locals 1

    const/16 v0, 0x18

    return v0
.end method

.method public getSignatureAlgorithm()Ljava/lang/String;
    .locals 1

    .line 239
    iget-object v0, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;->signatureAlgorithm:Ljava/lang/String;

    return-object v0
.end method

.method public getSignatureAlgorithmParams()Ljava/security/spec/AlgorithmParameterSpec;
    .locals 1

    .line 244
    iget-object v0, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;->signatureAlgorithmParams:Ljava/security/spec/AlgorithmParameterSpec;

    return-object v0
.end method
