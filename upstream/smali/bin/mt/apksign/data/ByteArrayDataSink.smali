.class public Lbin/mt/apksign/data/ByteArrayDataSink;
.super Ljava/lang/Object;
.source "ByteArrayDataSink.java"

# interfaces
.implements Lbin/mt/apksign/data/DataSink;


# instance fields
.field private data:[B

.field private limit:I

.field private pos:I


# direct methods
.method constructor <init>([BII)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lbin/mt/apksign/data/ByteArrayDataSink;->data:[B

    .line 13
    iput p2, p0, Lbin/mt/apksign/data/ByteArrayDataSink;->pos:I

    .line 14
    iput p3, p0, Lbin/mt/apksign/data/ByteArrayDataSink;->limit:I

    return-void
.end method


# virtual methods
.method public consume([BII)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    iget v0, p0, Lbin/mt/apksign/data/ByteArrayDataSink;->pos:I

    add-int v1, v0, p3

    iget v2, p0, Lbin/mt/apksign/data/ByteArrayDataSink;->limit:I

    if-gt v1, v2, :cond_0

    .line 22
    iget-object v1, p0, Lbin/mt/apksign/data/ByteArrayDataSink;->data:[B

    invoke-static {p1, p2, v1, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 23
    iget p1, p0, Lbin/mt/apksign/data/ByteArrayDataSink;->pos:I

    add-int/2addr p1, p3

    iput p1, p0, Lbin/mt/apksign/data/ByteArrayDataSink;->pos:I

    return-void

    .line 20
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method
