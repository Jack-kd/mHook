.class public final synthetic Lio/airlift/compress/hadoop/CodecAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/airlift/compress/hadoop/CompressionInputStreamAdapter$PositionSupplier;


# instance fields
.field public final synthetic f$0:Lorg/apache/hadoop/fs/Seekable;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/hadoop/fs/Seekable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/airlift/compress/hadoop/CodecAdapter$$ExternalSyntheticLambda0;->f$0:Lorg/apache/hadoop/fs/Seekable;

    return-void
.end method


# virtual methods
.method public final getPosition()J
    .locals 2

    .line 0
    iget-object v0, p0, Lio/airlift/compress/hadoop/CodecAdapter$$ExternalSyntheticLambda0;->f$0:Lorg/apache/hadoop/fs/Seekable;

    invoke-interface {v0}, Lorg/apache/hadoop/fs/Seekable;->getPos()J

    move-result-wide v0

    return-wide v0
.end method
