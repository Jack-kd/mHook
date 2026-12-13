.class public Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;
.super Lcom/reandroid/arsc/chunk/Chunk;
.source "ResXmlDocumentChunk.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/arsc/chunk/Chunk<",
        "Lcom/reandroid/arsc/header/HeaderBlock;",
        ">;"
    }
.end annotation


# static fields
.field private static UNKNOWN_CHUNK_LOGGED:Z


# instance fields
.field private final mNodeList:Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

.field private mPackageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

.field private final mResXmlIDMap:Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

.field private final mResXmlStringPool:Lcom/reandroid/arsc/pool/ResXmlStringPool;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 36
    new-instance v0, Lcom/reandroid/arsc/header/HeaderBlock;

    sget-object v1, Lcom/reandroid/arsc/chunk/ChunkType;->XML:Lcom/reandroid/arsc/chunk/ChunkType;

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/header/HeaderBlock;-><init>(Lcom/reandroid/arsc/chunk/ChunkType;)V

    const/4 v1, 0x3

    invoke-direct {p0, v0, v1}, Lcom/reandroid/arsc/chunk/Chunk;-><init>(Lcom/reandroid/arsc/header/HeaderBlock;I)V

    .line 38
    new-instance v0, Lcom/reandroid/arsc/pool/ResXmlStringPool;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;-><init>(Z)V

    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->mResXmlStringPool:Lcom/reandroid/arsc/pool/ResXmlStringPool;

    .line 39
    new-instance v1, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    invoke-direct {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;-><init>()V

    iput-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->mResXmlIDMap:Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    .line 40
    new-instance v2, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    invoke-direct {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;-><init>()V

    iput-object v2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->mNodeList:Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    .line 42
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 43
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->addChild(Lcom/reandroid/arsc/base/Block;)V

    .line 44
    invoke-virtual {p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->addChild(Lcom/reandroid/arsc/base/Block;)V

    return-void
.end method

.method private static logUnknownChunkOnce(Lcom/reandroid/arsc/header/HeaderBlock;)V
    .locals 3

    .line 215
    sget-boolean v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->UNKNOWN_CHUNK_LOGGED:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 216
    sput-boolean v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->UNKNOWN_CHUNK_LOGGED:Z

    .line 217
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Read unknown chunk: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private readNext(Lcom/reandroid/arsc/io/BlockReader;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->isAvailable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 111
    :cond_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result v0

    .line 112
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object v2

    if-nez v2, :cond_1

    return v1

    .line 116
    :cond_1
    invoke-virtual {v2}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkType()Lcom/reandroid/arsc/chunk/ChunkType;

    move-result-object v3

    .line 117
    sget-object v4, Lcom/reandroid/arsc/chunk/ChunkType;->STRING:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v3, v4, :cond_2

    iget-object v4, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->mResXmlStringPool:Lcom/reandroid/arsc/pool/ResXmlStringPool;

    invoke-virtual {v4}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->size()I

    move-result v4

    if-nez v4, :cond_2

    .line 121
    iget-object v2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->mResXmlStringPool:Lcom/reandroid/arsc/pool/ResXmlStringPool;

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_0

    .line 122
    :cond_2
    sget-object v4, Lcom/reandroid/arsc/chunk/ChunkType;->XML_RESOURCE_MAP:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v3, v4, :cond_3

    iget-object v4, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->mResXmlIDMap:Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    invoke-virtual {v4}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->size()I

    move-result v4

    if-nez v4, :cond_3

    .line 123
    iget-object v2, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->mResXmlIDMap:Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    goto :goto_0

    .line 124
    :cond_3
    sget-object v4, Lcom/reandroid/arsc/chunk/ChunkType;->XML_CDATA:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v3, v4, :cond_4

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->document()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->newText()Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlTextNode;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 126
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->isAvailable()Z

    move-result p1

    return p1

    .line 127
    :cond_4
    sget-object v4, Lcom/reandroid/arsc/chunk/ChunkType;->XML:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v3, v4, :cond_5

    .line 128
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->document()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->newDocument()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 129
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->isAvailable()Z

    move-result p1

    return p1

    .line 130
    :cond_5
    sget-object v4, Lcom/reandroid/arsc/chunk/ChunkType;->XML_START_ELEMENT:Lcom/reandroid/arsc/chunk/ChunkType;

    if-eq v3, v4, :cond_8

    sget-object v4, Lcom/reandroid/arsc/chunk/ChunkType;->XML_START_NAMESPACE:Lcom/reandroid/arsc/chunk/ChunkType;

    if-ne v3, v4, :cond_6

    goto :goto_1

    .line 135
    :cond_6
    invoke-static {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->logUnknownChunkOnce(Lcom/reandroid/arsc/header/HeaderBlock;)V

    .line 136
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->document()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->newUnknown(Lcom/reandroid/arsc/chunk/ChunkType;)Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/reandroid/arsc/chunk/xml/UnknownResXmlNode;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 138
    :goto_0
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->isAvailable()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->getPosition()I

    move-result p1

    if-eq v0, p1, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    return v1

    .line 132
    :cond_8
    :goto_1
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->document()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 133
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->isAvailable()Z

    move-result p1

    return p1
.end method


# virtual methods
.method public clearEmptyElements()V
    .locals 2

    .line 194
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->document()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v0

    new-instance v1, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->removeElementsIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method document()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;
    .locals 1

    .line 207
    const-class v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->getParentInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    return-object v0
.end method

.method public getApkFile()Lcom/reandroid/arsc/ApkFile;
    .locals 1

    .line 144
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->document()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getApkFile()Lcom/reandroid/arsc/ApkFile;

    move-result-object v0

    return-object v0
.end method

.method public getBytes()[B
    .locals 2

    .line 59
    new-instance v0, Lcom/reandroid/common/BytesOutputStream;

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkSize()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/reandroid/common/BytesOutputStream;-><init>(I)V

    .line 62
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->writeBytes(Ljava/io/OutputStream;)I

    .line 63
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 66
    :catch_0
    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method public getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    .line 187
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->document()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    return-object v0
.end method

.method getNodeList()Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->mNodeList:Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    return-object v0
.end method

.method public getNodeListBlockInternal()Lcom/reandroid/arsc/container/BlockList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/arsc/container/BlockList<",
            "Lcom/reandroid/arsc/chunk/xml/ResXmlNode;",
            ">;"
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->mNodeList:Lcom/reandroid/arsc/chunk/xml/ResXmlNodeList;

    return-object v0
.end method

.method public getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 2

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->getApkFile()Lcom/reandroid/arsc/ApkFile;

    move-result-object v0

    .line 148
    iget-object v1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->mPackageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    if-eqz v0, :cond_1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 152
    :cond_0
    invoke-interface {v0}, Lcom/reandroid/arsc/ApkFile;->getLoadedTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 154
    invoke-virtual {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->selectPackageBlock(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    .line 155
    iput-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->mPackageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    return-object v0

    :cond_1
    :goto_0
    return-object v1
.end method

.method public getResXmlIDMap()Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->mResXmlIDMap:Lcom/reandroid/arsc/chunk/xml/ResXmlIDMap;

    return-object v0
.end method

.method public getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->mResXmlStringPool:Lcom/reandroid/arsc/pool/ResXmlStringPool;

    return-object v0
.end method

.method public getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 1

    .line 170
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 172
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 177
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->getApkFile()Lcom/reandroid/arsc/ApkFile;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 179
    invoke-interface {v0}, Lcom/reandroid/arsc/ApkFile;->getLoadedTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;
    .locals 1

    .line 190
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->clearEmptyElements()V

    .line 191
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->document()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->newElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v0

    return-object v0
.end method

.method public onChunkLoaded()V
    .locals 1

    .line 104
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/Chunk;->onChunkLoaded()V

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->document()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->linkStringReferences()V

    return-void
.end method

.method protected onChunkRefreshed()V
    .locals 0

    return-void
.end method

.method protected onPreRefresh()V
    .locals 1

    .line 198
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->clearEmptyElements()V

    .line 199
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->getNodeListBlockInternal()Lcom/reandroid/arsc/container/BlockList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/arsc/container/BlockList;->refresh()V

    .line 200
    invoke-super {p0}, Lcom/reandroid/arsc/chunk/Chunk;->onPreRefresh()V

    return-void
.end method

.method public onReadBytes(Lcom/reandroid/arsc/io/BlockReader;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->readHeaderBlock()Lcom/reandroid/arsc/header/InfoHeader;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 74
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkSize()I

    move-result v1

    if-ltz v1, :cond_4

    .line 78
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result v2

    if-gt v1, v2, :cond_3

    .line 82
    invoke-virtual {v0}, Lcom/reandroid/arsc/header/HeaderBlock;->getHeaderSize()I

    move-result v2

    if-lt v1, v2, :cond_2

    .line 85
    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->create(I)Lcom/reandroid/arsc/io/BlockReader;

    move-result-object v0

    .line 86
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->getHeaderBlock()Lcom/reandroid/arsc/header/HeaderBlock;

    move-result-object v1

    .line 87
    invoke-virtual {v1, v0}, Lcom/reandroid/arsc/header/HeaderBlock;->readBytes(Lcom/reandroid/arsc/io/BlockReader;)V

    .line 90
    sget-object v2, Lcom/reandroid/arsc/chunk/ChunkType;->XML:Lcom/reandroid/arsc/chunk/ChunkType;

    invoke-virtual {v1, v2}, Lcom/reandroid/arsc/header/HeaderBlock;->setType(Lcom/reandroid/arsc/chunk/ChunkType;)V

    .line 91
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->document()Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;

    move-result-object v2

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocument;->clear()V

    .line 92
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/io/BlockReader;->isAvailable()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 93
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->readNext(Lcom/reandroid/arsc/io/BlockReader;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 98
    :cond_1
    invoke-virtual {v1}, Lcom/reandroid/arsc/header/HeaderBlock;->getChunkSize()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/reandroid/arsc/io/BlockReader;->offset(I)V

    .line 99
    invoke-virtual {v0}, Lcom/reandroid/arsc/io/BlockReader;->close()V

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->onChunkLoaded()V

    return-void

    .line 83
    :cond_2
    new-instance p1, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Higher header size: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 79
    :cond_3
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Higher chunk size: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", available = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 80
    invoke-virtual {p1}, Lcom/reandroid/arsc/io/BlockReader;->available()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 76
    :cond_4
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Negative chunk size: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 72
    :cond_5
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not bin xml: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public refreshFull()V
    .locals 1

    .line 52
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->getStringPool()Lcom/reandroid/arsc/pool/ResXmlStringPool;

    move-result-object v0

    .line 53
    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->compressDuplicates()V

    .line 54
    invoke-virtual {v0}, Lcom/reandroid/arsc/pool/ResXmlStringPool;->removeUnusedStrings()Z

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->refresh()V

    return-void
.end method

.method selectPackageBlock(Lcom/reandroid/arsc/chunk/TableBlock;)Lcom/reandroid/arsc/chunk/PackageBlock;
    .locals 1

    .line 163
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOne()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-nez v0, :cond_0

    .line 165
    invoke-virtual {p1}, Lcom/reandroid/arsc/chunk/TableBlock;->pickOrEmptyPackage()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object p1

    return-object p1

    :cond_0
    return-object v0
.end method

.method public setPackageBlock(Lcom/reandroid/arsc/chunk/PackageBlock;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/reandroid/arsc/chunk/xml/ResXmlDocumentChunk;->mPackageBlock:Lcom/reandroid/arsc/chunk/PackageBlock;

    return-void
.end method
