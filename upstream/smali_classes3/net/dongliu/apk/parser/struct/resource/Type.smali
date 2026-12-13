.class public Lnet/dongliu/apk/parser/struct/resource/Type;
.super Ljava/lang/Object;
.source "Type.java"


# instance fields
.field private buffer:Ljava/nio/ByteBuffer;

.field private density:I

.field private id:S

.field private keyStringPool:Lnet/dongliu/apk/parser/struct/StringPool;

.field private locale:Ljava/util/Locale;

.field private name:Ljava/lang/String;

.field private offsets:[J

.field private stringPool:Lnet/dongliu/apk/parser/struct/StringPool;


# direct methods
.method public constructor <init>(Lnet/dongliu/apk/parser/struct/resource/TypeHeader;)V
    .locals 3

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->getId()S

    move-result v0

    iput-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->id:S

    .line 30
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->getConfig()Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;

    move-result-object p1

    .line 31
    new-instance v0, Ljava/util/Locale;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->getCountry()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->locale:Ljava/util/Locale;

    .line 32
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->getDensity()I

    move-result p1

    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->density:I

    return-void
.end method

.method private readResourceEntry()Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;
    .locals 8

    .line 50
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    int-to-long v0, v0

    .line 51
    new-instance v2, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;

    invoke-direct {v2}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;-><init>()V

    .line 53
    iget-object v3, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v3}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v3

    invoke-virtual {v2, v3}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->setSize(I)V

    .line 54
    iget-object v3, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v3}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v3

    invoke-virtual {v2, v3}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->setFlags(I)V

    .line 55
    iget-object v3, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    int-to-long v3, v3

    .line 56
    iget-object v5, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->keyStringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    long-to-int v3, v3

    invoke-virtual {v5, v3}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v3

    .line 57
    invoke-virtual {v2, v3}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->setKey(Ljava/lang/String;)V

    .line 59
    invoke-virtual {v2}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->getFlags()I

    move-result v3

    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_1

    .line 60
    new-instance v3, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;

    invoke-direct {v3, v2}, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;-><init>(Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;)V

    .line 63
    iget-object v4, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->setParent(J)V

    .line 64
    iget-object v4, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->setCount(J)V

    .line 66
    iget-object v4, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->getSize()I

    move-result v2

    int-to-long v5, v2

    add-long/2addr v0, v5

    invoke-static {v4, v0, v1}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    .line 69
    invoke-virtual {v3}, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->getCount()J

    move-result-wide v0

    long-to-int v0, v0

    new-array v0, v0, [Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;

    const/4 v1, 0x0

    :goto_0
    int-to-long v4, v1

    .line 70
    invoke-virtual {v3}, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->getCount()J

    move-result-wide v6

    cmp-long v2, v4, v6

    if-gez v2, :cond_0

    .line 71
    invoke-direct {p0}, Lnet/dongliu/apk/parser/struct/resource/Type;->readResourceTableMap()Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 74
    :cond_0
    invoke-virtual {v3, v0}, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->setResourceTableMaps([Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;)V

    return-object v3

    .line 77
    :cond_1
    iget-object v3, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->getSize()I

    move-result v4

    int-to-long v4, v4

    add-long/2addr v0, v4

    invoke-static {v3, v0, v1}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    .line 78
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->buffer:Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-static {v0, v1}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readResValue(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPool;)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->setValue(Lnet/dongliu/apk/parser/struct/ResourceValue;)V

    return-object v2
.end method

.method private readResourceTableMap()Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;
    .locals 5

    .line 84
    new-instance v0, Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;-><init>()V

    .line 85
    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;->setNameRef(J)V

    .line 86
    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->buffer:Ljava/nio/ByteBuffer;

    iget-object v2, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-static {v1, v2}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readResValue(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPool;)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;->setResValue(Lnet/dongliu/apk/parser/struct/ResourceValue;)V

    .line 88
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;->getNameRef()J

    move-result-wide v1

    const-wide/32 v3, 0x2000000

    and-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_0

    return-object v0

    .line 90
    :cond_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;->getNameRef()J

    return-object v0
.end method


# virtual methods
.method public getBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    .line 131
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->buffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getDensity()I
    .locals 1

    .line 155
    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->density:I

    return v0
.end method

.method public getId()S
    .locals 1

    .line 107
    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->id:S

    return v0
.end method

.method public getKeyStringPool()Lnet/dongliu/apk/parser/struct/StringPool;
    .locals 1

    .line 123
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->keyStringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    return-object v0
.end method

.method public getLocale()Ljava/util/Locale;
    .locals 1

    .line 115
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->locale:Ljava/util/Locale;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getOffsets()[J
    .locals 1

    .line 139
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->offsets:[J

    return-object v0
.end method

.method public getResourceEntry(I)Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;
    .locals 5

    .line 36
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->offsets:[J

    array-length v1, v0

    const/4 v2, 0x0

    if-lt p1, v1, :cond_0

    return-object v2

    .line 40
    :cond_0
    aget-wide v3, v0, p1

    const-wide v0, 0xffffffffL

    cmp-long p1, v3, v0

    if-nez p1, :cond_1

    return-object v2

    .line 45
    :cond_1
    iget-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {p1, v3, v4}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    .line 46
    invoke-direct {p0}, Lnet/dongliu/apk/parser/struct/resource/Type;->readResourceEntry()Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;

    move-result-object p1

    return-object p1
.end method

.method public getStringPool()Lnet/dongliu/apk/parser/struct/StringPool;
    .locals 1

    .line 147
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    return-object v0
.end method

.method public setBuffer(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->buffer:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public setId(S)V
    .locals 0

    .line 111
    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->id:S

    return-void
.end method

.method public setKeyStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->keyStringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    return-void
.end method

.method public setLocale(Ljava/util/Locale;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->locale:Ljava/util/Locale;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->name:Ljava/lang/String;

    return-void
.end method

.method public setOffsets([J)V
    .locals 0

    .line 143
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->offsets:[J

    return-void
.end method

.method public setStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Type{name=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-short v1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->id:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", locale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/resource/Type;->locale:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
