.class public Lnet/dongliu/apk/parser/parser/ResourceTableParser;
.super Ljava/lang/Object;
.source "ResourceTableParser.java"


# instance fields
.field private buffer:Ljava/nio/ByteBuffer;

.field private byteOrder:Ljava/nio/ByteOrder;

.field private locales:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/util/Locale;",
            ">;"
        }
    .end annotation
.end field

.field private resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

.field private stringPool:Lnet/dongliu/apk/parser/struct/StringPool;


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->byteOrder:Ljava/nio/ByteOrder;

    .line 42
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    .line 43
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->byteOrder:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 44
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->locales:Ljava/util/Set;

    return-void
.end method

.method private readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;
    .locals 7

    .line 165
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    int-to-long v0, v0

    .line 167
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v2

    .line 168
    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v3}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v3

    .line 169
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    long-to-int v4, v4

    if-eqz v2, :cond_2

    const/4 v5, 0x1

    if-eq v2, v5, :cond_1

    const/4 v5, 0x2

    if-eq v2, v5, :cond_0

    packed-switch v2, :pswitch_data_0

    .line 225
    new-instance v0, Lnet/dongliu/apk/parser/exception/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected chunk Type: 0x"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 216
    :pswitch_0
    new-instance v2, Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;

    int-to-long v4, v4

    invoke-direct {v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;-><init>(IJ)V

    .line 217
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;->setCount(J)V

    .line 218
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v5, v3

    add-long/2addr v0, v5

    invoke-static {v4, v0, v1}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v2

    .line 197
    :pswitch_1
    new-instance v2, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;

    int-to-long v4, v4

    invoke-direct {v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;-><init>(IJ)V

    .line 198
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v4

    invoke-virtual {v2, v4}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->setId(S)V

    .line 199
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v4

    invoke-virtual {v2, v4}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->setRes0(S)V

    .line 200
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v4

    invoke-virtual {v2, v4}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->setRes1(I)V

    .line 201
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->setEntryCount(J)V

    .line 202
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v5, v3

    add-long/2addr v0, v5

    invoke-static {v4, v0, v1}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v2

    .line 205
    :pswitch_2
    new-instance v2, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;

    int-to-long v4, v4

    invoke-direct {v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;-><init>(IJ)V

    .line 206
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v4

    invoke-virtual {v2, v4}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->setId(S)V

    .line 207
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v4

    invoke-virtual {v2, v4}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->setRes0(S)V

    .line 208
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v4

    invoke-virtual {v2, v4}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->setRes1(I)V

    .line 209
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->setEntryCount(J)V

    .line 210
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->setEntriesStart(J)V

    .line 211
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readResTableConfig()Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;

    move-result-object v4

    invoke-virtual {v2, v4}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->setConfig(Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;)V

    .line 212
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v5, v3

    add-long/2addr v0, v5

    invoke-static {v4, v0, v1}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v2

    .line 187
    :pswitch_3
    new-instance v2, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;

    int-to-long v4, v4

    invoke-direct {v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;-><init>(IJ)V

    .line 188
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->setId(J)V

    .line 189
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    const/16 v5, 0x80

    invoke-static {v4, v5}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readStringUTF16(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->setName(Ljava/lang/String;)V

    .line 190
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->setTypeStrings(J)V

    .line 191
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->setLastPublicType(J)V

    .line 192
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->setKeyStrings(J)V

    .line 193
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->setLastPublicKey(J)V

    .line 194
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v5, v3

    add-long/2addr v0, v5

    invoke-static {v4, v0, v1}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v2

    .line 173
    :cond_0
    new-instance v2, Lnet/dongliu/apk/parser/struct/resource/ResourceTableHeader;

    invoke-direct {v2, v3, v4}, Lnet/dongliu/apk/parser/struct/resource/ResourceTableHeader;-><init>(II)V

    .line 174
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/ResourceTableHeader;->setPackageCount(J)V

    .line 175
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v5, v3

    add-long/2addr v0, v5

    invoke-static {v4, v0, v1}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v2

    .line 178
    :cond_1
    new-instance v2, Lnet/dongliu/apk/parser/struct/StringPoolHeader;

    int-to-long v4, v4

    invoke-direct {v2, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;-><init>(IJ)V

    .line 179
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStringCount(J)V

    .line 180
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStyleCount(J)V

    .line 181
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setFlags(J)V

    .line 182
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStringsStart(J)V

    .line 183
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lnet/dongliu/apk/parser/struct/StringPoolHeader;->setStylesStart(J)V

    .line 184
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v5, v3

    add-long/2addr v0, v5

    invoke-static {v4, v0, v1}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    return-object v2

    .line 222
    :cond_2
    :pswitch_4
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v5, v3

    add-long/2addr v0, v5

    invoke-static {v2, v0, v1}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    .line 223
    new-instance v0, Lnet/dongliu/apk/parser/struct/resource/NullHeader;

    invoke-direct {v0, v3, v4}, Lnet/dongliu/apk/parser/struct/resource/NullHeader;-><init>(II)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x200
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method

.method private readPackage(Lnet/dongliu/apk/parser/struct/resource/PackageHeader;)Lnet/dongliu/apk/parser/utils/Pair;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnet/dongliu/apk/parser/struct/resource/PackageHeader;",
            ")",
            "Lnet/dongliu/apk/parser/utils/Pair<",
            "Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;",
            "Lnet/dongliu/apk/parser/struct/resource/PackageHeader;",
            ">;"
        }
    .end annotation

    .line 70
    new-instance v0, Lnet/dongliu/apk/parser/utils/Pair;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/utils/Pair;-><init>()V

    .line 72
    new-instance v1, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;

    invoke-direct {v1, p1}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;-><init>(Lnet/dongliu/apk/parser/struct/resource/PackageHeader;)V

    .line 73
    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/utils/Pair;->setLeft(Ljava/lang/Object;)V

    .line 75
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    int-to-long v2, v2

    .line 77
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->getTypeStrings()I

    move-result v4

    if-lez v4, :cond_0

    .line 78
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->getTypeStrings()I

    move-result v5

    int-to-long v5, v5

    add-long/2addr v5, v2

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->getHeaderSize()I

    move-result v7

    int-to-long v7, v7

    sub-long/2addr v5, v7

    invoke-static {v4, v5, v6}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    .line 79
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    .line 80
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v5

    check-cast v5, Lnet/dongliu/apk/parser/struct/StringPoolHeader;

    .line 79
    invoke-static {v4, v5}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readStringPool(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPoolHeader;)Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object v4

    invoke-virtual {v1, v4}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->setTypeStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V

    .line 84
    :cond_0
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->getKeyStrings()I

    move-result v4

    if-lez v4, :cond_1

    .line 85
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->getKeyStrings()I

    move-result v5

    int-to-long v5, v5

    add-long/2addr v2, v5

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->getHeaderSize()I

    move-result p1

    int-to-long v5, p1

    sub-long/2addr v2, v5

    invoke-static {v4, v2, v3}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    .line 86
    iget-object p1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    .line 87
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v2

    check-cast v2, Lnet/dongliu/apk/parser/struct/StringPoolHeader;

    .line 86
    invoke-static {p1, v2}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readStringPool(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPoolHeader;)Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object p1

    invoke-virtual {v1, p1}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->setKeyStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V

    .line 92
    :cond_1
    :goto_0
    iget-object p1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 93
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object p1

    .line 94
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    int-to-long v2, v2

    .line 95
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result v4

    if-eqz v4, :cond_5

    const/4 v5, 0x0

    packed-switch v4, :pswitch_data_0

    .line 156
    new-instance v0, Lnet/dongliu/apk/parser/exception/ParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unexpected chunk type: 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getChunkType()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 142
    :pswitch_0
    move-object v4, p1

    check-cast v4, Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;

    const-wide/16 v5, 0x0

    .line 143
    :goto_1
    invoke-virtual {v4}, Lnet/dongliu/apk/parser/struct/resource/LibraryHeader;->getCount()I

    move-result v7

    int-to-long v7, v7

    cmp-long v7, v5, v7

    if-gez v7, :cond_2

    .line 144
    iget-object v7, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    .line 145
    iget-object v8, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    const/16 v9, 0x80

    invoke-static {v8, v9}, Lnet/dongliu/apk/parser/utils/Buffers;->readZeroTerminatedString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v8

    .line 146
    new-instance v9, Lnet/dongliu/apk/parser/struct/resource/LibraryEntry;

    invoke-direct {v9, v7, v8}, Lnet/dongliu/apk/parser/struct/resource/LibraryEntry;-><init>(ILjava/lang/String;)V

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    goto :goto_1

    .line 149
    :cond_2
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/ChunkHeader;->getBodySize()I

    move-result p1

    int-to-long v5, p1

    add-long/2addr v2, v5

    invoke-static {v4, v2, v3}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    goto :goto_0

    .line 97
    :pswitch_1
    check-cast p1, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;

    .line 98
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->getEntryCount()I

    move-result v4

    new-array v4, v4, [J

    .line 99
    :goto_2
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->getEntryCount()I

    move-result v6

    if-ge v5, v6, :cond_3

    .line 100
    iget-object v6, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v6}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v6

    aput-wide v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 103
    :cond_3
    new-instance v5, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;

    invoke-direct {v5, p1}, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;-><init>(Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;)V

    .line 106
    invoke-virtual {v5, v4}, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->setEntryFlags([J)V

    .line 108
    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->getTypeStringPool()Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object v4

    .line 109
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->getId()S

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v4, v6}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v4

    .line 108
    invoke-virtual {v5, v4}, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->setName(Ljava/lang/String;)V

    .line 111
    invoke-virtual {v1, v5}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->addTypeSpec(Lnet/dongliu/apk/parser/struct/resource/TypeSpec;)V

    .line 112
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->getBodySize()I

    move-result p1

    int-to-long v5, p1

    add-long/2addr v2, v5

    invoke-static {v4, v2, v3}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    goto/16 :goto_0

    .line 115
    :pswitch_2
    check-cast p1, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;

    .line 117
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->getEntryCount()I

    move-result v4

    new-array v4, v4, [J

    .line 118
    :goto_3
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->getEntryCount()I

    move-result v6

    if-ge v5, v6, :cond_4

    .line 119
    iget-object v6, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v6}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v6

    aput-wide v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 122
    :cond_4
    new-instance v5, Lnet/dongliu/apk/parser/struct/resource/Type;

    invoke-direct {v5, p1}, Lnet/dongliu/apk/parser/struct/resource/Type;-><init>(Lnet/dongliu/apk/parser/struct/resource/TypeHeader;)V

    .line 123
    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->getTypeStringPool()Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object v6

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->getId()S

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-virtual {v6, v7}, Lnet/dongliu/apk/parser/struct/StringPool;->get(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lnet/dongliu/apk/parser/struct/resource/Type;->setName(Ljava/lang/String;)V

    .line 124
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->getEntriesStart()I

    move-result v6

    int-to-long v6, v6

    add-long/2addr v6, v2

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->getHeaderSize()I

    move-result v8

    int-to-long v8, v8

    sub-long/2addr v6, v8

    .line 125
    iget-object v8, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v8, v6, v7}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    .line 126
    iget-object v6, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 127
    iget-object v7, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->byteOrder:Ljava/nio/ByteOrder;

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 128
    invoke-virtual {v5, v6}, Lnet/dongliu/apk/parser/struct/resource/Type;->setBuffer(Ljava/nio/ByteBuffer;)V

    .line 129
    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->getKeyStringPool()Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object v6

    invoke-virtual {v5, v6}, Lnet/dongliu/apk/parser/struct/resource/Type;->setKeyStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V

    .line 130
    invoke-virtual {v5, v4}, Lnet/dongliu/apk/parser/struct/resource/Type;->setOffsets([J)V

    .line 131
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v5, v4}, Lnet/dongliu/apk/parser/struct/resource/Type;->setStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V

    .line 132
    invoke-virtual {v1, v5}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->addType(Lnet/dongliu/apk/parser/struct/resource/Type;)V

    .line 133
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->locales:Ljava/util/Set;

    invoke-virtual {v5}, Lnet/dongliu/apk/parser/struct/resource/Type;->getLocale()Ljava/util/Locale;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 134
    iget-object v4, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeHeader;->getBodySize()I

    move-result p1

    int-to-long v5, p1

    add-long/2addr v2, v5

    invoke-static {v4, v2, v3}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    goto/16 :goto_0

    .line 138
    :pswitch_3
    check-cast p1, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;

    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/utils/Pair;->setRight(Ljava/lang/Object;)V

    return-object v0

    .line 153
    :cond_5
    iget-object p1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    add-int/2addr v2, v3

    invoke-static {p1, v2}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;I)V

    goto/16 :goto_0

    :cond_6
    return-object v0

    :pswitch_data_0
    .packed-switch 0x200
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private readResTableConfig()Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;
    .locals 10

    .line 230
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    int-to-long v0, v0

    .line 231
    new-instance v2, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;

    invoke-direct {v2}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;-><init>()V

    .line 232
    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v3}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v3

    .line 235
    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->setMcc(S)V

    .line 236
    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->setMnc(S)V

    .line 238
    new-instance v5, Ljava/lang/String;

    iget-object v6, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    const/4 v7, 0x2

    invoke-static {v6, v7}, Lnet/dongliu/apk/parser/utils/Buffers;->readBytes(Ljava/nio/ByteBuffer;I)[B

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/String;-><init>([B)V

    const-string v6, "\u0000"

    const-string v8, ""

    invoke-virtual {v5, v6, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->setLanguage(Ljava/lang/String;)V

    .line 239
    new-instance v5, Ljava/lang/String;

    iget-object v9, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v9, v7}, Lnet/dongliu/apk/parser/utils/Buffers;->readBytes(Ljava/nio/ByteBuffer;I)[B

    move-result-object v7

    invoke-direct {v5, v7}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v5, v6, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->setCountry(Ljava/lang/String;)V

    .line 241
    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v5}, Lnet/dongliu/apk/parser/utils/Buffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->setOrientation(S)V

    .line 242
    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v5}, Lnet/dongliu/apk/parser/utils/Buffers;->readUByte(Ljava/nio/ByteBuffer;)S

    move-result v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->setTouchscreen(S)V

    .line 243
    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v5}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v5

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/struct/resource/ResTableConfig;->setDensity(I)V

    .line 245
    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    int-to-long v5, v5

    .line 246
    iget-object v7, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    sub-long/2addr v5, v0

    sub-long/2addr v3, v5

    long-to-int v0, v3

    invoke-static {v7, v0}, Lnet/dongliu/apk/parser/utils/Buffers;->skip(Ljava/nio/ByteBuffer;I)V

    return-object v2
.end method


# virtual methods
.method public getLocales()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Locale;",
            ">;"
        }
    .end annotation

    .line 255
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->locales:Ljava/util/Set;

    return-object v0
.end method

.method public getResourceTable()Lnet/dongliu/apk/parser/struct/resource/ResourceTable;
    .locals 1

    .line 251
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    return-object v0
.end method

.method public parse()V
    .locals 7

    .line 52
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v0

    check-cast v0, Lnet/dongliu/apk/parser/struct/resource/ResourceTableHeader;

    .line 55
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->buffer:Ljava/nio/ByteBuffer;

    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v2

    check-cast v2, Lnet/dongliu/apk/parser/struct/StringPoolHeader;

    invoke-static {v1, v2}, Lnet/dongliu/apk/parser/utils/ParseUtils;->readStringPool(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/StringPoolHeader;)Lnet/dongliu/apk/parser/struct/StringPool;

    move-result-object v1

    iput-object v1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    .line 57
    new-instance v1, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    invoke-direct {v1}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;-><init>()V

    iput-object v1, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    .line 58
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->setStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V

    .line 60
    invoke-direct {p0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readChunkHeader()Lnet/dongliu/apk/parser/struct/ChunkHeader;

    move-result-object v1

    check-cast v1, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;

    const/4 v2, 0x0

    :goto_0
    int-to-long v3, v2

    .line 61
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/resource/ResourceTableHeader;->getPackageCount()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    .line 62
    invoke-direct {p0, v1}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->readPackage(Lnet/dongliu/apk/parser/struct/resource/PackageHeader;)Lnet/dongliu/apk/parser/utils/Pair;

    move-result-object v1

    .line 63
    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/utils/Pair;->getLeft()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;

    invoke-virtual {v3, v4}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->addPackage(Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;)V

    .line 64
    invoke-virtual {v1}, Lnet/dongliu/apk/parser/utils/Pair;->getRight()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
