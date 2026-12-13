.class public Lnet/dongliu/apk/parser/cert/pkcs7/SignerInfo;
.super Ljava/lang/Object;
.source "SignerInfo.java"


# annotations
.annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;
    type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
.end annotation


# instance fields
.field public digestAlgorithm:Lnet/dongliu/apk/parser/cert/pkcs7/AlgorithmIdentifier;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x2
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public sid:Lnet/dongliu/apk/parser/cert/pkcs7/SignerIdentifier;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x1
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->CHOICE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public signature:Ljava/nio/ByteBuffer;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x5
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->OCTET_STRING:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public signatureAlgorithm:Lnet/dongliu/apk/parser/cert/pkcs7/AlgorithmIdentifier;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x4
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public signedAttrs:Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x3
        optional = true
        tagNumber = 0x0
        tagging = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->IMPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SET_OF:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public unsignedAttrs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/cert/pkcs7/Attribute;",
            ">;"
        }
    .end annotation

    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x6
        optional = true
        tagNumber = 0x1
        tagging = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->IMPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SET_OF:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public version:I
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x0
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->INTEGER:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
