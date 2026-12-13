.class public Lnet/dongliu/apk/parser/bean/CertificateMeta;
.super Ljava/lang/Object;
.source "CertificateMeta.java"


# instance fields
.field private final certBase64Md5:Ljava/lang/String;

.field private final certMd5:Ljava/lang/String;

.field private final data:[B

.field private final endDate:Ljava/util/Date;

.field private final signAlgorithm:Ljava/lang/String;

.field private final signAlgorithmOID:Ljava/lang/String;

.field private final startDate:Ljava/util/Date;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Date;Ljava/util/Date;[BLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->signAlgorithm:Ljava/lang/String;

    .line 57
    iput-object p2, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->signAlgorithmOID:Ljava/lang/String;

    .line 58
    iput-object p3, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->startDate:Ljava/util/Date;

    .line 59
    iput-object p4, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->endDate:Ljava/util/Date;

    .line 60
    iput-object p5, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->data:[B

    .line 61
    iput-object p6, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->certBase64Md5:Ljava/lang/String;

    .line 62
    iput-object p7, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->certMd5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCertBase64Md5()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->certBase64Md5:Ljava/lang/String;

    return-object v0
.end method

.method public getCertMd5()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->certMd5:Ljava/lang/String;

    return-object v0
.end method

.method public getData()[B
    .locals 1

    .line 66
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->data:[B

    return-object v0
.end method

.method public getEndDate()Ljava/util/Date;
    .locals 1

    .line 86
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->endDate:Ljava/util/Date;

    return-object v0
.end method

.method public getSignAlgorithm()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->signAlgorithm:Ljava/lang/String;

    return-object v0
.end method

.method public getSignAlgorithmOID()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->signAlgorithmOID:Ljava/lang/String;

    return-object v0
.end method

.method public getStartDate()Ljava/util/Date;
    .locals 1

    .line 82
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->startDate:Ljava/util/Date;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 95
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 96
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CertificateMeta{signAlgorithm="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->signAlgorithm:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", certBase64Md5="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->certBase64Md5:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", startDate="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->startDate:Ljava/util/Date;

    .line 98
    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", endDate="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lnet/dongliu/apk/parser/bean/CertificateMeta;->endDate:Ljava/util/Date;

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
