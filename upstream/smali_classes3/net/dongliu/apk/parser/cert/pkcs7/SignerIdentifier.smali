.class public Lnet/dongliu/apk/parser/cert/pkcs7/SignerIdentifier;
.super Ljava/lang/Object;
.source "SignerIdentifier.java"


# annotations
.annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;
    type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->CHOICE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
.end annotation


# instance fields
.field public issuerAndSerialNumber:Lnet/dongliu/apk/parser/cert/pkcs7/IssuerAndSerialNumber;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public subjectKeyIdentifier:Ljava/nio/ByteBuffer;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        tagNumber = 0x0
        tagging = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->IMPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->OCTET_STRING:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lnet/dongliu/apk/parser/cert/pkcs7/IssuerAndSerialNumber;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lnet/dongliu/apk/parser/cert/pkcs7/SignerIdentifier;->issuerAndSerialNumber:Lnet/dongliu/apk/parser/cert/pkcs7/IssuerAndSerialNumber;

    return-void
.end method
