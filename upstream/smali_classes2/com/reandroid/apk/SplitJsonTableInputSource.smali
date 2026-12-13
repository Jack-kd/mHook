.class public Lcom/reandroid/apk/SplitJsonTableInputSource;
.super Lcom/reandroid/archive/BlockInputSource;
.source "SplitJsonTableInputSource.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/archive/BlockInputSource<",
        "Lcom/reandroid/arsc/chunk/TableBlock;",
        ">;"
    }
.end annotation


# instance fields
.field private mCache:Lcom/reandroid/arsc/chunk/TableBlock;

.field private final resourcesDirectory:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 2

    .line 29
    sget-object v0, Lcom/reandroid/arsc/chunk/TableBlock;->FILE_NAME:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/reandroid/archive/BlockInputSource;-><init>(Ljava/lang/String;Lcom/reandroid/arsc/base/Block;)V

    .line 30
    iput-object p1, p0, Lcom/reandroid/apk/SplitJsonTableInputSource;->resourcesDirectory:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public bridge synthetic getBlock()Lcom/reandroid/arsc/base/Block;
    .locals 1

    .line 24
    invoke-virtual {p0}, Lcom/reandroid/apk/SplitJsonTableInputSource;->getBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    return-object v0
.end method

.method public getBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 2

    .line 36
    :try_start_0
    invoke-virtual {p0}, Lcom/reandroid/apk/SplitJsonTableInputSource;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 38
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getCrc()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    new-instance v0, Lcom/reandroid/utils/Crc32OutputStream;

    invoke-direct {v0}, Lcom/reandroid/utils/Crc32OutputStream;-><init>()V

    .line 59
    invoke-virtual {p0, v0}, Lcom/reandroid/apk/SplitJsonTableInputSource;->write(Ljava/io/OutputStream;)J

    .line 60
    invoke-virtual {v0}, Lcom/reandroid/utils/Crc32OutputStream;->getValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/apk/SplitJsonTableInputSource;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    .line 54
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->countBytes()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lcom/reandroid/apk/SplitJsonTableInputSource;->mCache:Lcom/reandroid/arsc/chunk/TableBlock;

    if-eqz v0, :cond_0

    return-object v0

    .line 66
    :cond_0
    new-instance v0, Lcom/reandroid/apk/TableBlockJsonBuilder;

    invoke-direct {v0}, Lcom/reandroid/apk/TableBlockJsonBuilder;-><init>()V

    .line 67
    iget-object v1, p0, Lcom/reandroid/apk/SplitJsonTableInputSource;->resourcesDirectory:Ljava/io/File;

    invoke-virtual {v0, v1}, Lcom/reandroid/apk/TableBlockJsonBuilder;->scanDirectory(Ljava/io/File;)Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    .line 68
    iput-object v0, p0, Lcom/reandroid/apk/SplitJsonTableInputSource;->mCache:Lcom/reandroid/arsc/chunk/TableBlock;

    return-object v0
.end method

.method public openStream()Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/apk/SplitJsonTableInputSource;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    .line 49
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/TableBlock;->getBytes()[B

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    return-object v1
.end method

.method public write(Ljava/io/OutputStream;)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/apk/SplitJsonTableInputSource;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/chunk/TableBlock;->writeBytes(Ljava/io/OutputStream;)I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method
