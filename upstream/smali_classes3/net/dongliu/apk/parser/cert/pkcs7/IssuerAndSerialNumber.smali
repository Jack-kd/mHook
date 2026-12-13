.class public Lnet/dongliu/apk/parser/cert/pkcs7/IssuerAndSerialNumber;
.super Ljava/lang/Object;
.source "IssuerAndSerialNumber.java"


# annotations
.annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;
    type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
.end annotation


# instance fields
.field public certificateSerialNumber:Ljava/math/BigInteger;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x1
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->INTEGER:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public issuer:Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x0
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ANY:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;Ljava/math/BigInteger;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lnet/dongliu/apk/parser/cert/pkcs7/IssuerAndSerialNumber;->issuer:Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;

    .line 42
    iput-object p2, p0, Lnet/dongliu/apk/parser/cert/pkcs7/IssuerAndSerialNumber;->certificateSerialNumber:Ljava/math/BigInteger;

    return-void
.end method
