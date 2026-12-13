.class final Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;
.super Ljava/lang/Object;
.source "Asn1DerEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AnnotatedField"
.end annotation


# instance fields
.field private final mAnnotation:Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;

.field private final mDataType:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

.field private final mDerTagClass:I

.field private final mDerTagNumber:I

.field private final mElementDataType:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

.field private final mField:Ljava/lang/reflect/Field;

.field private final mObject:Ljava/lang/Object;

.field private final mOptional:Z

.field private final mTagClass:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

.field private final mTagging:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/reflect/Field;Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1EncodingException;
        }
    .end annotation

    .line 319
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 320
    iput-object p1, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mObject:Ljava/lang/Object;

    .line 321
    iput-object p2, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mField:Ljava/lang/reflect/Field;

    .line 322
    iput-object p3, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mAnnotation:Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;

    .line 323
    invoke-interface {p3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;->type()Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    move-result-object p1

    iput-object p1, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mDataType:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    .line 324
    invoke-interface {p3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;->elementType()Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    move-result-object p2

    iput-object p2, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mElementDataType:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    .line 326
    invoke-interface {p3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;->cls()Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    move-result-object p2

    .line 327
    sget-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;->AUTOMATIC:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    const/4 v1, -0x1

    if-ne p2, v0, :cond_1

    .line 328
    invoke-interface {p3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;->tagNumber()I

    move-result p2

    if-eq p2, v1, :cond_0

    .line 329
    sget-object p2, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;->CONTEXT_SPECIFIC:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    goto :goto_0

    .line 331
    :cond_0
    sget-object p2, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;->UNIVERSAL:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    .line 334
    :cond_1
    :goto_0
    iput-object p2, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mTagClass:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    .line 335
    invoke-static {p2}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerEncoding;->getTagClass(Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;)I

    move-result p2

    iput p2, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mDerTagClass:I

    .line 338
    invoke-interface {p3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;->tagNumber()I

    move-result p2

    if-eq p2, v1, :cond_2

    .line 339
    invoke-interface {p3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;->tagNumber()I

    move-result p1

    goto :goto_2

    .line 340
    :cond_2
    sget-object p2, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->CHOICE:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    if-eq p1, p2, :cond_4

    sget-object p2, Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;->ANY:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    if-ne p1, p2, :cond_3

    goto :goto_1

    .line 343
    :cond_3
    invoke-static {p1}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerEncoding;->getTagNumber(Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;)I

    move-result p1

    goto :goto_2

    :cond_4
    :goto_1
    move p1, v1

    .line 345
    :goto_2
    iput p1, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mDerTagNumber:I

    .line 347
    invoke-interface {p3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;->tagging()Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    move-result-object p1

    iput-object p1, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mTagging:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    .line 348
    sget-object p2, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->EXPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    if-eq p1, p2, :cond_5

    sget-object p2, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->IMPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    if-ne p1, p2, :cond_6

    .line 349
    :cond_5
    invoke-interface {p3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;->tagNumber()I

    move-result p2

    if-eq p2, v1, :cond_7

    .line 354
    :cond_6
    invoke-interface {p3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;->optional()Z

    move-result p1

    iput-boolean p1, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mOptional:Z

    return-void

    .line 350
    :cond_7
    new-instance p2, Lnet/dongliu/apk/parser/cert/asn1/Asn1EncodingException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Tag number must be specified when tagging mode is "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1EncodingException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public getAnnotation()Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;
    .locals 1

    .line 362
    iget-object v0, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mAnnotation:Lnet/dongliu/apk/parser/cert/asn1/Asn1Field;

    return-object v0
.end method

.method public getField()Ljava/lang/reflect/Field;
    .locals 1

    .line 358
    iget-object v0, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mField:Ljava/lang/reflect/Field;

    return-object v0
.end method

.method public toDer()[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/dongliu/apk/parser/cert/asn1/Asn1EncodingException;
        }
    .end annotation

    .line 366
    iget-object v0, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mObject:Ljava/lang/Object;

    iget-object v1, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mField:Ljava/lang/reflect/Field;

    invoke-static {v0, v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder;->access$100(Ljava/lang/Object;Ljava/lang/reflect/Field;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    .line 368
    iget-boolean v0, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mOptional:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 371
    :cond_0
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1EncodingException;

    const-string v1, "Required field not set"

    invoke-direct {v0, v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1EncodingException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 374
    :cond_1
    iget-object v1, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mDataType:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    iget-object v2, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mElementDataType:Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;

    invoke-static {v0, v1, v2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$JavaToDerConverter;->toDer(Ljava/lang/Object;Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;Lnet/dongliu/apk/parser/cert/asn1/Asn1Type;)[B

    move-result-object v0

    .line 375
    sget-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$2;->$SwitchMap$net$dongliu$apk$parser$cert$asn1$Asn1Tagging:[I

    iget-object v2, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mTagging:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_6

    const/4 v3, 0x2

    if-eq v1, v3, :cond_5

    const/4 v2, 0x3

    if-ne v1, v2, :cond_4

    const/4 v1, 0x0

    .line 381
    aget-byte v2, v0, v1

    invoke-static {v2}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerEncoding;->getTagNumber(B)I

    move-result v2

    const/16 v3, 0x1f

    if-eq v2, v3, :cond_3

    .line 385
    iget v2, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mDerTagNumber:I

    if-ge v2, v3, :cond_2

    .line 389
    aget-byte v3, v0, v1

    invoke-static {v3, v2}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerEncoding;->setTagNumber(BI)B

    move-result v2

    aput-byte v2, v0, v1

    .line 390
    iget v3, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mDerTagClass:I

    invoke-static {v2, v3}, Lnet/dongliu/apk/parser/cert/asn1/ber/BerEncoding;->setTagClass(BI)B

    move-result v2

    aput-byte v2, v0, v1

    return-object v0

    .line 386
    :cond_2
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1EncodingException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported high tag number: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mDerTagNumber:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1EncodingException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 383
    :cond_3
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1EncodingException;

    const-string v1, "High-tag-number form not supported"

    invoke-direct {v0, v1}, Lnet/dongliu/apk/parser/cert/asn1/Asn1EncodingException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 393
    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown tagging mode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mTagging:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 379
    :cond_5
    iget v1, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mDerTagClass:I

    iget v3, p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder$AnnotatedField;->mDerTagNumber:I

    filled-new-array {v0}, [[B

    move-result-object v0

    invoke-static {v1, v2, v3, v0}, Lnet/dongliu/apk/parser/cert/asn1/Asn1DerEncoder;->access$200(IZI[[B)[B

    move-result-object v0

    :cond_6
    return-object v0
.end method
