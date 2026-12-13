.class public Lnet/dongliu/apk/parser/cert/pkcs7/SignedData;
.super Ljava/lang/Object;
.source "SignedData.java"


# annotations
.annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;
    type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
.end annotation


# instance fields
.field public certificates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;",
            ">;"
        }
    .end annotation

    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x3
        optional = true
        tagNumber = 0x0
        tagging = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->IMPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SET_OF:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public crls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation

    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x4
        optional = true
        tagNumber = 0x1
        tagging = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->IMPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SET_OF:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public digestAlgorithms:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/cert/pkcs7/AlgorithmIdentifier;",
            ">;"
        }
    .end annotation

    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x1
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SET_OF:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public encapContentInfo:Lnet/dongliu/apk/parser/cert/pkcs7/EncapsulatedContentInfo;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x2
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public signerInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/cert/pkcs7/SignerInfo;",
            ">;"
        }
    .end annotation

    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x5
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
