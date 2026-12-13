.class public Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;
.super Ljava/lang/Object;
.source "XmlCoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/coder/xml/XmlCoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BagRootAttribute"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 662
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public decode(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 664
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;->decodeParent(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)V

    .line 665
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;->decodeAttrTypes(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)V

    return-void
.end method

.method public decodeAttrTypes(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 668
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getTypeBlock()Lcom/reandroid/arsc/chunk/TypeBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TypeBlock;->isTypeAttr()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 671
    :cond_0
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p2

    .line 672
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/ResTableMapEntry;->getValue()Lcom/reandroid/arsc/base/Block;

    move-result-object p2

    check-cast p2, Lcom/reandroid/arsc/array/ResValueMapArray;

    .line 673
    invoke-virtual {p2}, Lcom/reandroid/arsc/array/ResValueMapArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 674
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 675
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/value/ResValueMap;

    .line 676
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/ResValueMap;->getAttributeType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 680
    :cond_1
    invoke-virtual {p2}, Lcom/reandroid/arsc/array/ResValueMapArray;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_2

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    .line 682
    :goto_1
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/AttributeType;->getName()Ljava/lang/String;

    move-result-object v2

    .line 681
    invoke-virtual {v1, p1, v2, v4}, Lcom/reandroid/arsc/value/ResValueMap;->serializeAttribute(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method public decodeParent(Lorg/xmlpull/v1/XmlSerializer;Lcom/reandroid/arsc/value/Entry;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 686
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object v0

    .line 687
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->decodeParentId()Ljava/lang/String;

    move-result-object v1

    .line 688
    const-string v2, "parent"

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 689
    invoke-interface {p1, v3, v2, v1}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void

    .line 692
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->isStyle()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 693
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->childesCount()I

    move-result v0

    if-eqz v0, :cond_1

    .line 694
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gtz v0, :cond_1

    .line 695
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResourceEntry()Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p2

    invoke-virtual {p2}, Lcom/reandroid/arsc/model/ResourceEntry;->getConfigsCount()I

    move-result p2

    const/4 v0, 0x1

    if-le p2, v0, :cond_2

    .line 696
    :cond_1
    const-string p2, ""

    invoke-interface {p1, v3, v2, p2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_2
    return-void
.end method

.method public encode(Lcom/reandroid/xml/XMLAttribute;Lcom/reandroid/arsc/value/Entry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 708
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLAttribute;->getPrefix()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 711
    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLAttribute;->getName(Z)Ljava/lang/String;

    move-result-object v1

    .line 712
    invoke-virtual {p1, v0}, Lcom/reandroid/xml/XMLAttribute;->getValueAsString(Z)Ljava/lang/String;

    move-result-object p1

    .line 711
    invoke-virtual {p0, v1, p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;->encode(Ljava/lang/String;Ljava/lang/String;Lcom/reandroid/arsc/value/Entry;)V

    return-void

    .line 709
    :cond_0
    new-instance p2, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown root attribute: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/reandroid/xml/XMLAttribute;->getDebugText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public encode(Lcom/reandroid/xml/XMLElement;Lcom/reandroid/arsc/value/Entry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 701
    invoke-virtual {p1}, Lcom/reandroid/xml/XMLElement;->getAttributes()Ljava/util/Iterator;

    move-result-object p1

    .line 702
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 703
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/xml/XMLAttribute;

    .line 704
    invoke-virtual {p0, v0, p2}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;->encode(Lcom/reandroid/xml/XMLAttribute;Lcom/reandroid/arsc/value/Entry;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public encode(Ljava/lang/String;Ljava/lang/String;Lcom/reandroid/arsc/value/Entry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 715
    const-string v0, "name"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 716
    invoke-virtual {p0, p2, p3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;->encodeName(Ljava/lang/String;Lcom/reandroid/arsc/value/Entry;)V

    return-void

    .line 717
    :cond_0
    const-string v0, "parent"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 718
    invoke-virtual {p0, p2, p3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;->encodeParent(Ljava/lang/String;Lcom/reandroid/arsc/value/Entry;)V

    return-void

    .line 719
    :cond_1
    const-string v0, "formats"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 720
    invoke-virtual {p0, p2, p3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;->encodeFormats(Ljava/lang/String;Lcom/reandroid/arsc/value/Entry;)V

    return-void

    .line 722
    :cond_2
    invoke-static {p1}, Lcom/reandroid/arsc/value/AttributeType;->fromName(Ljava/lang/String;)Lcom/reandroid/arsc/value/AttributeType;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 724
    invoke-virtual {p0, p1, p2, p3}, Lcom/reandroid/arsc/coder/xml/XmlCoder$BagRootAttribute;->encodeType(Lcom/reandroid/arsc/value/AttributeType;Ljava/lang/String;Lcom/reandroid/arsc/value/Entry;)V

    :cond_3
    return-void
.end method

.method public encodeFormats(Ljava/lang/String;Lcom/reandroid/arsc/value/Entry;)V
    .locals 1

    const/4 v0, 0x1

    .line 755
    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/value/Entry;->ensureComplex(Z)V

    .line 756
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResValueMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object p2

    .line 757
    sget-object v0, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/array/ResValueMapArray;->getOrCreateType(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p2

    .line 759
    invoke-static {p1}, Lcom/reandroid/arsc/value/AttributeDataFormat;->parseValueTypes(Ljava/lang/String;)[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object p1

    .line 760
    invoke-static {p1}, Lcom/reandroid/arsc/value/AttributeDataFormat;->sum([Lcom/reandroid/arsc/value/AttributeDataFormat;)I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/value/ResValueMap;->setData(I)V

    return-void
.end method

.method public encodeName(Ljava/lang/String;Lcom/reandroid/arsc/value/Entry;)V
    .locals 1

    .line 775
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->isDefined()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_2

    .line 780
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 783
    :cond_1
    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/value/Entry;->setName(Ljava/lang/String;)Lcom/reandroid/arsc/item/SpecString;

    :cond_2
    :goto_0
    return-void
.end method

.method public encodeParent(Ljava/lang/String;Lcom/reandroid/arsc/value/Entry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 763
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    .line 764
    invoke-static {v0, p1}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 767
    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 770
    invoke-virtual {p2, v0}, Lcom/reandroid/arsc/value/Entry;->ensureComplex(Z)V

    .line 771
    invoke-virtual {p2}, Lcom/reandroid/arsc/value/Entry;->getResTableMapEntry()Lcom/reandroid/arsc/value/ResTableMapEntry;

    move-result-object p2

    iget p1, p1, Lcom/reandroid/arsc/coder/EncodeResult;->value:I

    invoke-virtual {p2, p1}, Lcom/reandroid/arsc/value/ResTableMapEntry;->setParentId(I)V

    return-void

    .line 768
    :cond_0
    new-instance p2, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    invoke-virtual {p1}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    return-void
.end method

.method public encodeType(Lcom/reandroid/arsc/value/AttributeType;Ljava/lang/String;Lcom/reandroid/arsc/value/Entry;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 731
    invoke-virtual {p3, v0}, Lcom/reandroid/arsc/value/Entry;->ensureComplex(Z)V

    .line 732
    invoke-virtual {p3}, Lcom/reandroid/arsc/value/Entry;->getResValueMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object v0

    .line 733
    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/array/ResValueMapArray;->getOrCreateType(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object p1

    .line 734
    invoke-virtual {p3}, Lcom/reandroid/arsc/value/Entry;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p3

    invoke-static {p3, p2}, Lcom/reandroid/arsc/coder/ValueCoder;->encodeReference(Lcom/reandroid/arsc/chunk/PackageBlock;Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 736
    invoke-virtual {p3}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result p2

    if-nez p2, :cond_0

    .line 739
    invoke-virtual {p1, p3}, Lcom/reandroid/arsc/value/ResValueMap;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void

    .line 737
    :cond_0
    new-instance p1, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    invoke-virtual {p3}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 742
    :cond_1
    invoke-static {p2}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p3

    if-eqz p3, :cond_3

    .line 744
    invoke-virtual {p3}, Lcom/reandroid/arsc/coder/EncodeResult;->isError()Z

    move-result p2

    if-nez p2, :cond_2

    .line 747
    invoke-virtual {p1, p3}, Lcom/reandroid/arsc/value/ResValueMap;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void

    .line 745
    :cond_2
    new-instance p1, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;

    invoke-virtual {p3}, Lcom/reandroid/arsc/coder/EncodeResult;->getError()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/reandroid/arsc/coder/xml/XmlEncodeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 751
    :cond_3
    invoke-static {p2}, Lcom/reandroid/arsc/coder/XmlSanitizer;->unEscapeUnQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 752
    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/value/ResValueMap;->setValueAsString(Ljava/lang/String;)V

    return-void
.end method
