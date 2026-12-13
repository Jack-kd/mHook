.class public Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;
.super Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;
.source "ResXmlPullParser.java"

# interfaces
.implements Landroid/content/res/XmlResourceParser;


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/chunk/xml/ResXmlNode;)V
    .locals 0

    .line 39
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlNode;->getParserEvents()Ljava/util/Iterator;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;-><init>(Ljava/util/Iterator;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Iterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlEvent;",
            ">;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlEventParser;-><init>(Ljava/util/Iterator;)V

    return-void
.end method

.method private convertValueToList(Ljava/lang/String;[Ljava/lang/String;I)I
    .locals 2

    .line 200
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 201
    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_1

    .line 202
    aget-object v1, p2, v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return p3
.end method

.method private getAttributeIntValue(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;I)I
    .locals 2

    if-eqz p1, :cond_0

    .line 212
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getType()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x10

    if-le v0, v1, :cond_0

    const/16 v1, 0x1f

    if-gt v0, v1, :cond_0

    .line 214
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p1

    return p1

    :cond_0
    return p2
.end method


# virtual methods
.method public close()V
    .locals 0

    return-void
.end method

.method public getAttributeBooleanValue(IZ)Z
    .locals 0

    .line 112
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getResXmlAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    .line 114
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getAttributeIntValue(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;I)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return p2
.end method

.method public getAttributeBooleanValue(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 0

    .line 55
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 p2, 0x0

    .line 57
    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getAttributeIntValue(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;I)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return p2

    :cond_1
    return p3
.end method

.method public getAttributeFloatValue(IF)F
    .locals 2

    .line 137
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getResXmlAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 139
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->FLOAT:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    .line 140
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    return p1

    :cond_0
    return p2
.end method

.method public getAttributeFloatValue(Ljava/lang/String;Ljava/lang/String;F)F
    .locals 1

    .line 80
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 82
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p2

    .line 83
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->FLOAT:Lcom/reandroid/arsc/value/ValueType;

    if-ne p2, v0, :cond_0

    .line 84
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    return p1

    :cond_0
    return p3
.end method

.method public getAttributeIntValue(II)I
    .locals 0

    .line 129
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getResXmlAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getAttributeIntValue(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;I)I

    move-result p1

    return p1
.end method

.method public getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 0

    .line 72
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    invoke-direct {p0, p1, p3}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getAttributeIntValue(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;I)I

    move-result p1

    return p1
.end method

.method public getAttributeListValue(I[Ljava/lang/String;I)I
    .locals 2

    .line 92
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getResXmlAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 94
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_1

    if-eqz p2, :cond_1

    array-length v0, p2

    if-nez v0, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->convertValueToList(Ljava/lang/String;[Ljava/lang/String;I)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    return p3
.end method

.method public getAttributeListValue(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)I
    .locals 1

    .line 102
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 104
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p2

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    if-ne p2, v0, :cond_1

    if-eqz p3, :cond_1

    array-length p2, p3

    if-nez p2, :cond_0

    goto :goto_0

    .line 108
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p3, p4}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->convertValueToList(Ljava/lang/String;[Ljava/lang/String;I)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    return p4
.end method

.method public getAttributeNameResource(I)I
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getResXmlAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 49
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getAttributeResourceValue(II)I
    .locals 2

    .line 121
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getResXmlAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 122
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    .line 123
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p1

    return p1

    :cond_0
    return p2
.end method

.method public getAttributeResourceValue(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 1

    .line 64
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 65
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object p2

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    if-ne p2, v0, :cond_0

    .line 66
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getData()I

    move-result p1

    return p1

    :cond_0
    return p3
.end method

.method public getAttributeUnsignedIntValue(II)I
    .locals 0

    .line 133
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getResXmlAttributeAt(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getAttributeIntValue(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;I)I

    move-result p1

    return p1
.end method

.method public getAttributeUnsignedIntValue(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 0

    .line 76
    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    invoke-direct {p0, p1, p3}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getAttributeIntValue(Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;I)I

    move-result p1

    return p1
.end method

.method public getClassAttribute()Ljava/lang/String;
    .locals 1

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 161
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getClassAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 163
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getIdAttribute()Ljava/lang/String;
    .locals 1

    .line 148
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 150
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getIdAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 152
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getIdAttributeResourceValue(I)I
    .locals 1

    .line 170
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 172
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getIdAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 174
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result p1

    :cond_0
    return p1
.end method

.method public getStyleAttribute()I
    .locals 1

    .line 181
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlPullParser;->getCurrentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 183
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getStyleAttribute()Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 185
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getNameId()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setInput(Ljava/io/InputStream;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 197
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;

    const-string p2, "Unsupported operation"

    invoke-direct {p1, p2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setInput(Ljava/io/Reader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 193
    new-instance p1, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v0, "Unsupported operation"

    invoke-direct {p1, v0}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
