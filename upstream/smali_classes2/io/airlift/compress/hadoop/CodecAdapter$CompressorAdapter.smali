.class Lio/airlift/compress/hadoop/CodecAdapter$CompressorAdapter;
.super Ljava/lang/Object;
.source "CodecAdapter.java"

# interfaces
.implements Lorg/apache/hadoop/io/compress/Compressor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/airlift/compress/hadoop/CodecAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CompressorAdapter"
.end annotation

.annotation runtime Lorg/apache/hadoop/io/compress/DoNotPool;
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/airlift/compress/hadoop/CodecAdapter$1;)V
    .locals 0

    .line 138
    invoke-direct {p0}, Lio/airlift/compress/hadoop/CodecAdapter$CompressorAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public compress([BII)I
    .locals 0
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

    .line 187
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "Block compressor is not supported"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public end()V
    .locals 0

    return-void
.end method

.method public finish()V
    .locals 2

    .line 174
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Block compressor is not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public finished()Z
    .locals 2

    .line 180
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Block compressor is not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getBytesRead()J
    .locals 2

    .line 162
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Block compressor is not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getBytesWritten()J
    .locals 2

    .line 168
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Block compressor is not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public needsInput()Z
    .locals 2

    .line 150
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Block compressor is not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public reinit(Lorg/apache/hadoop/conf/Configuration;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "conf"
        }
    .end annotation

    return-void
.end method

.method public reset()V
    .locals 0

    return-void
.end method

.method public setDictionary([BII)V
    .locals 0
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

    .line 156
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "Block compressor is not supported"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setInput([BII)V
    .locals 0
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

    .line 144
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "Block compressor is not supported"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
