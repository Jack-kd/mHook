.class public Lnet/dongliu/apk/parser/cert/pkcs7/Attribute;
.super Ljava/lang/Object;
.source "Attribute.java"


# annotations
.annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;
    type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
.end annotation


# instance fields
.field public attrType:Ljava/lang/String;
    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x0
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->OBJECT_IDENTIFIER:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field

.field public attrValues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;",
            ">;"
        }
    .end annotation

    .annotation runtime Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
        index = 0x1
        type = .enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SET_OF:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
