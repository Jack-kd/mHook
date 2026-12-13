.class Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$Asn1UnexpectedTagException;
.super Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
.source "Asn1BerParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Asn1UnexpectedTagException"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 442
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    return-void
.end method
