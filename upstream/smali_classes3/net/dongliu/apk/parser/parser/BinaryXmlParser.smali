.class public Lnet/dongliu/apk/parser/parser/BinaryXmlParser;
.super Ljava/lang/Object;
.source "BinaryXmlParser.java"


# static fields
.field private static final intAttributes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private buffer:Ljava/nio/ByteBuffer;

.field private byteOrder:Ljava/nio/ByteOrder;

.field private locale:Ljava/util/Locale;

.field private resourceMap:[Ljava/lang/String;

.field private final resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

.field private stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

.field private xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 200
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "screenOrientation"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "configChanges"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "windowSoftInputMode"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "launchMode"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "installLocation"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "protectionLevel"

    aput-object v3, v1, v2

    .line 201
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->intAttributes:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/resource/ResourceTable;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->byteOrder:Ljava/nio/ByteOrder;

    .line 41
    sget-object v0, Lnet/dongliu/apk/parser/utils/Locales;->any:Ljava/util/Locale;

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->locale:Ljava/util/Locale;

    .line 44
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    .line 45
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->byteOrder:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 46
    iput-object p2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    return-void
.end method

.method private getFinalValueAsString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 206
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 207
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "protectionLevel"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x5

    goto :goto_0

    :sswitch_1
    const-string v1, "launchMode"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_2
    const-string v1, "screenOrientation"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_3
    const-string v1, "configChanges"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_4
    const-string v1, "installLocation"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_5
    const-string v1, "windowSoftInputMode"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    return-object p2

    .line 219
    :pswitch_0
    invoke-static {v0}, Lnet/dongliu/apk/parser/parser/AttributeValues;->getProtectionLevel(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 215
    :pswitch_1
    invoke-static {v0}, Lnet/dongliu/apk/parser/parser/AttributeValues;->getLaunchMode(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 209
    :pswitch_2
    invoke-static {v0}, Lnet/dongliu/apk/parser/parser/AttributeValues;->getScreenOrientation(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 211
    :pswitch_3
    invoke-static {v0}, Lnet/dongliu/apk/parser/parser/AttributeValues;->getConfigChanges(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 217
    :pswitch_4
    invoke-static {v0}, Lnet/dongliu/apk/parser/parser/AttributeValues;->getInstallLocation(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 213
    :pswitch_5
    invoke-static {v0}, Lnet/dongliu/apk/parser/parser/AttributeValues;->getWindowSoftInputMode(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7fad7a8d -> :sswitch_5
        0x5525e70 -> :sswitch_4
        0xd28a921 -> :sswitch_3
        0xd90a1c4 -> :sswitch_2
        0x208ebff6 -> :sswitch_1
        0x7cf7702b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private readAttribute()Lnet/dongliu/apk/parser/struct/xml/Attribute;
    .locals 4

    .line 226
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    .line 227
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 228
    new-instance v2, Lnet/dongliu/apk/parser/struct/xml/Attribute;

    invoke-direct {v2}, Lnet/dongliu/apk/parser/struct/xml/Attribute;-><init>()V

    if-lez v0, :cond_0

    .line 230
    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v3, v0}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->setNamespace(Ljava/lang/String;)V

    .line 233
    :cond_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->setName(Ljava/lang/String;)V

    .line 234
    invoke-virtual {v2}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->resourceMap:[Ljava/lang/String;

    if-eqz v0, :cond_1

    array-length v3, v0

    if-ge v1, v3, :cond_1

    .line 236
    aget-object v0, v0, v1

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->setName(Ljava/lang/String;)V

    .line 240
    :cond_1
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    if-lez v0, :cond_2

    .line 242
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->setRawValue(Ljava/lang/String;)V

    .line 244
    :cond_2
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-static {v0, v1}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readResValue(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPool;)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object v0

    .line 245
    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->setTypedValue(Lnet/dongliu/apk/parser/struct/ResourceValue;)V

    return-object v2
.end method

.method private readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;
    .locals 9

    .line 288
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 292
    :cond_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    int-to-long v0, v0

    .line 293
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v2

    .line 294
    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v3}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v3

    .line 295
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    if-eqz v2, :cond_4

    const/4 v6, 0x1

    if-eq v2, v6, :cond_3

    const/4 v6, 0x3

    if-eq v2, v6, :cond_2

    const/16 v6, 0x180

    if-eq v2, v6, :cond_1

    packed-switch v2, :pswitch_data_0

    .line 325
    new-instance v0, Lnet/dongliu/apk/parser/exception/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected chunk type:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 317
    :pswitch_0
    new-instance v6, Lnet/dongliu/apk/parser/struct/xml/XmlNodeHeader;

    invoke-direct {v6, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeHeader;-><init>(IIJ)V

    .line 318
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    long-to-int v2, v4

    invoke-virtual {v6, v2}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeHeader;->setLineNum(I)V

    .line 319
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    long-to-int v2, v4

    invoke-virtual {v6, v2}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeHeader;->setCommentRef(I)V

    .line 320
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v3, v3

    add-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v6

    .line 310
    :cond_1
    iget-object v6, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v7, v3

    add-long/2addr v0, v7

    invoke-static {v6, v0, v1}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    .line 311
    new-instance v0, Lnet/dongliu/apk/parser/struct/xml/XmlResourceMapHeader;

    invoke-direct {v0, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/xml/XmlResourceMapHeader;-><init>(IIJ)V

    return-object v0

    .line 299
    :cond_2
    new-instance v0, Lnet/dongliu/apk/parser/struct/xml/XmlHeader;

    invoke-direct {v0, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/xml/XmlHeader;-><init>(IIJ)V

    return-object v0

    .line 301
    :cond_3
    new-instance v2, Lnet/dongliu/apk/parser/struct/StringPoolHeader;

    invoke-direct {v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;-><init>(IJ)V

    .line 302
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStringCount(J)V

    .line 303
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStyleCount(J)V

    .line 304
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setFlags(J)V

    .line 305
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStringsStart(J)V

    .line 306
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStylesStart(J)V

    .line 307
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v5, v3

    add-long/2addr v0, v5

    invoke-static {v4, v0, v1}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v2

    .line 323
    :cond_4
    new-instance v0, Lnet/dongliu/apk/parser/struct/xml/NullHeader;

    invoke-direct {v0, v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/xml/NullHeader;-><init>(IIJ)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x100
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private readXmlCData()Lnet/dongliu/apk/parser/struct/xml/XmlCData;
    .locals 3

    .line 128
    new-instance v0, Lnet/dongliu/apk/parser/struct/xml/XmlCData;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/struct/xml/XmlCData;-><init>()V

    .line 129
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    if-lez v1, :cond_0

    .line 131
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v2, v1}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->setData(Ljava/lang/String;)V

    .line 133
    :cond_0
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-static {v1, v2}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readResValue(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPool;)Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->setTypedData(Lnet/dongliu/apk/parser/struct/ResourceValue;)V

    return-object v0
.end method

.method private readXmlNamespaceEndTag()Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;
    .locals 4

    .line 264
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    .line 265
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 266
    new-instance v2, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;

    invoke-direct {v2}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;-><init>()V

    if-lez v0, :cond_0

    .line 268
    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v3, v0}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;->setPrefix(Ljava/lang/String;)V

    :cond_0
    if-lez v1, :cond_1

    .line 271
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;->setUri(Ljava/lang/String;)V

    :cond_1
    return-object v2
.end method

.method private readXmlNamespaceStartTag()Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;
    .locals 4

    .line 251
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    .line 252
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 253
    new-instance v2, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;

    invoke-direct {v2}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;-><init>()V

    if-lez v0, :cond_0

    .line 255
    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v3, v0}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;->setPrefix(Ljava/lang/String;)V

    :cond_0
    if-lez v1, :cond_1

    .line 258
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;->setUri(Ljava/lang/String;)V

    :cond_1
    return-object v2
.end method

.method private readXmlNodeEndTag()Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;
    .locals 4

    .line 144
    new-instance v0, Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;-><init>()V

    .line 145
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 146
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    if-lez v1, :cond_0

    .line 148
    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v3, v1}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;->setNamespace(Ljava/lang/String;)V

    .line 150
    :cond_0
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;->setName(Ljava/lang/String;)V

    .line 151
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;

    if-eqz v1, :cond_1

    .line 152
    invoke-interface {v1, v0}, Lnet/dongliu/apk/parser/parser/XmlStreamer;->onEndTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;)V

    :cond_1
    return-object v0
.end method

.method private readXmlNodeStartTag()Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;
    .locals 8

    .line 158
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    .line 159
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 160
    new-instance v2, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;

    invoke-direct {v2}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;-><init>()V

    if-lez v0, :cond_0

    .line 162
    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v3, v0}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->setNamespace(Ljava/lang/String;)V

    .line 164
    :cond_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->setName(Ljava/lang/String;)V

    .line 168
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    .line 169
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    .line 170
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v0

    .line 171
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    .line 172
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    .line 173
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    .line 176
    new-instance v1, Lnet/dongliu/apk/parser/struct/xml/Attributes;

    invoke-direct {v1, v0}, Lnet/dongliu/apk/parser/struct/xml/Attributes;-><init>(I)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_3

    .line 178
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readAttribute()Lnet/dongliu/apk/parser/struct/xml/Attribute;

    move-result-object v4

    .line 179
    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;

    if-eqz v5, :cond_2

    .line 180
    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    iget-object v6, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->locale:Ljava/util/Locale;

    invoke-virtual {v4, v5, v6}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 181
    sget-object v6, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->intAttributes:Ljava/util/Set;

    invoke-virtual {v4}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-static {v5}, Lnet/dongliu/apk/parser/utils/Strings;->isNumeric(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 183
    :try_start_0
    invoke-virtual {v4}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6, v5}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->getFinalValueAsString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 187
    :catch_0
    :cond_1
    invoke-virtual {v4, v5}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->setValue(Ljava/lang/String;)V

    .line 188
    invoke-virtual {v1, v3, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->set(ILnet/dongliu/apk/parser/struct/xml/Attribute;)V

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 191
    :cond_3
    invoke-virtual {v2, v1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->setAttributes(Lnet/dongliu/apk/parser/struct/xml/Attributes;)V

    .line 193
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;

    if-eqz v0, :cond_4

    .line 194
    invoke-interface {v0, v2}, Lnet/dongliu/apk/parser/parser/XmlStreamer;->onStartTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;)V

    :cond_4
    return-object v2
.end method

.method private readXmlResourceMap(Lnet/dongliu/apk/parser/struct/xml/XmlResourceMapHeader;)[J
    .locals 4

    .line 277
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlResourceMapHeader;->getBodySize()I

    move-result p1

    div-int/lit8 p1, p1, 0x4

    .line 278
    new-array v0, p1, [J

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    .line 280
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public getLocale()Ljava/util/Locale;
    .locals 1

    .line 336
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->locale:Ljava/util/Locale;

    return-object v0
.end method

.method public getXmlStreamer()Lnet/dongliu/apk/parser/parser/XmlStreamer;
    .locals 1

    .line 340
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;

    return-object v0
.end method

.method public parse()V
    .locals 6

    .line 53
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 58
    :cond_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    .line 68
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v0

    if-nez v0, :cond_1

    goto/16 :goto_3

    .line 73
    :cond_1
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Lnet/dongliu/apk/parser/utils/ParseUtils;->checkChunkType(II)V

    .line 74
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    check-cast v0, Lnet/dongliu/apk/parser/struct/StringPoolHeader;

    invoke-static {v1, v0}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readStringPool(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPoolHeader;)Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    .line 77
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v0

    if-nez v0, :cond_2

    goto/16 :goto_3

    .line 82
    :cond_2
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v1

    const/16 v2, 0x180

    if-ne v1, v2, :cond_4

    .line 83
    check-cast v0, Lnet/dongliu/apk/parser/struct/xml/XmlResourceMapHeader;

    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readXmlResourceMap(Lnet/dongliu/apk/parser/struct/xml/XmlResourceMapHeader;)[J

    move-result-object v0

    .line 84
    array-length v1, v0

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->resourceMap:[Ljava/lang/String;

    const/4 v1, 0x0

    .line 85
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_3

    .line 86
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->resourceMap:[Ljava/lang/String;

    aget-wide v3, v0, v1

    invoke-static {v3, v4}, Lnet/dongliu/apk/parser/struct/xml/Attribute$AttrIds;->getString(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 88
    :cond_3
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v0

    :cond_4
    :goto_1
    if-eqz v0, :cond_6

    .line 95
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    int-to-long v1, v1

    .line 96
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v3

    packed-switch v3, :pswitch_data_0

    .line 115
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v3

    const/16 v4, 0x100

    if-lt v3, v4, :cond_5

    .line 116
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v3

    const/16 v4, 0x17f

    if-gt v3, v4, :cond_5

    .line 117
    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getBodySize()I

    move-result v4

    invoke-static {v3, v4}, Lnet/dongliu/apk/parser/utils/Buffers;->skip(Ljava/nio/ByteBuffer;I)V

    goto :goto_2

    .line 112
    :pswitch_0
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readXmlCData()Lnet/dongliu/apk/parser/struct/xml/XmlCData;

    goto :goto_2

    .line 109
    :pswitch_1
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readXmlNodeEndTag()Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;

    goto :goto_2

    .line 106
    :pswitch_2
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readXmlNodeStartTag()Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;

    goto :goto_2

    .line 98
    :pswitch_3
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readXmlNamespaceEndTag()Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;

    move-result-object v3

    .line 99
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;

    invoke-interface {v4, v3}, Lnet/dongliu/apk/parser/parser/XmlStreamer;->onNamespaceEnd(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;)V

    goto :goto_2

    .line 102
    :pswitch_4
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readXmlNamespaceStartTag()Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;

    move-result-object v3

    .line 103
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;

    invoke-interface {v4, v3}, Lnet/dongliu/apk/parser/parser/XmlStreamer;->onNamespaceStart(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;)V

    .line 122
    :goto_2
    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getBodySize()I

    move-result v0

    int-to-long v4, v0

    add-long/2addr v1, v4

    invoke-static {v3, v1, v2}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    .line 123
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v0

    goto :goto_1

    .line 119
    :cond_5
    new-instance v1, Lnet/dongliu/apk/parser/exception/ParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected chunk type:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_6
    :goto_3
    return-void

    :pswitch_data_0
    .packed-switch 0x100
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setLocale(Ljava/util/Locale;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 331
    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->locale:Ljava/util/Locale;

    :cond_0
    return-void
.end method

.method public setXmlStreamer(Lnet/dongliu/apk/parser/parser/XmlStreamer;)V
    .locals 0

    .line 344
    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->xmlStreamer:Lnet/dongliu/apk/parser/parser/XmlStreamer;

    return-void
.end method
