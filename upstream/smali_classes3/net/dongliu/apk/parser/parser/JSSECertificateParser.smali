.class Lnet/dongliu/apk/parser/parser/JSSECertificateParser;
.super Lnet/dongliu/apk/parser/parser/CertificateParser;
.source "JSSECertificateParser.java"


# direct methods
.method public constructor <init>([B)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/parser/CertificateParser;-><init>([B)V

    return-void
.end method


# virtual methods
.method public parse()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/CertificateMeta;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 34
    :try_start_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/JSSECertificateParser;->data:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    const-class v1, Lnet/dongliu/apk/parser/cert/pkcs7/ContentInfo;

    invoke-static {v0, v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->parse(Ljava/nio/ByteBuffer;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/dongliu/apk/parser/cert/pkcs7/ContentInfo;
    :try_end_0
    .catch Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException; {:try_start_0 .. :try_end_0} :catch_1

    .line 38
    const-string v1, "1.2.840.113549.1.7.2"

    iget-object v2, v0, Lnet/dongliu/apk/parser/cert/pkcs7/ContentInfo;->contentType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 43
    :try_start_1
    iget-object v0, v0, Lnet/dongliu/apk/parser/cert/pkcs7/ContentInfo;->content:Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;->getEncoded()Ljava/nio/ByteBuffer;

    move-result-object v0

    const-class v1, Lnet/dongliu/apk/parser/cert/pkcs7/SignedData;

    invoke-static {v0, v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->parse(Ljava/nio/ByteBuffer;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/dongliu/apk/parser/cert/pkcs7/SignedData;
    :try_end_1
    .catch Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException; {:try_start_1 .. :try_end_1} :catch_0

    .line 47
    iget-object v0, v0, Lnet/dongliu/apk/parser/cert/pkcs7/SignedData;->certificates:Ljava/util/List;

    .line 48
    const-string v1, "X.509"

    invoke-static {v1}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v1

    .line 49
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    .line 50
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 51
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;

    .line 52
    invoke-virtual {v4}, Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;->getEncoded()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object v4

    .line 53
    new-instance v5, Ljava/io/ByteArrayInputStream;

    invoke-direct {v5, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v1, v5}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v4

    .line 54
    check-cast v4, Ljava/security/cert/X509Certificate;

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 56
    :cond_0
    invoke-static {v2}, Lnet/dongliu/apk/parser/parser/CertificateMetas;->from(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    .line 45
    new-instance v1, Ljava/security/cert/CertificateException;

    invoke-direct {v1, v0}, Ljava/security/cert/CertificateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 39
    :cond_1
    new-instance v1, Ljava/security/cert/CertificateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unsupported ContentInfo.contentType: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lnet/dongliu/apk/parser/cert/pkcs7/ContentInfo;->contentType:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/security/cert/CertificateException;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_1
    move-exception v0

    .line 36
    new-instance v1, Ljava/security/cert/CertificateException;

    invoke-direct {v1, v0}, Ljava/security/cert/CertificateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
