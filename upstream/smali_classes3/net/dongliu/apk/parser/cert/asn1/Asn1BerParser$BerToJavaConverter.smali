.class final Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$BerToJavaConverter;
.super Ljava/lang/Object;
.source "Asn1BerParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BerToJavaConverter"
.end annotation


# static fields
.field private static final EMPTY_BYTE_ARRAY:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 575
    new-array v0, v0, [B

    sput-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$BerToJavaConverter;->EMPTY_BYTE_ARRAY:[B

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 547
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convert(Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;",
            "Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 582
    const-class v0, Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 583
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;->getEncodedContents()Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0

    .line 584
    :cond_0
    const-class v0, [B

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 585
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;->getEncodedContents()Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 586
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result p1

    if-nez p1, :cond_1

    .line 587
    sget-object p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$BerToJavaConverter;->EMPTY_BYTE_ARRAY:[B

    return-object p0

    .line 589
    :cond_1
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    new-array p1, p1, [B

    .line 590
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-object p1

    .line 592
    :cond_2
    const-class v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 593
    new-instance p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;->getEncoded()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;-><init>(Ljava/nio/ByteBuffer;)V

    return-object p0

    .line 596
    :cond_3
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;->getEncodedContents()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 597
    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    invoke-virtual {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_a

    const/4 v2, 0x2

    if-eq v1, v2, :cond_9

    const/4 p1, 0x5

    if-eq v1, p1, :cond_4

    const/4 p1, 0x6

    if-ne v1, p1, :cond_b

    .line 608
    const-class p1, Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 609
    invoke-static {v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->access$500(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 599
    :cond_4
    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    const-class p1, Ljava/lang/Integer;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_1

    .line 601
    :cond_5
    sget-object p1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    const-class p1, Ljava/lang/Long;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_0

    .line 603
    :cond_6
    const-class p1, Ljava/math/BigInteger;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 604
    invoke-static {v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->access$400(Ljava/nio/ByteBuffer;)Ljava/math/BigInteger;

    move-result-object p0

    return-object p0

    .line 602
    :cond_7
    :goto_0
    invoke-static {v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->access$300(Ljava/nio/ByteBuffer;)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    .line 600
    :cond_8
    :goto_1
    invoke-static {v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->access$200(Ljava/nio/ByteBuffer;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 613
    :cond_9
    const-class v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;

    invoke-virtual {p2, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;

    if-eqz v0, :cond_b

    .line 615
    invoke-interface {v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;->type()Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    move-result-object v0

    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    if-ne v0, v1, :cond_b

    .line 616
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->access$600(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 621
    :cond_a
    const-class v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;

    invoke-virtual {p2, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;

    if-eqz v0, :cond_b

    .line 623
    invoke-interface {v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;->type()Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    move-result-object v0

    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->CHOICE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    if-ne v0, v1, :cond_b

    .line 624
    invoke-static {p1, p2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->access$700(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 632
    :cond_b
    new-instance p1, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported conversion: ASN.1 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " to "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 633
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static setFieldValue(Ljava/lang/Object;Ljava/lang/reflect/Field;Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 554
    :try_start_0
    sget-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    invoke-virtual {p2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 564
    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v0

    invoke-static {p2, p3, v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$BerToJavaConverter;->convert(Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 557
    :cond_0
    const-class v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;

    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 558
    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v0

    invoke-static {p2, p3, v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$BerToJavaConverter;->convert(Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 560
    :cond_1
    invoke-static {p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->access$000(Ljava/lang/reflect/Field;)Ljava/lang/Class;

    move-result-object p2

    invoke-static {p3, p2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->access$100(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p2

    .line 568
    new-instance p3, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to set value of "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 569
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 570
    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p3, p0, p2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3
.end method
