.class public abstract Lnet/dongliu/apk/parser/AbstractApkFile;
.super Ljava/lang/Object;
.source "AbstractApkFile.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/dongliu/apk/parser/AbstractApkFile$CertificateFile;
    }
.end annotation


# static fields
.field private static final DEFAULT_LOCALE:Ljava/util/Locale;


# instance fields
.field private apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

.field private apkSigners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/ApkSigner;",
            ">;"
        }
    .end annotation
.end field

.field private apkV2Signers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/ApkV2Signer;",
            ">;"
        }
    .end annotation
.end field

.field private dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;

.field private iconPaths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/IconPath;",
            ">;"
        }
    .end annotation
.end field

.field private locales:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/util/Locale;",
            ">;"
        }
    .end annotation
.end field

.field private manifestParsed:Z

.field private manifestXml:Ljava/lang/String;

.field private preferredLocale:Ljava/util/Locale;

.field private resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

.field private resourceTableParsed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    sput-object v0, Lnet/dongliu/apk/parser/AbstractApkFile;->DEFAULT_LOCALE:Ljava/util/Locale;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    sget-object v0, Lnet/dongliu/apk/parser/AbstractApkFile;->DEFAULT_LOCALE:Ljava/util/Locale;

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->preferredLocale:Ljava/util/Locale;

    return-void
.end method

