.class public final Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;
.super Ljava/lang/Object;
.source "Asn1BerParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$BerToJavaConverter;,
        Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$Asn1UnexpectedTagException;,
        Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/reflect/Field;)Ljava/lang/Class;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 37
    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->getElementType(Ljava/lang/reflect/Field;)Ljava/lang/Class;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 37
    invoke-static {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->parseSetOf(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/nio/ByteBuffer;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 37
    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->integerToInt(Ljava/nio/ByteBuffer;)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Ljava/nio/ByteBuffer;)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 37
    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->integerToLong(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$400(Ljava/nio/ByteBuffer;)Ljava/math/BigInteger;
    .locals 0

    .line 37
    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->integerToBigInteger(Ljava/nio/ByteBuffer;)Ljava/math/BigInteger;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Ljava/nio/ByteBuffer;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 37
    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->oidToString(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 37
    invoke-static {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->parseSequence(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 37
    invoke-static {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->parseChoice(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static decodeBase128UnsignedLong(Ljava/nio/ByteBuffer;)J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 469
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    return-wide v1

    .line 473
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_2

    const-wide v3, 0xffffffffffffffL

    cmp-long v0, v1, v3

    if-gtz v0, :cond_1

    .line 477
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/4 v3, 0x7

    shl-long/2addr v1, v3

    and-int/lit8 v3, v0, 0x7f

    int-to-long v3, v3

    or-long/2addr v1, v3

    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_0

    return-wide v1

    .line 475
    :cond_1
    new-instance p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    const-string v0, "Base-128 number too large"

    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 484
    :cond_2
    new-instance p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    const-string v0, "Truncated base-128 encoded input: missing terminating byte, with highest bit not set"

    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static getAnnotatedFields(Ljava/lang/Class;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 519
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    .line 520
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 521
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 522
    const-class v5, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v5

    check-cast v5, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;

    if-nez v5, :cond_0

    goto :goto_1

    .line 526
    :cond_0
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v6

    const-string v7, "."

    if-nez v6, :cond_1

    .line 534
    :try_start_0
    new-instance v6, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;

    invoke-direct {v6, v4, v5}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;-><init>(Ljava/lang/reflect/Field;Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;)V
    :try_end_0
    .catch Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 541
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 536
    new-instance v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid ASN.1 annotation on "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 538
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 527
    :cond_1
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-class v2, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;

    .line 528
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " used on a static field: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 529
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    return-object v1
.end method

.method private static getContainerAsn1Type(Ljava/lang/Class;)Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 303
    const-class v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;

    if-eqz v0, :cond_2

    .line 310
    sget-object p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    invoke-interface {v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;->type()Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    move-result-object v1

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v1

    aget p0, p0, v1

    const/4 v1, 0x1

    if-eq p0, v1, :cond_1

    const/4 v1, 0x2

    if-ne p0, v1, :cond_0

    goto :goto_0

    .line 315
    :cond_0
    new-instance p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported ASN.1 container annotation type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 317
    invoke-interface {v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;->type()Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 313
    :cond_1
    :goto_0
    invoke-interface {v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;->type()Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    move-result-object p0

    return-object p0

    .line 305
    :cond_2
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 306
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " is not annotated with "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-class v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Class;

    .line 307
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static getElementType(Ljava/lang/reflect/Field;)Ljava/lang/Class;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/reflect/Field;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 323
    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getGenericType()Ljava/lang/reflect/Type;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3c

    .line 324
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 325
    const-string v2, "Not a container type: "

    const/4 v3, -0x1

    if-eq v1, v3, :cond_1

    add-int/lit8 v1, v1, 0x1

    const/16 v4, 0x3e

    .line 329
    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    if-eq v4, v3, :cond_0

    .line 334
    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 335
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    return-object p0

    .line 332
    :cond_0
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getGenericType()Ljava/lang/reflect/Type;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 326
    :cond_1
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getGenericType()Ljava/lang/reflect/Type;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static integerToBigInteger(Ljava/nio/ByteBuffer;)Ljava/math/BigInteger;
    .locals 1

    .line 490
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_0

    .line 491
    sget-object p0, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    return-object p0

    .line 493
    :cond_0
    new-instance v0, Ljava/math/BigInteger;

    invoke-static {p0}, Lnet/dongliu/apk/parser/utils/Buffers;->readBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/math/BigInteger;-><init>([B)V

    return-object v0
.end method

.method private static integerToInt(Ljava/nio/ByteBuffer;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 497
    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->integerToBigInteger(Ljava/nio/ByteBuffer;)Ljava/math/BigInteger;

    move-result-object p0

    .line 499
    :try_start_0
    invoke-virtual {p0}, Ljava/math/BigInteger;->intValue()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/ArithmeticException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception v0

    .line 501
    new-instance v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    const-string v2, "INTEGER cannot be represented as int: %1$d (0x%1$x)"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 502
    invoke-static {v2, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static integerToLong(Ljava/nio/ByteBuffer;)J
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 507
    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->integerToBigInteger(Ljava/nio/ByteBuffer;)Ljava/math/BigInteger;

    move-result-object p0

    .line 509
    :try_start_0
    invoke-virtual {p0}, Ljava/math/BigInteger;->intValue()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/ArithmeticException; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long v0, p0

    return-wide v0

    :catch_0
    move-exception v0

    .line 511
    new-instance v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    const-string v2, "INTEGER cannot be represented as long: %1$d (0x%1$x)"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 512
    invoke-static {v2, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static oidToString(Ljava/nio/ByteBuffer;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 447
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 452
    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->decodeBase128UnsignedLong(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    const-wide/16 v2, 0x28

    .line 453
    div-long v2, v0, v2

    const-wide/16 v4, 0x2

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    mul-int/lit8 v3, v2, 0x28

    int-to-long v3, v3

    sub-long/2addr v0, v3

    .line 455
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    int-to-long v4, v2

    .line 456
    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v4, 0x2e

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 457
    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 460
    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 461
    invoke-static {p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->decodeBase128UnsignedLong(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    .line 462
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 465
    :cond_0
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 448
    :cond_1
    new-instance p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    const-string v0, "Empty OBJECT IDENTIFIER"

    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static parse(Ljava/nio/ByteBuffer;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/nio/ByteBuffer;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 61
    :try_start_0
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/ber/ByteBufferBerDataValueReader;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/cert/asn1/ber/ByteBufferBerDataValueReader;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/cert/asn1/ber/ByteBufferBerDataValueReader;->readDataValue()Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;

    move-result-object p0
    :try_end_0
    .catch Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValueFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    .line 68
    invoke-static {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->parse(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 66
    :cond_0
    new-instance p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    const-string p1, "Empty input"

    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    .line 63
    new-instance p1, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    const-string v0, "Failed to decode top-level data value"

    invoke-direct {p1, v0, p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static parse(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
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

    if-eqz p0, :cond_4

    if-eqz p1, :cond_3

    .line 115
    invoke-static {p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->getContainerAsn1Type(Ljava/lang/Class;)Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    move-result-object v0

    .line 116
    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Type:[I

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 122
    invoke-static {v0}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerEncoding;->getTagNumber(Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;)I

    move-result v0

    .line 123
    invoke-virtual {p0}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;->getTagClass()I

    move-result v1

    if-nez v1, :cond_0

    .line 124
    invoke-virtual {p0}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;->getTagNumber()I

    move-result v1

    if-ne v1, v0, :cond_0

    .line 132
    invoke-static {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->parseSequence(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 125
    :cond_0
    new-instance v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$Asn1UnexpectedTagException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected data value read as "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 126
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ". Expected "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v2, 0x0

    .line 127
    invoke-static {v2, v0}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerEncoding;->tagClassAndNumberToString(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", but read: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 130
    invoke-virtual {p0}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;->getTagClass()I

    move-result v0

    invoke-virtual {p0}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;->getTagNumber()I

    move-result p0

    .line 129
    invoke-static {v0, p0}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerEncoding;->tagClassAndNumberToString(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$Asn1UnexpectedTagException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 136
    :cond_1
    new-instance p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Parsing container "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " not supported"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 118
    :cond_2
    invoke-static {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->parseChoice(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 112
    :cond_3
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "containerClass == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 109
    :cond_4
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "container == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static parseChoice(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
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

    .line 142
    invoke-static {p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->getAnnotatedFields(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    .line 143
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    const/4 v1, 0x0

    move v2, v1

    .line 150
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_3

    .line 151
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;

    .line 152
    invoke-virtual {v3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->getBerTagNumber()I

    move-result v4

    .line 153
    invoke-virtual {v3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->getBerTagClass()I

    move-result v5

    add-int/lit8 v2, v2, 0x1

    move v6, v2

    .line 154
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_0

    .line 155
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;

    .line 156
    invoke-virtual {v7}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->getBerTagNumber()I

    move-result v8

    .line 157
    invoke-virtual {v7}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->getBerTagClass()I

    move-result v9

    if-ne v4, v8, :cond_2

    if-eq v5, v9, :cond_1

    goto :goto_1

    .line 159
    :cond_1
    new-instance p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CHOICE fields are indistinguishable because they have the same tag class and number: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 161
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 162
    invoke-virtual {v3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->getField()Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " and ."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 163
    invoke-virtual {v7}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->getField()Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 171
    :cond_3
    :try_start_0
    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_1

    .line 177
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;

    .line 179
    :try_start_1
    invoke-virtual {v2, p0, v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->setValueFrom(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Object;)V
    :try_end_1
    .catch Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$Asn1UnexpectedTagException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v1

    .line 186
    :cond_4
    new-instance p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No options of CHOICE "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 187
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " matched"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_1
    move-exception p0

    goto :goto_2

    :catch_2
    move-exception p0

    .line 173
    :goto_2
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to instantiate "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 144
    :cond_5
    new-instance p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No fields annotated with "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;

    .line 145
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " in CHOICE class "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 146
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static parseImplicitSetOf(Ljava/nio/ByteBuffer;Ljava/lang/Class;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/nio/ByteBuffer;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 96
    :try_start_0
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/ber/ByteBufferBerDataValueReader;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/cert/asn1/ber/ByteBufferBerDataValueReader;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/cert/asn1/ber/ByteBufferBerDataValueReader;->readDataValue()Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;

    move-result-object p0
    :try_end_0
    .catch Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValueFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    .line 103
    invoke-static {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->parseSetOf(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 101
    :cond_0
    new-instance p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    const-string p1, "Empty input"

    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    .line 98
    new-instance p1, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    const-string v0, "Failed to decode top-level data value"

    invoke-direct {p1, v0, p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static parseSequence(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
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

    .line 192
    invoke-static {p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->getAnnotatedFields(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    .line 193
    new-instance v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$1;

    invoke-direct {v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$1;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 201
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    const-string v3, "."

    if-le v1, v2, :cond_2

    .line 203
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;

    if-eqz v2, :cond_1

    .line 205
    invoke-virtual {v2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->getAnnotation()Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;

    move-result-object v5

    invoke-interface {v5}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;->index()I

    move-result v5

    invoke-virtual {v4}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->getAnnotation()Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;

    move-result-object v6

    invoke-interface {v6}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;->index()I

    move-result v6

    if-eq v5, v6, :cond_0

    goto :goto_1

    .line 206
    :cond_0
    new-instance p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Fields have the same index: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 207
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 208
    invoke-virtual {v2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->getField()Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " and ."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 209
    invoke-virtual {v4}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->getField()Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_1
    move-object v2, v4

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 218
    :try_start_0
    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_3

    .line 225
    invoke-virtual {p0}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;->contentsReader()Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValueReader;

    move-result-object p0

    .line 226
    :cond_3
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_6

    .line 229
    :try_start_1
    invoke-interface {p0}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValueReader;->readDataValue()Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;

    move-result-object v4
    :try_end_1
    .catch Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValueFormatException; {:try_start_1 .. :try_end_1} :catch_2

    if-nez v4, :cond_4

    goto :goto_5

    :cond_4
    move v5, v1

    .line 237
    :goto_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_3

    .line 238
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;

    .line 240
    :try_start_2
    invoke-virtual {v6}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->isOptional()Z

    move-result v7
    :try_end_2
    .catch Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException; {:try_start_2 .. :try_end_2} :catch_1

    if-eqz v7, :cond_5

    .line 244
    :try_start_3
    invoke-virtual {v6, v4, v2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->setValueFrom(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Object;)V
    :try_end_3
    .catch Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$Asn1UnexpectedTagException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_4

    :catch_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 255
    :cond_5
    :try_start_4
    invoke-virtual {v6, v4, v2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->setValueFrom(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Object;)V
    :try_end_4
    .catch Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException; {:try_start_4 .. :try_end_4} :catch_1

    :goto_4
    add-int/lit8 v5, v5, 0x1

    move v1, v5

    goto :goto_2

    :catch_1
    move-exception p0

    .line 260
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to parse "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 261
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 262
    invoke-virtual {v6}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser$AnnotatedField;->getField()Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_2
    move-exception p0

    .line 231
    new-instance p1, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    const-string v0, "Malformed data value"

    invoke-direct {p1, v0, p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :cond_6
    :goto_5
    return-object v2

    :catch_3
    move-exception p0

    goto :goto_6

    :catch_4
    move-exception p0

    .line 220
    :goto_6
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to instantiate "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static parseSetOf(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;
        }
    .end annotation

    .line 276
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 277
    invoke-virtual {p0}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;->contentsReader()Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValueReader;

    move-result-object p0

    .line 281
    :goto_0
    :try_start_0
    invoke-interface {p0}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValueReader;->readDataValue()Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;

    move-result-object v1
    :try_end_0
    .catch Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValueFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    return-object v0

    .line 289
    :cond_0
    const-class v2, Ljava/nio/ByteBuffer;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 290
    invoke-virtual {v1}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;->getEncodedContents()Ljava/nio/ByteBuffer;

    move-result-object v1

    goto :goto_1

    .line 291
    :cond_1
    const-class v2, Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 292
    new-instance v2, Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;->getEncoded()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-direct {v2, v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1OpaqueObject;-><init>(Ljava/nio/ByteBuffer;)V

    move-object v1, v2

    goto :goto_1

    .line 294
    :cond_2
    invoke-static {v1, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1BerParser;->parse(Lnet/dongliu/apk/parser/cert/asn1/ber/BerDataValue;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    .line 296
    :goto_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :catch_0
    move-exception p0

    .line 283
    new-instance p1, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;

    const-string v0, "Malformed data value"

    invoke-direct {p1, v0, p0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DecodingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method
