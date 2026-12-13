.class final Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$JavaToDerConverter;
.super Ljava/lang/Object;
.source "Asn1DerEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "JavaToDerConverter"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 460
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static toDer(Ljava/lang/Object;Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1EncodingException;
        }
    .end annotation

    .line 465
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 466
    const-class v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 467
    check-cast p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;

    invoke-virtual {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;->getEncoded()Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 468
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    new-array p1, p1, [B

    .line 469
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-object p1

    :cond_0
    if-eqz p1, :cond_7

    .line 473
    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ANY:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    if-ne p1, v1, :cond_1

    goto/16 :goto_2

    .line 477
    :cond_1
    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    .line 526
    :pswitch_0
    check-cast p0, Ljava/util/Collection;

    invoke-static {p0, p2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder;->access$900(Ljava/util/Collection;Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;)[B

    move-result-object p0

    return-object p0

    .line 505
    :pswitch_1
    instance-of p2, p0, Ljava/lang/String;

    if-eqz p2, :cond_6

    .line 506
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder;->access$600(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0

    .line 496
    :pswitch_2
    instance-of p2, p0, Ljava/lang/Integer;

    if-eqz p2, :cond_2

    .line 497
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder;->access$300(I)[B

    move-result-object p0

    return-object p0

    .line 498
    :cond_2
    instance-of p2, p0, Ljava/lang/Long;

    if-eqz p2, :cond_3

    .line 499
    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    invoke-static {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder;->access$400(J)[B

    move-result-object p0

    return-object p0

    .line 500
    :cond_3
    instance-of p2, p0, Ljava/math/BigInteger;

    if-eqz p2, :cond_6

    .line 501
    check-cast p0, Ljava/math/BigInteger;

    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder;->access$500(Ljava/math/BigInteger;)[B

    move-result-object p0

    return-object p0

    .line 480
    :pswitch_3
    instance-of p2, p0, Ljava/nio/ByteBuffer;

    if-eqz p2, :cond_4

    .line 481
    check-cast p0, Ljava/nio/ByteBuffer;

    .line 482
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    new-array p2, p2, [B

    .line 483
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto :goto_0

    .line 484
    :cond_4
    instance-of p2, p0, [B

    if-eqz p2, :cond_5

    .line 485
    check-cast p0, [B

    move-object p2, p0

    check-cast p2, [B

    goto :goto_0

    :cond_5
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_6

    const/4 p0, 0x4

    .line 488
    filled-new-array {p2}, [[B

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p2, p2, p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder;->access$200(IZI[[B)[B

    move-result-object p0

    return-object p0

    .line 510
    :pswitch_4
    const-class p2, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;

    invoke-virtual {v0, p2}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p2

    check-cast p2, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;

    if-eqz p2, :cond_6

    .line 512
    invoke-interface {p2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;->type()Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    move-result-object p2

    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->SEQUENCE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    if-ne p2, v1, :cond_6

    .line 513
    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder;->access$700(Ljava/lang/Object;)[B

    move-result-object p0

    return-object p0

    .line 518
    :pswitch_5
    const-class p2, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;

    invoke-virtual {v0, p2}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p2

    check-cast p2, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;

    if-eqz p2, :cond_6

    .line 520
    invoke-interface {p2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;->type()Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    move-result-object p2

    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->CHOICE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    if-ne p2, v1, :cond_6

    .line 521
    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder;->access$800(Ljava/lang/Object;)[B

    move-result-object p0

    return-object p0

    .line 531
    :cond_6
    :goto_1
    new-instance p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1EncodingException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported conversion: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 532
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " to ASN.1 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1EncodingException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 474
    :cond_7
    :goto_2
    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder;->encode(Ljava/lang/Object;)[B

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
