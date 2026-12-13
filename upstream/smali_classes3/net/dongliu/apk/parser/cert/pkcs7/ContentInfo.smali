.class public Lnet/dongliu/apk/parser/cert/pkcs7/ContentInfo;
.super Ljava/lang/Object;
.source "ContentInfo.java"


# annotations
.annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;
    type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
.end annotation


# instance fields
.field public content:Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x2
        tagNumber = 0x0
        tagging = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->EXPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ANY:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public contentType:Ljava/lang/String;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x1
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->OBJECT_IDENTIFIER:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
