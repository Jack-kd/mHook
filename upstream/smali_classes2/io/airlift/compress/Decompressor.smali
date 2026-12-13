.class public interface abstract Lio/airlift/compress/Decompressor;
.super Ljava/lang/Object;
.source "Decompressor.java"


# virtual methods
.method public abstract decompress([BII[BII)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "input",
            "inputOffset",
            "inputLength",
            "output",
            "outputOffset",
            "maxOutputLength"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lio/airlift/compress/MalformedInputException;
        }
    .end annotation
.end method

.method public abstract decompress(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "input",
            "output"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lio/airlift/compress/MalformedInputException;
        }
    .end annotation
.end method
