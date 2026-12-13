.class public final Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameData;
.super Ljava/lang/Object;
.source "SnappyFramedInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/airlift/compress/snappy/SnappyFramedInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FrameData"
.end annotation


# instance fields
.field final checkSum:I

.field final offset:I


# direct methods
.method public constructor <init>(II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "checkSum",
            "offset"
        }
    .end annotation

    .line 335
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 336
    iput p1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameData;->checkSum:I

    .line 337
    iput p2, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameData;->offset:I

    return-void
.end method
