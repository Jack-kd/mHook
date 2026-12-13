.class Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;
.super Lio/airlift/compress/hadoop/HadoopInputStream;
.source "JdkDeflateHadoopInputStream.java"


# instance fields
.field private closed:Z

.field private final inflater:Ljava/util/zip/Inflater;

.field private final input:Ljava/io/InputStream;

.field private final inputBuffer:[B

.field private inputBufferEnd:I

.field private final oneByte:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "input",
            "bufferSize"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Lio/airlift/compress/hadoop/HadoopInputStream;-><init>()V

    const/4 v0, 0x1

    .line 29
    new-array v0, v0, [B

    iput-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->oneByte:[B

    .line 38
    const-string v0, "input is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/InputStream;

    iput-object p1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->input:Ljava/io/InputStream;

    .line 39
    new-instance p1, Ljava/util/zip/Inflater;

    invoke-direct {p1}, Ljava/util/zip/Inflater;-><init>()V

    iput-object p1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inflater:Ljava/util/zip/Inflater;

    .line 40
    new-array p1, p2, [B

    iput-object p1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inputBuffer:[B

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

    .line 121
    iget-boolean v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->closed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 122
    iput-boolean v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->closed:Z

    .line 123
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 124
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->input:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_0
    return-void
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->oneByte:[B

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->read([BII)I

    move-result v0

    if-gez v0, :cond_0

    return v0

    .line 51
    :cond_0
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->oneByte:[B

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "output",
            "offset",
            "length"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    iget-boolean v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->closed:Z

    if-nez v0, :cond_7

    .line 64
    :cond_0
    :goto_0
    :try_start_0
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v0
    :try_end_0
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-lez v0, :cond_1

    return v0

    .line 76
    :cond_1
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    return v1

    .line 80
    :cond_2
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    .line 82
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->getRemaining()I

    move-result v0

    if-lez v0, :cond_3

    .line 85
    iget-object v1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v1}, Ljava/util/zip/Inflater;->reset()V

    .line 87
    iget-object v1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inflater:Ljava/util/zip/Inflater;

    iget-object v2, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inputBuffer:[B

    iget v3, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inputBufferEnd:I

    sub-int/2addr v3, v0

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/zip/Inflater;->setInput([BII)V

    goto :goto_0

    .line 90
    :cond_3
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->input:Ljava/io/InputStream;

    iget-object v3, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inputBuffer:[B

    array-length v4, v3

    invoke-virtual {v0, v3, v2, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-gez v0, :cond_4

    return v1

    .line 95
    :cond_4
    iget-object v1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v1}, Ljava/util/zip/Inflater;->reset()V

    .line 96
    iget-object v1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inflater:Ljava/util/zip/Inflater;

    iget-object v3, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inputBuffer:[B

    invoke-virtual {v1, v3, v2, v0}, Ljava/util/zip/Inflater;->setInput([BII)V

    .line 97
    iput v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inputBufferEnd:I

    goto :goto_0

    .line 100
    :cond_5
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 101
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->input:Ljava/io/InputStream;

    iget-object v1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inputBuffer:[B

    array-length v3, v1

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-ltz v0, :cond_6

    .line 105
    iget-object v1, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inflater:Ljava/util/zip/Inflater;

    iget-object v3, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inputBuffer:[B

    invoke-virtual {v1, v3, v2, v0}, Ljava/util/zip/Inflater;->setInput([BII)V

    .line 106
    iput v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inputBufferEnd:I

    goto :goto_0

    .line 103
    :cond_6
    new-instance p1, Ljava/io/EOFException;

    const-string p2, "Unexpected end of input stream"

    invoke-direct {p1, p2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_0
    move-exception p1

    .line 70
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 59
    :cond_7
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public resetState()V
    .locals 1

    .line 114
    iget-object v0, p0, Lio/airlift/compress/deflate/JdkDeflateHadoopInputStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->reset()V

    return-void
.end method
