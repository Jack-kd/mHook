.class final Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;
.super Lorg/apache/hadoop/io/compress/CompressionInputStream;
.source "CompressionInputStreamAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;
    }
.end annotation


# static fields
.field private static final FAKE_INPUT_STREAM:Ljava/io/InputStream;


# instance fields
.field private final input:Lio/airlift/compress/hadoop/HadoopInputStream;

.field private final positionSupplier:Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    new-instance v0, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$1;

    invoke-direct {v0}, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$1;-><init>()V

    sput-object v0, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;->FAKE_INPUT_STREAM:Ljava/io/InputStream;

    return-void
.end method

.method public constructor <init>(Lio/airlift/compress/hadoop/HadoopInputStream;Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "input",
            "positionSupplier"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    sget-object v0, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;->FAKE_INPUT_STREAM:Ljava/io/InputStream;

    invoke-direct {p0, v0}, Lorg/apache/hadoop/io/compress/CompressionInputStream;-><init>(Ljava/io/InputStream;)V

    .line 42
    const-string v0, "input is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/airlift/compress/hadoop/HadoopInputStream;

    iput-object p1, p0, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;->input:Lio/airlift/compress/hadoop/HadoopInputStream;

    .line 43
    const-string p1, "positionSupplier is null"

    invoke-static {p2, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;

    iput-object p1, p0, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;->positionSupplier:Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;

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

    .line 78
    :try_start_0
    invoke-super {p0}, Lorg/apache/hadoop/io/compress/CompressionInputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    iget-object v0, p0, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;->input:Lio/airlift/compress/hadoop/HadoopInputStream;

    invoke-virtual {v0}, Lio/airlift/compress/hadoop/HadoopInputStream;->close()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;->input:Lio/airlift/compress/hadoop/HadoopInputStream;

    invoke-virtual {v1}, Lio/airlift/compress/hadoop/HadoopInputStream;->close()V

    .line 82
    throw v0
.end method

.method public getPos()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;->positionSupplier:Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;

    invoke-interface {v0}, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;->getPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;->input:Lio/airlift/compress/hadoop/HadoopInputStream;

    invoke-virtual {v0}, Lio/airlift/compress/hadoop/HadoopInputStream;->read()I

    move-result v0

    return v0
.end method

.method public read([BII)I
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

    .line 57
    iget-object v0, p0, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;->input:Lio/airlift/compress/hadoop/HadoopInputStream;

    invoke-virtual {v0, p1, p2, p3}, Lio/airlift/compress/hadoop/HadoopInputStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public resetState()V
    .locals 1

    .line 70
    iget-object v0, p0, Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;->input:Lio/airlift/compress/hadoop/HadoopInputStream;

    invoke-virtual {v0}, Lio/airlift/compress/hadoop/HadoopInputStream;->resetState()V

    return-void
.end method
