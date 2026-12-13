.class public abstract Lnet/dongliu/apk/parser/parser/CertificateParser;
.super Ljava/lang/Object;
.source "CertificateParser.java"


# instance fields
.field protected final data:[B


# direct methods
.method public constructor <init>([B)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/CertificateParser;->data:[B

    return-void
.end method

.method public static getInstance([B)Lnet/dongliu/apk/parser/parser/CertificateParser;
    .locals 1

    .line 24
    invoke-static {}, Lnet/dongliu/apk/parser/ApkParsers;->useBouncyCastle()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 25
    new-instance v0, Lnet/dongliu/apk/parser/parser/BCCertificateParser;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/parser/BCCertificateParser;-><init>([B)V

    return-object v0

    .line 27
    :cond_0
    new-instance v0, Lnet/dongliu/apk/parser/parser/JSSECertificateParser;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/parser/JSSECertificateParser;-><init>([B)V

    return-object v0
.end method


# virtual methods
.method public abstract parse()Ljava/util/List;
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
.end method
