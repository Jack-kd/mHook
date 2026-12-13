.class final Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter;
.super Lorg/apache/hadoop/io/compress/CompressionOutputStream;
.source "CompressionOutputStreamAdapter.java"


# static fields
.field private static final FAKE_OUTPUT_STREAM:Ljava/io/OutputStream;


# instance fields
.field private final output:Lio/airlift/compress/hadoop/HadoopOutputStream;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter$1;

    invoke-direct {v0}, Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter$1;-><init>()V

    sput-object v0, Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter;->FAKE_OUTPUT_STREAM:Ljava/io/OutputStream;

    return-void
.end method

.method public constructor <init>(Lio/airlift/compress/hadoop/HadoopOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "output"
        }
    .end annotation

    .line 36
    sget-object v0, Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter;->FAKE_OUTPUT_STREAM:Ljava/io/OutputStream;

    invoke-direct {p0, v0}, Lorg/apache/hadoop/io/compress/CompressionOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 37
    iput-object p1, p0, Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter;->output:Lio/airlift/compress/hadoop/HadoopOutputStream;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    :try_start_0
    invoke-super {p0}, Lorg/apache/hadoop/io/compress/CompressionOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    iget-object v0, p0, Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter;->output:Lio/airlift/compress/hadoop/HadoopOutputStream;

    invoke-virtual {v0}, Lio/airlift/compress/hadoop/HadoopOutputStream;->close()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter;->output:Lio/airlift/compress/hadoop/HadoopOutputStream;

    invoke-virtual {v1}, Lio/airlift/compress/hadoop/HadoopOutputStream;->close()V

    .line 73
    throw v0
.end method

.method public finish()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter;->output:Lio/airlift/compress/hadoop/HadoopOutputStream;

    invoke-virtual {v0}, Lio/airlift/compress/hadoop/HadoopOutputStream;->finish()V

    return-void
.end method

.method public resetState()V
    .locals 0

    return-void
.end method

.method public write(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "b"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter;->output:Lio/airlift/compress/hadoop/HadoopOutputStream;

    invoke-virtual {v0, p1}, Lio/airlift/compress/hadoop/HadoopOutputStream;->write(I)V

    return-void
.end method

.method public write([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "b",
            "off",
            "len"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lio/airlift/compress/hadoop/CompressionOutputStreamAdapter;->output:Lio/airlift/compress/hadoop/HadoopOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Lio/airlift/compress/hadoop/HadoopOutputStream;->write([BII)V

    return-void
.end method
