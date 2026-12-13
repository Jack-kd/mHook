.class public interface abstract Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;
.super Ljava/lang/Object;
.source "CompressionInputStreamAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/airlift/compress/hadoop/CompressionInputStreamAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PositionSupplier"
.end annotation


# virtual methods
.method public abstract getPosition()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
