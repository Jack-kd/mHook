.class public interface abstract Lcom/reandroid/archive/block/CertificateBlock;
.super Ljava/lang/Object;
.source "CertificateBlock.java"


# virtual methods
.method public getCertificate()Ljava/security/cert/X509Certificate;
    .locals 1

    .line 28
    invoke-interface {p0}, Lcom/reandroid/archive/block/CertificateBlock;->getCertificateBytes()[B

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/archive/block/CertificateUtil;->generateCertificate([B)Ljava/security/cert/X509Certificate;

    move-result-object v0

    return-object v0
.end method

.method public abstract getCertificateBytes()[B
.end method

.method public printCertificate()Ljava/lang/String;
    .locals 1

    .line 32
    invoke-static {p0}, Lcom/reandroid/archive/block/CertificateUtil;->printCertificate(Lcom/reandroid/archive/block/CertificateBlock;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract setCertificate([B)V
.end method

.method public toJson()Lcom/reandroid/json/JSONObject;
    .locals 1

    .line 35
    invoke-static {p0}, Lcom/reandroid/archive/block/CertificateUtil;->toJson(Lcom/reandroid/archive/block/CertificateBlock;)Lcom/reandroid/json/JSONObject;

    move-result-object v0

    return-object v0
.end method
