.class public Lcom/reandroid/arsc/value/attribute/AttributeBag;
.super Ljava/lang/Object;
.source "AttributeBag.java"


# static fields
.field public static final TYPE_ENUM:S = 0x1s

.field public static final TYPE_FLAG:S = 0x2s


# instance fields
.field private final mBagItems:[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;


# direct methods
.method public constructor <init>([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/reandroid/arsc/value/attribute/AttributeBag;->mBagItems:[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    return-void
.end method

.method private countNonNull([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;)I
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 196
    :cond_0
    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v0, v1, :cond_2

    .line 198
    aget-object v3, p1, v0

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method public static create(Lcom/reandroid/arsc/array/ResValueMapArray;)Lcom/reandroid/arsc/value/attribute/AttributeBag;
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 262
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 265
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/array/ResValueMapArray;->getChildes()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->create(Ljava/util/List;)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 269
    :cond_1
    new-instance v0, Lcom/reandroid/arsc/value/attribute/AttributeBag;

    invoke-direct {v0, p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;-><init>([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;)V

    :cond_2
    :goto_0
    return-object v0
.end method

.method public static create(Lcom/reandroid/arsc/value/Entry;)Lcom/reandroid/arsc/value/attribute/AttributeBag;
    .locals 0

    if-eqz p0, :cond_0

    .line 257
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/Entry;->getResValueMapArray()Lcom/reandroid/arsc/array/ResValueMapArray;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->create(Lcom/reandroid/arsc/array/ResValueMapArray;)Lcom/reandroid/arsc/value/attribute/AttributeBag;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private indexOf([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;I)I
    .locals 4

    const/4 v0, 0x0

    .line 155
    :goto_0
    array-length v1, p1

    const/4 v2, -0x1

    if-ge v0, v1, :cond_4

    .line 156
    aget-object v1, p1, v0

    if-nez v1, :cond_0

    goto :goto_1

    .line 160
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getData()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    and-int v3, v1, p2

    if-ne v3, p2, :cond_2

    return v2

    :cond_2
    if-ne v3, v1, :cond_3

    :goto_1
    return v0

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return v2
.end method

.method public static isAttribute(Lcom/reandroid/arsc/value/ResTableMapEntry;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 275
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/ResTableMapEntry;->listResValueMap()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->create(Ljava/util/List;)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method private removeNull([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 5

    .line 175
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->countNonNull([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 179
    :cond_0
    new-array v0, v0, [Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    .line 181
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_2

    .line 183
    aget-object v4, p1, v2

    if-eqz v4, :cond_1

    .line 185
    aput-object v4, v0, v3

    add-int/lit8 v3, v3, 0x1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private searchEnumValue(I)Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 5

    .line 117
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getBagItems()[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    .line 118
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 119
    invoke-virtual {v3}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isType()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 122
    :cond_0
    invoke-virtual {v3}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getData()I

    move-result v4

    if-ne p1, v4, :cond_1

    return-object v3

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private searchFlagValue(I)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 8

    .line 131
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getBagItems()[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    .line 132
    array-length v1, v0

    .line 133
    new-array v2, v1, [Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_4

    .line 135
    aget-object v5, v0, v4

    .line 136
    invoke-virtual {v5}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isType()Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_1

    .line 139
    :cond_0
    invoke-virtual {v5}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getData()I

    move-result v6

    and-int v7, p1, v6

    if-eq v7, v6, :cond_1

    goto :goto_1

    :cond_1
    if-ne p1, v6, :cond_2

    const/4 p1, 0x1

    .line 144
    new-array p1, p1, [Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    aput-object v5, p1, v3

    return-object p1

    .line 146
    :cond_2
    invoke-direct {p0, v2, v6}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->indexOf([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;I)I

    move-result v6

    if-ltz v6, :cond_3

    .line 148
    aput-object v5, v2, v6

    :cond_3
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 151
    :cond_4
    invoke-direct {p0, v2}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->removeNull([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public contains(Lcom/reandroid/arsc/value/AttributeDataFormat;)Z
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->contains(Lcom/reandroid/arsc/value/AttributeDataFormat;)Z

    move-result p1

    return p1
.end method

.method public decodeAttributeValue(I)Ljava/lang/String;
    .locals 1

    .line 91
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->searchValue(I)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p1

    const/4 v0, 0x0

    .line 92
    invoke-static {p1, v0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->toString([Lcom/reandroid/arsc/value/attribute/AttributeBagItem;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 3

    .line 39
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->encodeEnumOrFlagValue(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 43
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormats()[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 45
    invoke-static {p1, v0}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;[Lcom/reandroid/arsc/value/AttributeDataFormat;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p1

    if-eqz p1, :cond_1

    return-object p1

    .line 50
    :cond_1
    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isCompatible(Lcom/reandroid/arsc/value/ValueType;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 51
    new-instance p1, Lcom/reandroid/arsc/coder/EncodeResult;

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    const/4 v1, -0x1

    invoke-direct {p1, v0, v1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object p1

    .line 53
    :cond_2
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isEnumOrFlag()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 54
    new-instance p1, Lcom/reandroid/arsc/coder/EncodeResult;

    const-string v0, "Invalid attribute enum/flag/value"

    invoke-direct {p1, v0}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 56
    :cond_3
    new-instance p1, Lcom/reandroid/arsc/coder/EncodeResult;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Incompatible attribute value, expected formats "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 57
    invoke-static {v0}, Lcom/reandroid/arsc/value/AttributeDataFormat;->toString([Lcom/reandroid/arsc/value/AttributeDataFormat;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Ljava/lang/String;)V

    return-object p1
.end method

.method public encodeEnumOrFlagValue(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 8

    const/4 v0, 0x0

    if-eqz p1, :cond_7

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isEnumOrFlag()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x1

    .line 63
    new-array v2, v1, [Lcom/reandroid/arsc/value/AttributeDataFormat;

    sget-object v3, Lcom/reandroid/arsc/value/AttributeDataFormat;->INTEGER:Lcom/reandroid/arsc/value/AttributeDataFormat;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 64
    invoke-static {p1, v2}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;[Lcom/reandroid/arsc/value/AttributeDataFormat;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object v2

    if-eqz v2, :cond_1

    return-object v2

    .line 71
    :cond_1
    const-string v2, "[\\s|]+"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 72
    array-length v2, p1

    move v3, v4

    move v5, v3

    :goto_0
    if-ge v4, v2, :cond_4

    aget-object v6, p1, v4

    .line 73
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 74
    invoke-virtual {p0, v6}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->searchByName(Ljava/lang/String;)Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v7

    if-nez v7, :cond_2

    .line 76
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_3

    return-object v0

    .line 81
    :cond_2
    invoke-virtual {v7}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object v3

    invoke-virtual {v3}, Lcom/reandroid/arsc/value/ResValueMap;->getData()I

    move-result v3

    or-int/2addr v3, v5

    move v5, v3

    move v3, v1

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    if-nez v3, :cond_5

    return-object v0

    .line 87
    :cond_5
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isFlag()Z

    move-result p1

    if-eqz p1, :cond_6

    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->HEX:Lcom/reandroid/arsc/value/ValueType;

    goto :goto_1

    :cond_6
    sget-object p1, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    .line 88
    :goto_1
    new-instance v0, Lcom/reandroid/arsc/coder/EncodeResult;

    invoke-direct {v0, p1, v5}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    :cond_7
    :goto_2
    return-object v0
.end method

.method public find(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 5

    .line 219
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getBagItems()[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 220
    invoke-virtual {v3}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getType()Lcom/reandroid/arsc/value/AttributeType;

    move-result-object v4

    if-ne v4, p1, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getBagItems()[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/reandroid/arsc/value/attribute/AttributeBag;->mBagItems:[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    return-object v0
.end method

.method public getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 2

    .line 212
    sget-object v0, Lcom/reandroid/arsc/value/AttributeType;->FORMATS:Lcom/reandroid/arsc/value/AttributeType;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->find(Lcom/reandroid/arsc/value/AttributeType;)Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    if-nez v0, :cond_0

    .line 214
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getBagItems()[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    :cond_0
    return-object v0
.end method

.method public getFormats()[Lcom/reandroid/arsc/value/AttributeDataFormat;
    .locals 1

    .line 209
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getDataFormats()[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object v0

    return-object v0
.end method

.method public isCompatible(Lcom/reandroid/arsc/value/ValueType;)Z
    .locals 1

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormats()[Lcom/reandroid/arsc/value/AttributeDataFormat;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/reandroid/arsc/value/AttributeDataFormat;->contains([Lcom/reandroid/arsc/value/AttributeDataFormat;Lcom/reandroid/arsc/value/ValueType;)Z

    move-result p1

    return p1
.end method

.method public isEnum()Z
    .locals 1

    .line 233
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isEnum()Z

    move-result v0

    return v0
.end method

.method public isEnumOrFlag()Z
    .locals 1

    .line 227
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isFlag()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isEnum()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public isEqualType(Lcom/reandroid/arsc/value/AttributeDataFormat;)Z
    .locals 1

    .line 33
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isEqualType(Lcom/reandroid/arsc/value/AttributeDataFormat;)Z

    move-result p1

    return p1
.end method

.method public isFlag()Z
    .locals 1

    .line 230
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isFlag()Z

    move-result v0

    return v0
.end method

.method public searchByName(Ljava/lang/String;)Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 5

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getBagItems()[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    .line 96
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 97
    invoke-virtual {v3}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->isType()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 100
    :cond_0
    invoke-virtual {v3}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getNameOrHex()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public searchValue(I)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;
    .locals 2

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->isFlag()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 108
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->searchFlagValue(I)[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p1

    return-object p1

    .line 110
    :cond_0
    invoke-direct {p0, p1}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->searchEnumValue(I)Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    .line 112
    new-array v0, v0, [Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    return-object v0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    .line 238
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getBagItems()[Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v0

    .line 239
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 240
    invoke-virtual {p0}, Lcom/reandroid/arsc/value/attribute/AttributeBag;->getFormat()Lcom/reandroid/arsc/value/attribute/AttributeBagItem;

    move-result-object v2

    .line 241
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->getBagItem()Lcom/reandroid/arsc/value/ResValueMap;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/value/ResValueMap;->getEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 243
    invoke-virtual {v2}, Lcom/reandroid/arsc/value/Entry;->getSpecString()Lcom/reandroid/arsc/item/SpecString;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 245
    :cond_0
    array-length v2, v0

    .line 246
    const-string v3, ", childes="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    .line 248
    aget-object v4, v0, v3

    .line 249
    const-string v5, "\n    ["

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "]  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    invoke-virtual {v4}, Lcom/reandroid/arsc/value/attribute/AttributeBagItem;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 252
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
