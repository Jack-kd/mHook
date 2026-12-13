.class public interface abstract Lio/airlift/compress/Compressor;
.super Ljava/lang/Object;
.source "Compressor.java"


# virtual methods
.method public abstract compress([BII[BII)I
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
.end method

.method public abstract compress(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V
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
.end method

.method public abstract maxCompressedLength(I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "uncompressedSize"
        }
    .end annotation
.end method
