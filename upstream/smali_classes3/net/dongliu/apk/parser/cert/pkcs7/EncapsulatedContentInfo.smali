.class public Lnet/dongliu/apk/parser/cert/pkcs7/EncapsulatedContentInfo;
.super Ljava/lang/Object;
.source "EncapsulatedContentInfo.java"


# annotations
.annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;
    type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
.end annotation


# instance fields
.field public content:Ljava/nio/ByteBuffer;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x1
        optional = true
        tagNumber = 0x0
        tagging = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->EXPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->OCTET_STRING:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public contentType:Ljava/lang/String;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x0
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->OBJECT_IDENTIFIER:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lnet/dongliu/apk/parser/cert/pkcs7/EncapsulatedContentInfo;->contentType:Ljava/lang/String;

    return-void
.end method
