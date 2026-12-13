.class public final Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;
.super Ljava/lang/Object;
.source "SnappyFramedInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/airlift/compress/snappy/SnappyFramedInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FrameMetaData"
.end annotation


# instance fields
.field final frameAction:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

.field final length:I


# direct methods
.method public constructor <init>(Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "frameAction",
            "length"
        }
    .end annotation

    .line 323
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 324
    iput-object p1, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;->frameAction:Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameAction;

    .line 325
    iput p2, p0, Lio/airlift/compress/snappy/SnappyFramedInputStream$FrameMetaData;->length:I

    return-void
.end method