.method private mergeDexClasses([Lnet/dongliu/apk/parser/bean/DexClass;[Lnet/dongliu/apk/parser/bean/DexClass;)[Lnet/dongliu/apk/parser/bean/DexClass;
    .locals 3

    .line 343
    array-length v0, p1

    array-length v1, p2

    add-int/2addr v0, v1

    new-array v0, v0, [Lnet/dongliu/apk/parser/bean/DexClass;

    .line 344
    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 345
    array-length p1, p1

    array-length v1, p2

    invoke-static {p2, v2, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private newFileIcon(Ljava/lang/String;I)Lnet/dongliu/apk/parser/bean/Icon;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 287
    new-instance v0, Lnet/dongliu/apk/parser/bean/Icon;

    invoke-virtual {p0, p1}, Lnet/dongliu/apk/parser/AbstractApkFile;->getFileData(Ljava/lang/String;)[B

    move-result-object v1

    invoke-direct {v0, p1, p2, v1}, Lnet/dongliu/apk/parser/bean/Icon;-><init>(Ljava/lang/String;I[B)V

    return-object v0
.end method

.method private parseApkSigningBlock()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 148
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 149
    invoke-virtual {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->findApkSignBlock()Ljava/nio/ByteBuffer;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 151
    new-instance v2, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;

    invoke-direct {v2, v1}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;-><init>(Ljava/nio/ByteBuffer;)V

    .line 152
    invoke-virtual {v2}, Lnet/dongliu/apk/parser/parser/ApkSignBlockParser;->parse()Lnet/dongliu/apk/parser/struct/signingv2/ApkSigningBlock;

    move-result-object v1

    .line 153
    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/signingv2/ApkSigningBlock;->getSignerBlocks()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;

    .line 154
    invoke-virtual {v2}, Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;->getCertificates()Ljava/util/List;

    move-result-object v2

    .line 155
    invoke-static {v2}, Lnet/dongliu/apk/parser/parser/CertificateMetas;->from(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 156
    new-instance v3, Lnet/dongliu/apk/parser/bean/ApkV2Signer;

    invoke-direct {v3, v2}, Lnet/dongliu/apk/parser/bean/ApkV2Signer;-><init>(Ljava/util/List;)V

    .line 157
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 160
    :cond_0
    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkV2Signers:Ljava/util/List;

    return-void
.end method

.method private parseCertificates()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkSigners:Ljava/util/List;

    .line 129
    invoke-virtual {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->getAllCertificateData()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/dongliu/apk/parser/AbstractApkFile$CertificateFile;

    .line 130
    invoke-virtual {v1}, Lnet/dongliu/apk/parser/AbstractApkFile$CertificateFile;->getData()[B

    move-result-object v2

    invoke-static {v2}, Lnet/dongliu/apk/parser/parser/CertificateParser;->getInstance([B)Lnet/dongliu/apk/parser/parser/CertificateParser;

    move-result-object v2

    .line 131
    invoke-virtual {v2}, Lnet/dongliu/apk/parser/parser/CertificateParser;->parse()Ljava/util/List;

    move-result-object v2

    .line 132
    iget-object v3, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkSigners:Ljava/util/List;

    new-instance v4, Lnet/dongliu/apk/parser/bean/ApkSigner;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/AbstractApkFile$CertificateFile;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1, v2}, Lnet/dongliu/apk/parser/bean/ApkSigner;-><init>(Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method private parseDexFile(Ljava/lang/String;)[Lnet/dongliu/apk/parser/bean/DexClass;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 350
    invoke-virtual {p0, p1}, Lnet/dongliu/apk/parser/AbstractApkFile;->getFileData(Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_0

    .line 355
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 356
    new-instance v0, Lnet/dongliu/apk/parser/parser/DexParser;

    invoke-direct {v0, p1}, Lnet/dongliu/apk/parser/parser/DexParser;-><init>(Ljava/nio/ByteBuffer;)V

    .line 357
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/parser/DexParser;->parse()[Lnet/dongliu/apk/parser/bean/DexClass;

    move-result-object p1

    return-object p1

    .line 352
    :cond_0
    const-string v0, "Dex file %s not found"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 353
    new-instance v0, Lnet/dongliu/apk/parser/exception/ParserException;

    invoke-direct {v0, p1}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private parseDexFiles()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 361
    const-string v0, "classes.dex"

    invoke-direct {p0, v0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseDexFile(Ljava/lang/String;)[Lnet/dongliu/apk/parser/bean/DexClass;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;

    const/4 v0, 0x2

    :goto_0
    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_0

    .line 363
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "classes%d.dex"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 365
    :try_start_0
    invoke-direct {p0, v1}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseDexFile(Ljava/lang/String;)[Lnet/dongliu/apk/parser/bean/DexClass;

    move-result-object v1

    .line 366
    iget-object v2, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;

    invoke-direct {p0, v2, v1}, Lnet/dongliu/apk/parser/AbstractApkFile;->mergeDexClasses([Lnet/dongliu/apk/parser/bean/DexClass;[Lnet/dongliu/apk/parser/bean/DexClass;)[Lnet/dongliu/apk/parser/bean/DexClass;

    move-result-object v1

    iput-object v1, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;
    :try_end_0
    .catch Lnet/dongliu/apk/parser/exception/ParserException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    return-void
.end method

.method private parseManifest()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 185
    iget-boolean v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->manifestParsed:Z

    if-eqz v0, :cond_0

    return-void

    .line 188
    :cond_0
    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseResourceTable()V

    .line 189
    new-instance v0, Lnet/dongliu/apk/parser/parser/XmlTranslator;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/parser/XmlTranslator;-><init>()V

    .line 190
    new-instance v1, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;

    iget-object v2, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    iget-object v3, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->preferredLocale:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;-><init>(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)V

    .line 191
    new-instance v2, Lnet/dongliu/apk/parser/parser/CompositeXmlStreamer;

    const/4 v3, 0x2

    new-array v3, v3, [Lnet/dongliu/apk/parser/parser/XmlStreamer;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v4, 0x1

    aput-object v1, v3, v4

    invoke-direct {v2, v3}, Lnet/dongliu/apk/parser/parser/CompositeXmlStreamer;-><init>([Lnet/dongliu/apk/parser/parser/XmlStreamer;)V

    .line 193
    const-string v3, "AndroidManifest.xml"

    invoke-virtual {p0, v3}, Lnet/dongliu/apk/parser/AbstractApkFile;->getFileData(Ljava/lang/String;)[B

    move-result-object v3

    if-eqz v3, :cond_1

    .line 197
    invoke-direct {p0, v3, v2}, Lnet/dongliu/apk/parser/AbstractApkFile;->transBinaryXml([BLnet/dongliu/apk/parser/parser/XmlStreamer;)V

    .line 198
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/parser/XmlTranslator;->getXml()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->manifestXml:Ljava/lang/String;

    .line 199
    invoke-virtual {v1}, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    .line 200
    invoke-virtual {v1}, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->getIconPaths()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->iconPaths:Ljava/util/List;

    .line 201
    iput-boolean v4, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->manifestParsed:Z

    return-void

    .line 195
    :cond_1
    new-instance v0, Lnet/dongliu/apk/parser/exception/ParserException;

    const-string v1, "Manifest file not found"

    invoke-direct {v0, v1}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private parseResourceTable()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 377
    iget-boolean v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->resourceTableParsed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 380
    iput-boolean v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->resourceTableParsed:Z

    .line 381
    const-string v0, "resources.arsc"

    invoke-virtual {p0, v0}, Lnet/dongliu/apk/parser/AbstractApkFile;->getFileData(Ljava/lang/String;)[B

    move-result-object v0

    if-nez v0, :cond_1

    .line 384
    new-instance v0, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    .line 385
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->locales:Ljava/util/Set;

    return-void

    .line 389
    :cond_1
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 390
    new-instance v1, Lnet/dongliu/apk/parser/parser/ResourceTableParser;

    invoke-direct {v1, v0}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;-><init>(Ljava/nio/ByteBuffer;)V

    .line 391
    invoke-virtual {v1}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->parse()V

    .line 392
    invoke-virtual {v1}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->getResourceTable()Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    .line 393
    invoke-virtual {v1}, Lnet/dongliu/apk/parser/parser/ResourceTableParser;->getLocales()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->locales:Ljava/util/Set;

    return-void
.end method

.method private transBinaryXml([BLnet/dongliu/apk/parser/parser/XmlStreamer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 235
    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseResourceTable()V

    .line 237
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 238
    new-instance v0, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;

    iget-object v1, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    invoke-direct {v0, p1, v1}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;-><init>(Ljava/nio/ByteBuffer;Lnet/dongliu/apk/parser/struct/resource/ResourceTable;)V

    .line 239
    iget-object p1, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->preferredLocale:Ljava/util/Locale;

    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->setLocale(Ljava/util/Locale;)V

    .line 240
    invoke-virtual {v0, p2}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->setXmlStreamer(Lnet/dongliu/apk/parser/parser/XmlStreamer;)V

    .line 241
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/parser/BinaryXmlParser;->parse()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 406
    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkSigners:Ljava/util/List;

    .line 407
    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    .line 408
    iput-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->iconPaths:Ljava/util/List;

    return-void
.end method

.method protected abstract fileData()Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected findApkSignBlock()Ljava/nio/ByteBuffer;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 438
    invoke-virtual {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->fileData()Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 439
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    const/16 v2, 0x16

    if-lt v1, v2, :cond_5

    add-int/lit8 v2, v1, -0x16

    const/4 v3, 0x0

    move-object v4, v3

    :goto_0
    const/4 v5, 0x0

    const v6, 0x19000

    sub-int v6, v1, v6

    .line 448
    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    if-le v2, v5, :cond_1

    .line 449
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    const v6, 0x6054b50

    if-ne v5, v6, :cond_0

    add-int/lit8 v4, v2, 0x4

    .line 451
    invoke-static {v0, v4}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;I)V

    .line 452
    new-instance v4, Lnet/dongliu/apk/parser/struct/zip/EOCD;

    invoke-direct {v4}, Lnet/dongliu/apk/parser/struct/zip/EOCD;-><init>()V

    .line 453
    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v5

    invoke-virtual {v4, v5}, Lnet/dongliu/apk/parser/struct/zip/EOCD;->setDiskNum(I)V

    .line 454
    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v5

    invoke-virtual {v4, v5}, Lnet/dongliu/apk/parser/struct/zip/EOCD;->setCdStartDisk(I)V

    .line 455
    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v5

    invoke-virtual {v4, v5}, Lnet/dongliu/apk/parser/struct/zip/EOCD;->setCdRecordNum(I)V

    .line 456
    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v5

    invoke-virtual {v4, v5}, Lnet/dongliu/apk/parser/struct/zip/EOCD;->setTotalCDRecordNum(I)V

    .line 457
    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lnet/dongliu/apk/parser/struct/zip/EOCD;->setCdSize(J)V

    .line 458
    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Buffers;->readUInt(Ljava/nio/ByteBuffer;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lnet/dongliu/apk/parser/struct/zip/EOCD;->setCdStart(J)V

    .line 459
    invoke-static {v0}, Lnet/dongliu/apk/parser/utils/Buffers;->readUShort(Ljava/nio/ByteBuffer;)I

    move-result v5

    invoke-virtual {v4, v5}, Lnet/dongliu/apk/parser/struct/zip/EOCD;->setCommentLen(I)V

    :cond_0
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_1
    if-nez v4, :cond_2

    return-object v3

    .line 468
    :cond_2
    invoke-virtual {v4}, Lnet/dongliu/apk/parser/struct/zip/EOCD;->getCdStart()J

    move-result-wide v1

    const/16 v4, 0x10

    int-to-long v5, v4

    sub-long v5, v1, v5

    .line 470
    invoke-static {v0, v5, v6}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    .line 471
    invoke-static {v0, v4}, Lnet/dongliu/apk/parser/utils/Buffers;->readAsciiString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v5

    .line 472
    const-string v6, "APK Sig Block 42"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    return-object v3

    :cond_3
    const-wide/16 v5, 0x18

    sub-long v5, v1, v5

    .line 475
    invoke-static {v0, v5, v6}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    .line 476
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v5

    invoke-static {v5, v6}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureUInt(J)I

    move-result v5

    int-to-long v6, v5

    sub-long/2addr v1, v6

    const-wide/16 v8, 0x8

    sub-long/2addr v1, v8

    .line 477
    invoke-static {v0, v1, v2}, Lnet/dongliu/apk/parser/utils/Buffers;->position(Ljava/nio/ByteBuffer;J)V

    .line 478
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v1

    invoke-static {v1, v2}, Lnet/dongliu/apk/parser/utils/Unsigned;->ensureULong(J)J

    move-result-wide v1

    cmp-long v1, v6, v1

    if-eqz v1, :cond_4

    return-object v3

    :cond_4
    sub-int/2addr v5, v4

    .line 483
    invoke-static {v0, v5}, Lnet/dongliu/apk/parser/utils/Buffers;->sliceAndSkip(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0

    .line 444
    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not zip file"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected abstract getAllCertificateData()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/AbstractApkFile$CertificateFile;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getAllCertificateMetas()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/CertificateMeta;",
            ">;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 108
    invoke-virtual {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->getApkSingers()Ljava/util/List;

    move-result-object v0

    .line 109
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 110
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/dongliu/apk/parser/bean/ApkSigner;

    .line 111
    invoke-virtual {v2}, Lnet/dongliu/apk/parser/bean/ApkSigner;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/bean/ApkSigner;->getCertificateMetas()Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public getAllIcons()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/IconFace;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 251
    invoke-virtual {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->getIconPaths()Ljava/util/List;

    move-result-object v0

    .line 252
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 253
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 255
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 256
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/dongliu/apk/parser/bean/IconPath;

    .line 257
    invoke-virtual {v2}, Lnet/dongliu/apk/parser/bean/IconPath;->getPath()Ljava/lang/String;

    move-result-object v3

    .line 258
    const-string v4, ".xml"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 260
    invoke-virtual {p0, v3}, Lnet/dongliu/apk/parser/AbstractApkFile;->getFileData(Ljava/lang/String;)[B

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 264
    :cond_1
    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseResourceTable()V

    .line 266
    new-instance v4, Lnet/dongliu/apk/parser/parser/AdaptiveIconParser;

    invoke-direct {v4}, Lnet/dongliu/apk/parser/parser/AdaptiveIconParser;-><init>()V

    .line 267
    invoke-direct {p0, v3, v4}, Lnet/dongliu/apk/parser/AbstractApkFile;->transBinaryXml([BLnet/dongliu/apk/parser/parser/XmlStreamer;)V

    .line 269
    invoke-virtual {v4}, Lnet/dongliu/apk/parser/parser/AdaptiveIconParser;->getBackground()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    if-eqz v3, :cond_2

    .line 270
    invoke-virtual {v4}, Lnet/dongliu/apk/parser/parser/AdaptiveIconParser;->getBackground()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/bean/IconPath;->getDensity()I

    move-result v6

    invoke-direct {p0, v3, v6}, Lnet/dongliu/apk/parser/AbstractApkFile;->newFileIcon(Ljava/lang/String;I)Lnet/dongliu/apk/parser/bean/Icon;

    move-result-object v3

    goto :goto_1

    :cond_2
    move-object v3, v5

    .line 273
    :goto_1
    invoke-virtual {v4}, Lnet/dongliu/apk/parser/parser/AdaptiveIconParser;->getForeground()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 274
    invoke-virtual {v4}, Lnet/dongliu/apk/parser/parser/AdaptiveIconParser;->getForeground()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/bean/IconPath;->getDensity()I

    move-result v2

    invoke-direct {p0, v4, v2}, Lnet/dongliu/apk/parser/AbstractApkFile;->newFileIcon(Ljava/lang/String;I)Lnet/dongliu/apk/parser/bean/Icon;

    move-result-object v5

    .line 276
    :cond_3
    new-instance v2, Lnet/dongliu/apk/parser/bean/AdaptiveIcon;

    invoke-direct {v2, v5, v3}, Lnet/dongliu/apk/parser/bean/AdaptiveIcon;-><init>(Lnet/dongliu/apk/parser/bean/Icon;Lnet/dongliu/apk/parser/bean/Icon;)V

    .line 277
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 279
    :cond_4
    invoke-virtual {v2}, Lnet/dongliu/apk/parser/bean/IconPath;->getDensity()I

    move-result v2

    invoke-direct {p0, v3, v2}, Lnet/dongliu/apk/parser/AbstractApkFile;->newFileIcon(Ljava/lang/String;I)Lnet/dongliu/apk/parser/bean/Icon;

    move-result-object v2

    .line 280
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    return-object v1
.end method

.method public getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseManifest()V

    .line 70
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    return-object v0
.end method

.method public getApkSingers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/ApkSigner;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 121
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkSigners:Ljava/util/List;

    if-nez v0, :cond_0

    .line 122
    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseCertificates()V

    .line 124
    :cond_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkSigners:Ljava/util/List;

    return-object v0
.end method

.method public getApkV2Singers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/ApkV2Signer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 141
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkV2Signers:Ljava/util/List;

    if-nez v0, :cond_0

    .line 142
    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseApkSigningBlock()V

    .line 144
    :cond_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkV2Signers:Ljava/util/List;

    return-object v0
.end method

.method public getCertificateMetaList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/CertificateMeta;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 91
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkSigners:Ljava/util/List;

    if-nez v0, :cond_0

    .line 92
    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseCertificates()V

    .line 94
    :cond_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkSigners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 97
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkSigners:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/dongliu/apk/parser/bean/ApkSigner;

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/bean/ApkSigner;->getCertificateMetas()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 95
    :cond_1
    new-instance v0, Lnet/dongliu/apk/parser/exception/ParserException;

    const-string v1, "ApkFile certificate not found"

    invoke-direct {v0, v1}, Lnet/dongliu/apk/parser/exception/ParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getDexClasses()[Lnet/dongliu/apk/parser/bean/DexClass;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 336
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;

    if-nez v0, :cond_0

    .line 337
    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseDexFiles()V

    .line 339
    :cond_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->dexClasses:[Lnet/dongliu/apk/parser/bean/DexClass;

    return-object v0
.end method

.method public abstract getFileData(Ljava/lang/String;)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getIconFile()Lnet/dongliu/apk/parser/bean/Icon;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 297
    invoke-virtual {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object v0

    .line 298
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/bean/ApkMeta;->getIcon()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 302
    :cond_0
    new-instance v1, Lnet/dongliu/apk/parser/bean/Icon;

    const/4 v2, 0x0

    invoke-virtual {p0, v0}, Lnet/dongliu/apk/parser/AbstractApkFile;->getFileData(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {v1, v0, v2, v3}, Lnet/dongliu/apk/parser/bean/Icon;-><init>(Ljava/lang/String;I[B)V

    return-object v1
.end method

.method public getIconFiles()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/Icon;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 323
    invoke-virtual {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->getIconPaths()Ljava/util/List;

    move-result-object v0

    .line 324
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 325
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/dongliu/apk/parser/bean/IconPath;

    .line 326
    invoke-virtual {v2}, Lnet/dongliu/apk/parser/bean/IconPath;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/bean/IconPath;->getDensity()I

    move-result v2

    invoke-direct {p0, v3, v2}, Lnet/dongliu/apk/parser/AbstractApkFile;->newFileIcon(Ljava/lang/String;I)Lnet/dongliu/apk/parser/bean/Icon;

    move-result-object v2

    .line 327
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public getIconPaths()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/IconPath;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 312
    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseManifest()V

    .line 313
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->iconPaths:Ljava/util/List;

    return-object v0
.end method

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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseResourceTable()V

    .line 81
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->locales:Ljava/util/Set;

    return-object v0
.end method

.method public getManifestXml()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseManifest()V

    .line 60
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->manifestXml:Ljava/lang/String;

    return-object v0
.end method

.method public getPreferredLocale()Ljava/util/Locale;
    .locals 1

    .line 415
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->preferredLocale:Ljava/util/Locale;

    return-object v0
.end method

.method public setPreferredLocale(Ljava/util/Locale;)V
    .locals 1

    .line 424
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->preferredLocale:Ljava/util/Locale;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 425
    iput-object p1, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->preferredLocale:Ljava/util/Locale;

    const/4 p1, 0x0

    .line 426
    iput-object p1, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->manifestXml:Ljava/lang/String;

    .line 427
    iput-object p1, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->apkMeta:Lnet/dongliu/apk/parser/bean/ApkMeta;

    const/4 p1, 0x0

    .line 428
    iput-boolean p1, p0, Lnet/dongliu/apk/parser/AbstractApkFile;->manifestParsed:Z

    :cond_0
    return-void
.end method

.method public transBinaryXml(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 223
    invoke-virtual {p0, p1}, Lnet/dongliu/apk/parser/AbstractApkFile;->getFileData(Ljava/lang/String;)[B

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 227
    :cond_0
    invoke-direct {p0}, Lnet/dongliu/apk/parser/AbstractApkFile;->parseResourceTable()V

    .line 229
    new-instance v0, Lnet/dongliu/apk/parser/parser/XmlTranslator;

    invoke-direct {v0}, Lnet/dongliu/apk/parser/parser/XmlTranslator;-><init>()V

    .line 230
    invoke-direct {p0, p1, v0}, Lnet/dongliu/apk/parser/AbstractApkFile;->transBinaryXml([BLnet/dongliu/apk/parser/parser/XmlStreamer;)V

    .line 231
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/parser/XmlTranslator;->getXml()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public abstract verifyApk()Lnet/dongliu/apk/parser/bean/ApkSignStatus;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method
