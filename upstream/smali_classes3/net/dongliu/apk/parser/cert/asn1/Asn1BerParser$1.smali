.class final Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$1;
.super Ljava/lang/Object;
.source "Asn1BerParser.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->parseSequence(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 194
    check-cast p1, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;

    check-cast p2, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;

    invoke-virtual {p0, p1, p2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$1;->compare(Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;)I

    move-result p1

    return p1
.end method

.method public compare(Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;)I
    .locals 0

    .line 197
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->getAnnotation()Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;

    move-result-object p1

    invoke-interface {p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;->index()I

    move-result p1

    invoke-virtual {p2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->getAnnotation()Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;

    move-result-object p2

    invoke-interface {p2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;->index()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method
